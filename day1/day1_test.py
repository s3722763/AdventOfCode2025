import cocotb
from cocotb.triggers import Timer, RisingEdge

@cocotb.test()
async def day1_test(dut):
    while dut.done.value == 0:
        await RisingEdge(dut.clk)
    
    assert dut.part1_answer.value == 3
    assert dut.part2_answer.value == 6