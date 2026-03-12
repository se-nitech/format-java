FROM python:slim

RUN apt -y update && apt -y install git

# Java
RUN apt -y install openjdk-25-jre openjdk-25-jdk

# C/C++
RUN apt -y install gcc g++ gdb cppcheck clang clang-format

# python
RUN pip install yapf pycodestyle pydocstyle
# only for cli (vscode extentions work for editor)
RUN pip install flake8 autopep8

WORKDIR /mnt
