using System;

namespace UltimateMathsAdventure
{
    /// <summary>Deterministic arithmetic helpers. Content and validators, never generated dialogue, decide correctness.</summary>
    public static class MathsValidator
    {
        public static int Add(int a,int b) => checked(a+b);
        public static int Multiply(int a,int b) => checked(a*b);
        public static int RectangleArea(int length,int width)
        {
            if(length<0 || width<0) throw new ArgumentOutOfRangeException("Dimensions cannot be negative.");
            return checked(length*width);
        }
        public static int RectanglePerimeter(int length,int width)
        {
            if(length<0 || width<0) throw new ArgumentOutOfRangeException("Dimensions cannot be negative.");
            return checked(2*checked(length+width));
        }
        public static bool IsCorrectIntegerAnswer(string answer,int expected)
        {
            return int.TryParse(answer,out int actual) && actual==expected;
        }
    }
}
