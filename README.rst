This program is in Polish language.
It allows for transferring data by:

* TCP streams

* from/to file

* from/to stdio


It allows for operations:

* duplicating data stream - for example writing simultaneously to file and to TCP connection

* calculating MD5 sum (TODO)

* generate certain amount of data

* measuring the speed of data processing/moving

* changing the size of memory buffer

* using single buffer

* using multiple buffers and two threads (reader, writer) for smoother transfers

Documentation (in Polish) - see docs.txt

License - MIT

Unit tests
----------

Run ``make test`` from the repository root, or use CMake and CTest in a
separate build directory.

.. code-block:: sh

    mkdir build-tests
    cd build-tests
    cmake -DBUILD_TESTING=ON ..
    cmake --build . --target jeton_tests
    ctest --output-on-failure

The tests use in-memory buffers and require no external test framework.
Pass ``-DBUILD_TESTING=OFF`` to CMake to build only the program.
