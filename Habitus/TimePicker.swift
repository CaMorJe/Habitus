//
//  TimePicker.swift
//  Habitus
//
//  Created by Cauan de Jesus Nascimento de Morais on 28/11/26.
//

import SwiftUI

struct TimePicker: View {
    @Binding var hour: Int
    @Binding var minutes: Int
    var body: some View {
        HStack(spacing: 0) {
            customView("", 0...24, $hour)
            customView("", 0...60, $minutes)
        }
        .background {
            RoundedRectangle(cornerRadius: 24)
                .fill(.green)
                .frame(height: 35)
        }
    }
    
    @ViewBuilder
    private func customView(_ title: String, _ range: ClosedRange<Int>, _ selection: Binding<Int>) -> some View {
        PickerViewWithoutIndicator(selection: selection) {
            ForEach(range, id: \.self) { value in
                Text("\(value)")
                    .frame(alignment: .leading)
                    .tag(value)
            }
        }
    }
}

#Preview {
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
