import SwiftUI
import Charts

// 1. Define the data model
struct BodyStat: Identifiable {
    let id = UUID()
    var date: Date
    var weightKg: Double
    var heightCm: Double
}

enum StatMetric: String, CaseIterable, Identifiable {
    case weight = "Weight (kg)"
    case height = "Height (cm)"
    var id: String { rawValue }
}

struct EditableStatsChartView: View {
    // 2. Store editable stats in @State so the chart reacts to every change
    @State private var stats: [BodyStat] = [
        BodyStat(date: Calendar.current.date(byAdding: .day, value: -14, to: .now)!, weightKg: 74.5, heightCm: 175.0),
        BodyStat(date: Calendar.current.date(byAdding: .day, value: -7, to: .now)!, weightKg: 73.8, heightCm: 175.0),
        BodyStat(date: .now, weightKg: 73.2, heightCm: 175.2)
    ]
    
    @State private var selectedMetric: StatMetric = .weight
    @State private var newWeight: String = ""
    @State private var newHeight: String = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                // Metric Switcher
                Picker("Metric", selection: $selectedMetric) {
                    ForEach(StatMetric.allCases) { metric in
                        Text(metric.rawValue).tag(metric)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                // 3. Swift Charts View
                Chart(stats.sorted(by: { $0.date < $1.date })) { stat in
                    let value = selectedMetric == .weight ? stat.weightKg : stat.heightCm
                    
                    LineMark(
                        x: .value("Date", stat.date, unit: .day),
                        y: .value(selectedMetric.rawValue, value)
                    )
                    .interpolationMethod(.catmullRom)
                    .foregroundStyle(selectedMetric == .weight ? Color.blue : Color.green)

                    PointMark(
                        x: .value("Date", stat.date, unit: .day),
                        y: .value(selectedMetric.rawValue, value)
                    )
                    .foregroundStyle(selectedMetric == .weight ? Color.blue : Color.green)
                }
                .chartYScale(domain: .automatic(includesZero: false)) // Zooms in on subtle changes
                .frame(height: 220)
                .padding()
                .animation(.easeInOut, value: stats.map { selectedMetric == .weight ? $0.weightKg : $0.heightCm })

                // 4. Quick Add Bar
                HStack {
                    TextField("Weight (kg)", text: $newWeight)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(.roundedBorder)
                    
                    TextField("Height (cm)", text: $newHeight)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(.roundedBorder)
                    
                    Button("Add") {
                        addStat()
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(Double(newWeight) == nil || Double(newHeight) == nil)
                }
                .padding(.horizontal)

                // 5. Editable History List
                List {
                    Section("Tap any value to edit") {
                        ForEach($stats) { $stat in
                            HStack {
                                Text(stat.date, format: .dateTime.month().day())
                                    .foregroundStyle(.secondary)
                                    .frame(width: 60, alignment: .leading)
                                
                                Spacer()
                                
                                HStack(spacing: 4) {
                                    TextField("Weight", value: $stat.weightKg, format: .number)
                                        .keyboardType(.decimalPad)
                                        .multilineTextAlignment(.trailing)
                                        .frame(width: 55)
                                        .textFieldStyle(.roundedBorder)
                                    Text("kg")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                
                                HStack(spacing: 4) {
                                    TextField("Height", value: $stat.heightCm, format: .number)
                                        .keyboardType(.decimalPad)
                                        .multilineTextAlignment(.trailing)
                                        .frame(width: 55)
                                        .textFieldStyle(.roundedBorder)
                                    Text("cm")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                        .onDelete(perform: deleteStat)
                    }
                }
                .listStyle(.plain)
            }
            .navigationTitle("Body Stats")
        }
    }

    private func addStat() {
        guard let w = Double(newWeight), let h = Double(newHeight) else { return }
        withAnimation {
            stats.append(BodyStat(date: .now, weightKg: w, heightCm: h))
            newWeight = ""
            newHeight = ""
        }
    }

    private func deleteStat(at offsets: IndexSet) {
        stats.remove(atOffsets: offsets)
    }
}

#Preview {
    EditableStatsChartView()
}
