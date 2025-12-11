# Minimal reproducible environment for the sample task
FROM python:3.10-slim

# avoid interactive prompts
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends git ca-certificates curl bash \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work

# copy requirements and install
COPY requirements.txt /work/requirements.txt
RUN pip install --no-cache-dir -r /work/requirements.txt

# copy task files
COPY . /work

# make scripts executable
RUN chmod +x /work/solution.sh /work/run-tests.sh

# default test dir expected by tests
ENV TEST_DIR=/work/tests

# default command: run test harness
CMD ["bash", "-lc", "./run-tests.sh"]
