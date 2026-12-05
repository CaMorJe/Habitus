//
//  TimePicker.swift
//  Habitus
//
//  Created by Cauan de Jesus Nascimento de Morais on 28/11/26.
//

import SwiftUI

struct TimePickerView: View {
    @Binding var hour: Int
    @Binding var minutes: Int
    
    var body: some View {
        HStack(spacing: 0) {
            customView("", 0...12, $hour)
            Text(":")
            customView("", 0...60, $minutes)
        }
        .frame(width: 280)
        .background {
            RoundedRectangle(cornerRadius: Constants.radius)
                .fill(.green)
                .frame(height: 35)
        }
    }
    
    @ViewBuilder
    private func customView(_ title: String = "", _ range: ClosedRange<Int>, _ selection: Binding<Int>) -> some View {
        PickerViewWithoutIndicator(selection: selection) {
            ForEach(range, id: \.self) { value in
                Text("\(value)")
                    .frame(alignment: .leading)
                    .foregroundStyle(backgroundColor(for: value))
                    .tag(value)
            }
        }
    }
    
    func backgroundColor(for selection: Int) -> Color {
        if selection == hour || selection == minutes {
            return .white
        }
        return .black
    }
}


// Helpers
struct PickerViewWithoutIndicator<Content: View, Selection: Hashable>: View {
    @Binding var selection: Selection
    @ViewBuilder var content: Content
    @State private var isHidden: Bool = false
    
    var body: some View {
        Picker("", selection: $selection) {
            if !isHidden {
                RemovePickerIndicator {
                    isHidden = true
                }
            }
            content
        }
        .pickerStyle(.wheel)
    }
}

fileprivate
struct RemovePickerIndicator: UIViewRepresentable {
    var result: () -> ()
    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = .clear
        DispatchQueue.main.async {
            if let pickerView = view.pickerView {
                if pickerView.subviews.count >= 2 {
                    pickerView.subviews[1].backgroundColor = .clear
                }
                result()
            }
        }
        
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) { }
}

fileprivate
extension UIView {
    var pickerView: UIPickerView? {
        if let view = superview as? UIPickerView {
            return view
        }
        
        return superview?.pickerView
    }
}


#Preview {
    @Previewable @State var hours = 2
    @Previewable @State var minutes = 20
    
    TimePickerView(hour: $hours, minutes: $minutes)
}
