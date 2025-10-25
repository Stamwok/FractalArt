//
//  MandelbrotView.swift
//  Fractal art
//
//  Created by  Егор Шуляк on 7.12.21.
//

import Foundation
import UIKit


class MandelbrotView: UIView {
    
   
    var complexPlane = ComplexPlane()
    var pixelValue = 2.0
    var iterationCount = 100
    let iterationIncrement = 1
    let maxIterationCount = 2000
    var rect: CGRect = .zero
    var zoomVal: Double = 1.4
    var colorSet = [UIColor]()
    
    // Cached values for faster coordinate conversion
    private var scaleX: Double = 0
    private var scaleY: Double = 0
    
    override func draw(_ rect: CGRect) {
        self.rect = rect
        initializeColors()
        precomputeScales(for: rect)
        drawMandelbrotOnComplexPlane(rect: rect)
    }
    
    private func precomputeScales(for rect: CGRect) {
        let width = Double(rect.size.width)
        let height = Double(rect.size.height)
        let topLeft = complexPlane.topLeft
        let bottomRight = complexPlane.bottomRight
        // Precompute linear scales so we can do: real = topLeft.real + x * scaleX; imagine = topLeft.imagine + y * scaleY
        scaleX = (bottomRight.real - topLeft.real) / width
        scaleY = (bottomRight.imagine - topLeft.imagine) / height
    }
    
    func createMandelbrotRectFor(complex: Complex, zoomVal: Double) {
        self.zoomVal = zoomVal
        let zoom = Double(2.0 / Double(zoomVal))
        var topLeftPoint = complex
        var bottomRightPoint = complex
        topLeftPoint.real = topLeftPoint.real - zoom
        topLeftPoint.imagine = topLeftPoint.imagine - zoom
        bottomRightPoint.real = bottomRightPoint.real + zoom
        bottomRightPoint.imagine = bottomRightPoint.imagine + zoom
        
        //Initialize complex plane with zoom level
        self.complexPlane = ComplexPlane(topLeftPoint, bottomRightPoint)
        self.setNeedsDisplay()
    }
    
    func drawMandelbrotOnComplexPlane(rect: CGRect) {
        guard let context = UIGraphicsGetCurrentContext() else { return }

        let width = Double(rect.size.width)
        let height = Double(rect.size.height)
        let topLeft = complexPlane.topLeft

        let step = pixelValue

        var y = 0.0
        while y < height {
            var x = 0.0
            while x < width {
                // Compute complex number directly using precomputed scales
                let real = topLeft.real + x * scaleX
                let imagine = topLeft.imagine + y * scaleY
                let color = implementMandelbrotEquationOn(complexNum: Complex(real: real, imagine: imagine))

                context.setFillColor(color.cgColor)
                context.fill(CGRect(x: x, y: y, width: step, height: step))

                x += step
            }
            y += step
        }
    }
    
    func implementMandelbrotEquationOn(complexNum: Complex) -> UIColor {
        var Zn = Complex()
        let c = complexNum
        // Compare squared modulus to 4.0 to avoid expensive sqrt
        for i in 1...iterationCount {
            Zn = Zn * Zn + c
            let realSquare = Zn.real * Zn.real
            let imagineSquare = Zn.imagine * Zn.imagine
            let modulusSquared = realSquare + imagineSquare
            if modulusSquared >= 4.0 {
                return colorSet[min(i, colorSet.count - 1)]
            }
        }
        return .black
    }
    
    func convertViewCoordinatesToComplexCoordinates(x: Double, y: Double, rect: CGRect) -> Complex {
        let topLeft = complexPlane.topLeft
        let bottomRight = complexPlane.bottomRight
        
        let xPlot = x/Double(rect.size.width)
        let yPlot = y/Double(rect.size.height)
        
        let topReal = topLeft.real
        let bottomReal = xPlot * (bottomRight.real - topLeft.real)
        
        let topImagine = topLeft.imagine
        let bottomImagine = yPlot * (bottomRight.imagine - topLeft.imagine)
        
        let real = topReal + bottomReal
        let imagine = topImagine + bottomImagine
        
        return Complex(real: real, imagine: imagine)
    }
    
    func initializeColors() {
        // Only (re)initialize if palette size doesn't match the iteration count + 1
        if colorSet.count == iterationCount + 1 { return }
        colorSet.removeAll(keepingCapacity: true)
        for _ in 0...iterationCount {
            let r = CGFloat(arc4random()) / CGFloat(UInt32.max)
            let g = CGFloat(arc4random()) / CGFloat(UInt32.max)
            let b = CGFloat(arc4random()) / CGFloat(UInt32.max)
            colorSet.append(UIColor(red: r, green: g, blue: b, alpha: 1.0))
        }
    }
    
    @IBAction func handlePanGesture (sender: UITapGestureRecognizer) {
        if sender.state == .ended {
            var center = sender.location(in: self)
            print(center)
            zoomVal *= 2
            iterationCount = min(iterationCount + iterationIncrement, maxIterationCount)
            print("iterationCount:", iterationCount)
            self.createMandelbrotRectFor(complex: self.convertViewCoordinatesToComplexCoordinates(x: center.x, y: center.y, rect: self.rect), zoomVal: zoomVal)
        }
    }
}

