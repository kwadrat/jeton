TARGET = jeton
CXX = c++
CMF = #-s -O6
NET_SIMPLE = 0
LDFLAGS = $(CMF) #-g
CCFLAGS = $(CMF) -D NET_SIMPLE=$(NET_SIMPLE) -I include -MD -Wall
BDIR = build
TEST_OBJECTS = $(BDIR)/fgi.o $(BDIR)/procx.o $(BDIR)/scmpx.o
.PHONY: all clean test
all: $(BDIR) $(BDIR)/$(TARGET)
SDIR = src
VPATH = $(SDIR)
$(BDIR)/$(TARGET):
	$(CXX) $(LDFLAGS) -o $(BDIR)/$(TARGET) $(wildcard $(BDIR)/*.o) -lpthread
$(BDIR)/$(TARGET): $(BDIR)/helpx.o
$(BDIR)/$(TARGET): $(BDIR)/logx.o
$(BDIR)/$(TARGET): $(BDIR)/masterx.o
$(BDIR)/$(TARGET): $(BDIR)/procx.o
$(BDIR)/$(TARGET): $(BDIR)/scmpx.o
$(BDIR)/$(TARGET): $(BDIR)/fsi.o
$(BDIR)/$(TARGET): $(BDIR)/fso.o
$(BDIR)/$(TARGET): $(BDIR)/fkopier.o
$(BDIR)/$(TARGET): $(BDIR)/fy.o
$(BDIR)/$(TARGET): $(BDIR)/fsmar.o
$(BDIR)/$(TARGET): $(BDIR)/semx.o
$(BDIR)/$(TARGET): $(BDIR)/fcat.o
$(BDIR)/$(TARGET): $(BDIR)/rvrx.o
$(BDIR)/$(TARGET): $(BDIR)/ffi.o
$(BDIR)/$(TARGET): $(BDIR)/ffo.o
$(BDIR)/$(TARGET): $(BDIR)/ftoc.o
$(BDIR)/$(TARGET): $(BDIR)/ftis.o
$(BDIR)/$(TARGET): $(BDIR)/ftos.o
$(BDIR)/$(TARGET): $(BDIR)/ftic.o
$(BDIR)/$(TARGET): $(BDIR)/facptr.o
$(BDIR)/$(TARGET): $(BDIR)/fgi.o
$(BDIR)/$(TARGET): $(BDIR)/fmd5.o
$(BDIR)/$(TARGET): $(BDIR)/$(TARGET).o
$(BDIR)/%.o: %.cpp | $(BDIR)
	$(CXX) $(CCFLAGS) -c $< -o $(@)
test: $(BDIR)/jeton_tests
	$(BDIR)/jeton_tests
$(BDIR)/jeton_tests: tests/unit.cpp $(TEST_OBJECTS)
	$(CXX) $(CCFLAGS) -MF $@.d -MT $@ $(LDFLAGS) -o $@ $< $(TEST_OBJECTS)
clean:
	rm -f $(BDIR)/*.d $(BDIR)/*.o $(BDIR)/$(TARGET) $(BDIR)/jeton_tests
$(BDIR):
	mkdir $(BDIR)
-include $(wildcard $(BDIR)/*.d)
