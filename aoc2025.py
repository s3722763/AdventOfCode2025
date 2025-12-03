import os
import sys
from pathlib import Path
from cocotb_tools.runner import get_runner

sim = "nvc"

def day1_test():
    proj_path = Path(__file__).resolve().parent / "day1"

    sys.path.append(str(proj_path))

    sources = [
        proj_path / "day1_pkg.vhd",
        proj_path / "day1.vhd",
        proj_path / "day1_tb.vhd"
    ]

    runner = get_runner(sim)
    runner.build(
        waves = True,
        always = True,
        verbose = True,
        clean = True,
        sources = sources,
        hdl_toplevel="day1_tb",
        parameters = {
            "G_PROBLEM_FILE": str(proj_path / "day1_test.txt")
        }
    )

    runner.test(hdl_toplevel="day1_tb", test_module="day1_test",waves=True)

def day1():
    proj_path = Path(__file__).resolve().parent / "day1"

    sys.path.append(str(proj_path))

    sources = [
        proj_path / "day1_pkg.vhd",
        proj_path / "day1.vhd",
        proj_path / "day1_tb.vhd"
    ]

    runner = get_runner(sim)
    runner.build(
        waves = True,
        always = True,
        verbose = True,
        clean = True,
        sources = sources,
        hdl_toplevel="day1_tb",
        parameters = {
            "G_PROBLEM_FILE": str(proj_path / "day1_input.txt")
        }
    )

    runner.test(hdl_toplevel="day1_tb", test_module="day1",waves=True)


if __name__ == "__main__":
    day1_test()

    day1()