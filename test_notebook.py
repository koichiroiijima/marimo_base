import marimo

__generated_with = "0.18.4"
app = marimo.App(width="medium")


@app.cell
def _():
    import numpy as np
    return (np,)


@app.cell
def _(np):
    r = np.random.randint([2,2])
    return (r,)


@app.cell
def _(r):
    print(r)
    return


@app.cell
def _():
    import fastapi
    return


@app.cell
def _():
    import shutil
    import os
    return os, shutil


@app.cell
def _(shutil):
    print(shutil.which("node"))
    return


@app.cell
def _(os):
    os.environ
    return


@app.cell
def _(os):
    print(os.getcwd())
    return


@app.cell
def _(os):
    os.listdir('/home/appuser/')
    return


@app.cell
def _():
    from os import system
    system("cat ../.bashrc")
    return


if __name__ == "__main__":
    app.run()
