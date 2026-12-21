using NUnit.Framework;

namespace UltimateMathsAdventure.Tests
{
    public sealed class MathsValidatorTests
    {
        [TestCase(4,6,10)]
        [TestCase(0,0,0)]
        [TestCase(-3,8,5)]
        public void Add_ReturnsExpected(int a,int b,int expected) => Assert.AreEqual(expected,MathsValidator.Add(a,b));

        [TestCase(4,6,24)]
        [TestCase(0,9,0)]
        public void Multiply_ReturnsExpected(int a,int b,int expected) => Assert.AreEqual(expected,MathsValidator.Multiply(a,b));

        [Test]
        public void RectangleArea_UsesLengthTimesWidth() => Assert.AreEqual(24,MathsValidator.RectangleArea(6,4));

        [Test]
        public void RectanglePerimeter_UsesTwiceTheSum() => Assert.AreEqual(20,MathsValidator.RectanglePerimeter(6,4));

        [Test]
        public void IntegerAnswer_RejectsIncorrectAndNonNumericInput()
        {
            Assert.IsTrue(MathsValidator.IsCorrectIntegerAnswer("24",24));
            Assert.IsFalse(MathsValidator.IsCorrectIntegerAnswer("25",24));
            Assert.IsFalse(MathsValidator.IsCorrectIntegerAnswer("twenty four",24));
        }
    }
}
