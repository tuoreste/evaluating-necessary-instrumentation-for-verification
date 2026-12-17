# Generated from external/CoVerLang/Grammars/ContractParser.g4 by ANTLR 4.13.2
# encoding: utf-8
from antlr4 import *
from io import StringIO
import sys
if sys.version_info[1] > 5:
	from typing import TextIO
else:
	from typing.io import TextIO

def serializedATN():
    return [
        4,1,43,210,2,0,7,0,2,1,7,1,2,2,7,2,2,3,7,3,2,4,7,4,2,5,7,5,2,6,7,
        6,2,7,7,7,2,8,7,8,2,9,7,9,2,10,7,10,2,11,7,11,2,12,7,12,2,13,7,13,
        2,14,7,14,2,15,7,15,2,16,7,16,2,17,7,17,2,18,7,18,2,19,7,19,1,0,
        1,0,1,0,1,1,1,1,1,1,3,1,47,8,1,1,1,3,1,50,8,1,1,1,3,1,53,8,1,1,1,
        1,1,1,2,1,2,1,2,1,2,1,2,1,3,1,3,1,3,1,3,1,3,1,4,1,4,1,4,5,4,70,8,
        4,10,4,12,4,73,9,4,1,5,1,5,1,5,1,5,1,5,4,5,80,8,5,11,5,12,5,81,1,
        5,1,5,1,5,1,5,1,5,1,5,4,5,90,8,5,11,5,12,5,91,1,5,1,5,3,5,96,8,5,
        1,5,1,5,3,5,100,8,5,1,6,1,6,1,6,1,6,1,6,5,6,107,8,6,10,6,12,6,110,
        9,6,1,6,1,6,1,7,1,7,1,7,1,7,3,7,118,8,7,1,8,1,8,1,8,1,8,3,8,124,
        8,8,1,9,1,9,3,9,128,8,9,1,10,1,10,1,10,1,11,1,11,1,12,1,12,3,12,
        137,8,12,1,13,1,13,1,13,3,13,142,8,13,1,13,1,13,1,13,1,13,1,13,3,
        13,149,8,13,1,13,1,13,1,14,1,14,3,14,155,8,14,1,14,1,14,3,14,159,
        8,14,1,14,1,14,1,15,1,15,1,15,1,15,1,15,5,15,168,8,15,10,15,12,15,
        171,9,15,1,15,1,15,1,16,1,16,1,16,1,16,1,16,1,16,1,16,5,16,182,8,
        16,10,16,12,16,185,9,16,1,16,1,16,1,17,1,17,1,17,1,17,3,17,193,8,
        17,3,17,195,8,17,1,18,1,18,3,18,199,8,18,1,19,1,19,1,19,1,19,1,19,
        1,19,1,19,1,19,1,19,1,19,0,0,20,0,2,4,6,8,10,12,14,16,18,20,22,24,
        26,28,30,32,34,36,38,0,6,1,0,2,4,2,0,24,25,31,32,1,0,21,22,2,0,12,
        12,15,15,1,0,26,27,1,0,37,43,214,0,40,1,0,0,0,2,43,1,0,0,0,4,56,
        1,0,0,0,6,61,1,0,0,0,8,66,1,0,0,0,10,95,1,0,0,0,12,101,1,0,0,0,14,
        113,1,0,0,0,16,123,1,0,0,0,18,125,1,0,0,0,20,129,1,0,0,0,22,132,
        1,0,0,0,24,134,1,0,0,0,26,138,1,0,0,0,28,154,1,0,0,0,30,162,1,0,
        0,0,32,174,1,0,0,0,34,188,1,0,0,0,36,198,1,0,0,0,38,200,1,0,0,0,
        40,41,3,2,1,0,41,42,5,0,0,1,42,1,1,0,0,0,43,44,7,0,0,0,44,46,5,10,
        0,0,45,47,3,4,2,0,46,45,1,0,0,0,46,47,1,0,0,0,47,49,1,0,0,0,48,50,
        3,6,3,0,49,48,1,0,0,0,49,50,1,0,0,0,50,52,1,0,0,0,51,53,3,12,6,0,
        52,51,1,0,0,0,52,53,1,0,0,0,53,54,1,0,0,0,54,55,5,11,0,0,55,3,1,
        0,0,0,56,57,5,5,0,0,57,58,5,10,0,0,58,59,3,8,4,0,59,60,5,11,0,0,
        60,5,1,0,0,0,61,62,5,6,0,0,62,63,5,10,0,0,63,64,3,8,4,0,64,65,5,
        11,0,0,65,7,1,0,0,0,66,71,3,10,5,0,67,68,5,16,0,0,68,70,3,10,5,0,
        69,67,1,0,0,0,70,73,1,0,0,0,71,69,1,0,0,0,71,72,1,0,0,0,72,9,1,0,
        0,0,73,71,1,0,0,0,74,96,3,16,8,0,75,76,5,33,0,0,76,79,3,10,5,0,77,
        78,5,17,0,0,78,80,3,10,5,0,79,77,1,0,0,0,80,81,1,0,0,0,81,79,1,0,
        0,0,81,82,1,0,0,0,82,83,1,0,0,0,83,84,5,34,0,0,84,96,1,0,0,0,85,
        86,5,33,0,0,86,89,3,10,5,0,87,88,5,18,0,0,88,90,3,10,5,0,89,87,1,
        0,0,0,90,91,1,0,0,0,91,89,1,0,0,0,91,92,1,0,0,0,92,93,1,0,0,0,93,
        94,5,34,0,0,94,96,1,0,0,0,95,74,1,0,0,0,95,75,1,0,0,0,95,85,1,0,
        0,0,96,99,1,0,0,0,97,98,5,9,0,0,98,100,5,13,0,0,99,97,1,0,0,0,99,
        100,1,0,0,0,100,11,1,0,0,0,101,102,5,8,0,0,102,103,5,10,0,0,103,
        108,3,14,7,0,104,105,5,16,0,0,105,107,3,14,7,0,106,104,1,0,0,0,107,
        110,1,0,0,0,108,106,1,0,0,0,108,109,1,0,0,0,109,111,1,0,0,0,110,
        108,1,0,0,0,111,112,5,11,0,0,112,13,1,0,0,0,113,117,5,14,0,0,114,
        115,5,33,0,0,115,116,5,15,0,0,116,118,5,34,0,0,117,114,1,0,0,0,117,
        118,1,0,0,0,118,15,1,0,0,0,119,124,3,30,15,0,120,124,3,38,19,0,121,
        124,3,32,16,0,122,124,3,26,13,0,123,119,1,0,0,0,123,120,1,0,0,0,
        123,121,1,0,0,0,123,122,1,0,0,0,124,17,1,0,0,0,125,127,5,15,0,0,
        126,128,5,23,0,0,127,126,1,0,0,0,127,128,1,0,0,0,128,19,1,0,0,0,
        129,130,5,21,0,0,130,131,3,24,12,0,131,21,1,0,0,0,132,133,3,20,10,
        0,133,23,1,0,0,0,134,136,3,18,9,0,135,137,3,22,11,0,136,135,1,0,
        0,0,136,137,1,0,0,0,137,25,1,0,0,0,138,139,7,1,0,0,139,141,5,33,
        0,0,140,142,7,2,0,0,141,140,1,0,0,0,141,142,1,0,0,0,142,143,1,0,
        0,0,143,148,7,3,0,0,144,145,5,35,0,0,145,146,3,24,12,0,146,147,5,
        36,0,0,147,149,1,0,0,0,148,144,1,0,0,0,148,149,1,0,0,0,149,150,1,
        0,0,0,150,151,5,34,0,0,151,27,1,0,0,0,152,155,5,15,0,0,153,155,5,
        20,0,0,154,152,1,0,0,0,154,153,1,0,0,0,155,156,1,0,0,0,156,158,5,
        19,0,0,157,159,7,2,0,0,158,157,1,0,0,0,158,159,1,0,0,0,159,160,1,
        0,0,0,160,161,5,15,0,0,161,29,1,0,0,0,162,163,7,4,0,0,163,164,5,
        33,0,0,164,169,5,14,0,0,165,166,5,16,0,0,166,168,3,28,14,0,167,165,
        1,0,0,0,168,171,1,0,0,0,169,167,1,0,0,0,169,170,1,0,0,0,170,172,
        1,0,0,0,171,169,1,0,0,0,172,173,5,34,0,0,173,31,1,0,0,0,174,175,
        5,30,0,0,175,176,5,33,0,0,176,177,5,15,0,0,177,178,5,19,0,0,178,
        183,3,34,17,0,179,180,5,16,0,0,180,182,3,34,17,0,181,179,1,0,0,0,
        182,185,1,0,0,0,183,181,1,0,0,0,183,184,1,0,0,0,184,186,1,0,0,0,
        185,183,1,0,0,0,186,187,5,34,0,0,187,33,1,0,0,0,188,194,7,5,0,0,
        189,195,5,14,0,0,190,192,5,15,0,0,191,193,5,23,0,0,192,191,1,0,0,
        0,192,193,1,0,0,0,193,195,1,0,0,0,194,189,1,0,0,0,194,190,1,0,0,
        0,195,35,1,0,0,0,196,199,3,26,13,0,197,199,3,30,15,0,198,196,1,0,
        0,0,198,197,1,0,0,0,199,37,1,0,0,0,200,201,5,28,0,0,201,202,5,33,
        0,0,202,203,3,36,18,0,203,204,5,34,0,0,204,205,5,29,0,0,205,206,
        5,33,0,0,206,207,3,30,15,0,207,208,5,34,0,0,208,39,1,0,0,0,22,46,
        49,52,71,81,91,95,99,108,117,123,127,136,141,148,154,158,169,183,
        192,194,198
    ]

class ContractParser ( Parser ):

    grammarFileName = "ContractParser.g4"

    atn = ATNDeserializer().deserialize(serializedATN())

    decisionsToDFA = [ DFA(ds, i) for i, ds in enumerate(atn.decisionToState) ]

    sharedContextCache = PredictionContextCache()

    literalNames = [ "<INVALID>", "<INVALID>", "'CONTRACT'", "'CONTRACTXFAIL'", 
                     "'CONTRACTXSUCC'", "'PRE'", "'POST'", "'PARAM'", "'TAGS'", 
                     "'MSG'", "'{'", "'}'", "'R'", "<INVALID>", "<INVALID>", 
                     "<INVALID>", "','", "'^'", "'|'", "':'", "'$'", "'*'", 
                     "'&'", "'_arg'", "'read!'", "'write!'", "'call!'", 
                     "'call_tag!'", "'no!'", "'until!'", "'param!'", "'alloc!'", 
                     "'free!'", "'('", "')'", "'['", "']'", "'!='", "'>'", 
                     "'>='", "'<'", "'<='", "'^='", "'=='" ]

    symbolicNames = [ "<INVALID>", "WS", "ContractMarker", "ContractMarkerExpFail", 
                      "ContractMarkerExpSucc", "PreMarker", "PostMarker", 
                      "ParamMarker", "TagMarker", "MsgMarker", "ScopePrefix", 
                      "ScopePostfix", "RetSym", "String", "Variable", "NatNum", 
                      "ListSep", "XORSep", "ORSep", "MapSep", "TagParam", 
                      "Deref", "AddrOf", "MarkArg", "OPRead", "OPWrite", 
                      "OPCall", "OPCallTag", "OPRelease1", "OPRelease2", 
                      "OPParam", "OPAlloc", "OPFree", "OPPrefix", "OPPostfix", 
                      "RWOffsetPrefix", "RWOffsetSuffix", "ParamForbidEq", 
                      "ParamGt", "ParamGtEq", "ParamLt", "ParamLtEq", "ParamEqExcept", 
                      "ParamEq" ]

    RULE_start = 0
    RULE_contract = 1
    RULE_precondition = 2
    RULE_postcondition = 3
    RULE_exprList = 4
    RULE_exprFormula = 5
    RULE_functags = 6
    RULE_tagUnit = 7
    RULE_expression = 8
    RULE_natExpr = 9
    RULE_multExpr = 10
    RULE_mathOp = 11
    RULE_mathExpr = 12
    RULE_rwOp = 13
    RULE_varMap = 14
    RULE_callOp = 15
    RULE_paramOp = 16
    RULE_paramReq = 17
    RULE_relForbidden = 18
    RULE_releaseOp = 19

    ruleNames =  [ "start", "contract", "precondition", "postcondition", 
                   "exprList", "exprFormula", "functags", "tagUnit", "expression", 
                   "natExpr", "multExpr", "mathOp", "mathExpr", "rwOp", 
                   "varMap", "callOp", "paramOp", "paramReq", "relForbidden", 
                   "releaseOp" ]

    EOF = Token.EOF
    WS=1
    ContractMarker=2
    ContractMarkerExpFail=3
    ContractMarkerExpSucc=4
    PreMarker=5
    PostMarker=6
    ParamMarker=7
    TagMarker=8
    MsgMarker=9
    ScopePrefix=10
    ScopePostfix=11
    RetSym=12
    String=13
    Variable=14
    NatNum=15
    ListSep=16
    XORSep=17
    ORSep=18
    MapSep=19
    TagParam=20
    Deref=21
    AddrOf=22
    MarkArg=23
    OPRead=24
    OPWrite=25
    OPCall=26
    OPCallTag=27
    OPRelease1=28
    OPRelease2=29
    OPParam=30
    OPAlloc=31
    OPFree=32
    OPPrefix=33
    OPPostfix=34
    RWOffsetPrefix=35
    RWOffsetSuffix=36
    ParamForbidEq=37
    ParamGt=38
    ParamGtEq=39
    ParamLt=40
    ParamLtEq=41
    ParamEqExcept=42
    ParamEq=43

    def __init__(self, input:TokenStream, output:TextIO = sys.stdout):
        super().__init__(input, output)
        self.checkVersion("4.13.2")
        self._interp = ParserATNSimulator(self, self.atn, self.decisionsToDFA, self.sharedContextCache)
        self._predicates = None




    class StartContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser

        def contract(self):
            return self.getTypedRuleContext(ContractParser.ContractContext,0)


        def EOF(self):
            return self.getToken(ContractParser.EOF, 0)

        def getRuleIndex(self):
            return ContractParser.RULE_start

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitStart" ):
                return visitor.visitStart(self)
            else:
                return visitor.visitChildren(self)




    def start(self):

        localctx = ContractParser.StartContext(self, self._ctx, self.state)
        self.enterRule(localctx, 0, self.RULE_start)
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 40
            self.contract()
            self.state = 41
            self.match(ContractParser.EOF)
        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class ContractContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser

        def ScopePrefix(self):
            return self.getToken(ContractParser.ScopePrefix, 0)

        def ScopePostfix(self):
            return self.getToken(ContractParser.ScopePostfix, 0)

        def ContractMarker(self):
            return self.getToken(ContractParser.ContractMarker, 0)

        def ContractMarkerExpFail(self):
            return self.getToken(ContractParser.ContractMarkerExpFail, 0)

        def ContractMarkerExpSucc(self):
            return self.getToken(ContractParser.ContractMarkerExpSucc, 0)

        def precondition(self):
            return self.getTypedRuleContext(ContractParser.PreconditionContext,0)


        def postcondition(self):
            return self.getTypedRuleContext(ContractParser.PostconditionContext,0)


        def functags(self):
            return self.getTypedRuleContext(ContractParser.FunctagsContext,0)


        def getRuleIndex(self):
            return ContractParser.RULE_contract

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitContract" ):
                return visitor.visitContract(self)
            else:
                return visitor.visitChildren(self)




    def contract(self):

        localctx = ContractParser.ContractContext(self, self._ctx, self.state)
        self.enterRule(localctx, 2, self.RULE_contract)
        self._la = 0 # Token type
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 43
            _la = self._input.LA(1)
            if not((((_la) & ~0x3f) == 0 and ((1 << _la) & 28) != 0)):
                self._errHandler.recoverInline(self)
            else:
                self._errHandler.reportMatch(self)
                self.consume()
            self.state = 44
            self.match(ContractParser.ScopePrefix)
            self.state = 46
            self._errHandler.sync(self)
            _la = self._input.LA(1)
            if _la==5:
                self.state = 45
                self.precondition()


            self.state = 49
            self._errHandler.sync(self)
            _la = self._input.LA(1)
            if _la==6:
                self.state = 48
                self.postcondition()


            self.state = 52
            self._errHandler.sync(self)
            _la = self._input.LA(1)
            if _la==8:
                self.state = 51
                self.functags()


            self.state = 54
            self.match(ContractParser.ScopePostfix)
        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class PreconditionContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser

        def PreMarker(self):
            return self.getToken(ContractParser.PreMarker, 0)

        def ScopePrefix(self):
            return self.getToken(ContractParser.ScopePrefix, 0)

        def exprList(self):
            return self.getTypedRuleContext(ContractParser.ExprListContext,0)


        def ScopePostfix(self):
            return self.getToken(ContractParser.ScopePostfix, 0)

        def getRuleIndex(self):
            return ContractParser.RULE_precondition

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitPrecondition" ):
                return visitor.visitPrecondition(self)
            else:
                return visitor.visitChildren(self)




    def precondition(self):

        localctx = ContractParser.PreconditionContext(self, self._ctx, self.state)
        self.enterRule(localctx, 4, self.RULE_precondition)
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 56
            self.match(ContractParser.PreMarker)
            self.state = 57
            self.match(ContractParser.ScopePrefix)
            self.state = 58
            self.exprList()
            self.state = 59
            self.match(ContractParser.ScopePostfix)
        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class PostconditionContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser

        def PostMarker(self):
            return self.getToken(ContractParser.PostMarker, 0)

        def ScopePrefix(self):
            return self.getToken(ContractParser.ScopePrefix, 0)

        def exprList(self):
            return self.getTypedRuleContext(ContractParser.ExprListContext,0)


        def ScopePostfix(self):
            return self.getToken(ContractParser.ScopePostfix, 0)

        def getRuleIndex(self):
            return ContractParser.RULE_postcondition

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitPostcondition" ):
                return visitor.visitPostcondition(self)
            else:
                return visitor.visitChildren(self)




    def postcondition(self):

        localctx = ContractParser.PostconditionContext(self, self._ctx, self.state)
        self.enterRule(localctx, 6, self.RULE_postcondition)
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 61
            self.match(ContractParser.PostMarker)
            self.state = 62
            self.match(ContractParser.ScopePrefix)
            self.state = 63
            self.exprList()
            self.state = 64
            self.match(ContractParser.ScopePostfix)
        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class ExprListContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser

        def exprFormula(self, i:int=None):
            if i is None:
                return self.getTypedRuleContexts(ContractParser.ExprFormulaContext)
            else:
                return self.getTypedRuleContext(ContractParser.ExprFormulaContext,i)


        def ListSep(self, i:int=None):
            if i is None:
                return self.getTokens(ContractParser.ListSep)
            else:
                return self.getToken(ContractParser.ListSep, i)

        def getRuleIndex(self):
            return ContractParser.RULE_exprList

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitExprList" ):
                return visitor.visitExprList(self)
            else:
                return visitor.visitChildren(self)




    def exprList(self):

        localctx = ContractParser.ExprListContext(self, self._ctx, self.state)
        self.enterRule(localctx, 8, self.RULE_exprList)
        self._la = 0 # Token type
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 66
            self.exprFormula()
            self.state = 71
            self._errHandler.sync(self)
            _la = self._input.LA(1)
            while _la==16:
                self.state = 67
                self.match(ContractParser.ListSep)
                self.state = 68
                self.exprFormula()
                self.state = 73
                self._errHandler.sync(self)
                _la = self._input.LA(1)

        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class ExprFormulaContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser
            self.msg = None # Token

        def expression(self):
            return self.getTypedRuleContext(ContractParser.ExpressionContext,0)


        def MsgMarker(self):
            return self.getToken(ContractParser.MsgMarker, 0)

        def OPPrefix(self):
            return self.getToken(ContractParser.OPPrefix, 0)

        def exprFormula(self, i:int=None):
            if i is None:
                return self.getTypedRuleContexts(ContractParser.ExprFormulaContext)
            else:
                return self.getTypedRuleContext(ContractParser.ExprFormulaContext,i)


        def OPPostfix(self):
            return self.getToken(ContractParser.OPPostfix, 0)

        def String(self):
            return self.getToken(ContractParser.String, 0)

        def XORSep(self, i:int=None):
            if i is None:
                return self.getTokens(ContractParser.XORSep)
            else:
                return self.getToken(ContractParser.XORSep, i)

        def ORSep(self, i:int=None):
            if i is None:
                return self.getTokens(ContractParser.ORSep)
            else:
                return self.getToken(ContractParser.ORSep, i)

        def getRuleIndex(self):
            return ContractParser.RULE_exprFormula

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitExprFormula" ):
                return visitor.visitExprFormula(self)
            else:
                return visitor.visitChildren(self)




    def exprFormula(self):

        localctx = ContractParser.ExprFormulaContext(self, self._ctx, self.state)
        self.enterRule(localctx, 10, self.RULE_exprFormula)
        self._la = 0 # Token type
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 95
            self._errHandler.sync(self)
            la_ = self._interp.adaptivePredict(self._input,6,self._ctx)
            if la_ == 1:
                self.state = 74
                self.expression()
                pass

            elif la_ == 2:
                self.state = 75
                self.match(ContractParser.OPPrefix)
                self.state = 76
                self.exprFormula()
                self.state = 79 
                self._errHandler.sync(self)
                _la = self._input.LA(1)
                while True:
                    self.state = 77
                    self.match(ContractParser.XORSep)
                    self.state = 78
                    self.exprFormula()
                    self.state = 81 
                    self._errHandler.sync(self)
                    _la = self._input.LA(1)
                    if not (_la==17):
                        break

                self.state = 83
                self.match(ContractParser.OPPostfix)
                pass

            elif la_ == 3:
                self.state = 85
                self.match(ContractParser.OPPrefix)
                self.state = 86
                self.exprFormula()
                self.state = 89 
                self._errHandler.sync(self)
                _la = self._input.LA(1)
                while True:
                    self.state = 87
                    self.match(ContractParser.ORSep)
                    self.state = 88
                    self.exprFormula()
                    self.state = 91 
                    self._errHandler.sync(self)
                    _la = self._input.LA(1)
                    if not (_la==18):
                        break

                self.state = 93
                self.match(ContractParser.OPPostfix)
                pass


            self.state = 99
            self._errHandler.sync(self)
            _la = self._input.LA(1)
            if _la==9:
                self.state = 97
                self.match(ContractParser.MsgMarker)
                self.state = 98
                localctx.msg = self.match(ContractParser.String)


        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class FunctagsContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser

        def TagMarker(self):
            return self.getToken(ContractParser.TagMarker, 0)

        def ScopePrefix(self):
            return self.getToken(ContractParser.ScopePrefix, 0)

        def tagUnit(self, i:int=None):
            if i is None:
                return self.getTypedRuleContexts(ContractParser.TagUnitContext)
            else:
                return self.getTypedRuleContext(ContractParser.TagUnitContext,i)


        def ScopePostfix(self):
            return self.getToken(ContractParser.ScopePostfix, 0)

        def ListSep(self, i:int=None):
            if i is None:
                return self.getTokens(ContractParser.ListSep)
            else:
                return self.getToken(ContractParser.ListSep, i)

        def getRuleIndex(self):
            return ContractParser.RULE_functags

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitFunctags" ):
                return visitor.visitFunctags(self)
            else:
                return visitor.visitChildren(self)




    def functags(self):

        localctx = ContractParser.FunctagsContext(self, self._ctx, self.state)
        self.enterRule(localctx, 12, self.RULE_functags)
        self._la = 0 # Token type
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 101
            self.match(ContractParser.TagMarker)
            self.state = 102
            self.match(ContractParser.ScopePrefix)
            self.state = 103
            self.tagUnit()
            self.state = 108
            self._errHandler.sync(self)
            _la = self._input.LA(1)
            while _la==16:
                self.state = 104
                self.match(ContractParser.ListSep)
                self.state = 105
                self.tagUnit()
                self.state = 110
                self._errHandler.sync(self)
                _la = self._input.LA(1)

            self.state = 111
            self.match(ContractParser.ScopePostfix)
        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class TagUnitContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser

        def Variable(self):
            return self.getToken(ContractParser.Variable, 0)

        def OPPrefix(self):
            return self.getToken(ContractParser.OPPrefix, 0)

        def NatNum(self):
            return self.getToken(ContractParser.NatNum, 0)

        def OPPostfix(self):
            return self.getToken(ContractParser.OPPostfix, 0)

        def getRuleIndex(self):
            return ContractParser.RULE_tagUnit

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitTagUnit" ):
                return visitor.visitTagUnit(self)
            else:
                return visitor.visitChildren(self)




    def tagUnit(self):

        localctx = ContractParser.TagUnitContext(self, self._ctx, self.state)
        self.enterRule(localctx, 14, self.RULE_tagUnit)
        self._la = 0 # Token type
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 113
            self.match(ContractParser.Variable)
            self.state = 117
            self._errHandler.sync(self)
            _la = self._input.LA(1)
            if _la==33:
                self.state = 114
                self.match(ContractParser.OPPrefix)
                self.state = 115
                self.match(ContractParser.NatNum)
                self.state = 116
                self.match(ContractParser.OPPostfix)


        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class ExpressionContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser

        def callOp(self):
            return self.getTypedRuleContext(ContractParser.CallOpContext,0)


        def releaseOp(self):
            return self.getTypedRuleContext(ContractParser.ReleaseOpContext,0)


        def paramOp(self):
            return self.getTypedRuleContext(ContractParser.ParamOpContext,0)


        def rwOp(self):
            return self.getTypedRuleContext(ContractParser.RwOpContext,0)


        def getRuleIndex(self):
            return ContractParser.RULE_expression

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitExpression" ):
                return visitor.visitExpression(self)
            else:
                return visitor.visitChildren(self)




    def expression(self):

        localctx = ContractParser.ExpressionContext(self, self._ctx, self.state)
        self.enterRule(localctx, 16, self.RULE_expression)
        try:
            self.state = 123
            self._errHandler.sync(self)
            token = self._input.LA(1)
            if token in [26, 27]:
                self.enterOuterAlt(localctx, 1)
                self.state = 119
                self.callOp()
                pass
            elif token in [28]:
                self.enterOuterAlt(localctx, 2)
                self.state = 120
                self.releaseOp()
                pass
            elif token in [30]:
                self.enterOuterAlt(localctx, 3)
                self.state = 121
                self.paramOp()
                pass
            elif token in [24, 25, 31, 32]:
                self.enterOuterAlt(localctx, 4)
                self.state = 122
                self.rwOp()
                pass
            else:
                raise NoViableAltException(self)

        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class NatExprContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser

        def NatNum(self):
            return self.getToken(ContractParser.NatNum, 0)

        def MarkArg(self):
            return self.getToken(ContractParser.MarkArg, 0)

        def getRuleIndex(self):
            return ContractParser.RULE_natExpr

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitNatExpr" ):
                return visitor.visitNatExpr(self)
            else:
                return visitor.visitChildren(self)




    def natExpr(self):

        localctx = ContractParser.NatExprContext(self, self._ctx, self.state)
        self.enterRule(localctx, 18, self.RULE_natExpr)
        self._la = 0 # Token type
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 125
            self.match(ContractParser.NatNum)
            self.state = 127
            self._errHandler.sync(self)
            _la = self._input.LA(1)
            if _la==23:
                self.state = 126
                self.match(ContractParser.MarkArg)


        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class MultExprContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser

        def Deref(self):
            return self.getToken(ContractParser.Deref, 0)

        def mathExpr(self):
            return self.getTypedRuleContext(ContractParser.MathExprContext,0)


        def getRuleIndex(self):
            return ContractParser.RULE_multExpr

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitMultExpr" ):
                return visitor.visitMultExpr(self)
            else:
                return visitor.visitChildren(self)




    def multExpr(self):

        localctx = ContractParser.MultExprContext(self, self._ctx, self.state)
        self.enterRule(localctx, 20, self.RULE_multExpr)
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 129
            self.match(ContractParser.Deref)
            self.state = 130
            self.mathExpr()
        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class MathOpContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser

        def multExpr(self):
            return self.getTypedRuleContext(ContractParser.MultExprContext,0)


        def getRuleIndex(self):
            return ContractParser.RULE_mathOp

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitMathOp" ):
                return visitor.visitMathOp(self)
            else:
                return visitor.visitChildren(self)




    def mathOp(self):

        localctx = ContractParser.MathOpContext(self, self._ctx, self.state)
        self.enterRule(localctx, 22, self.RULE_mathOp)
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 132
            self.multExpr()
        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class MathExprContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser

        def natExpr(self):
            return self.getTypedRuleContext(ContractParser.NatExprContext,0)


        def mathOp(self):
            return self.getTypedRuleContext(ContractParser.MathOpContext,0)


        def getRuleIndex(self):
            return ContractParser.RULE_mathExpr

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitMathExpr" ):
                return visitor.visitMathExpr(self)
            else:
                return visitor.visitChildren(self)




    def mathExpr(self):

        localctx = ContractParser.MathExprContext(self, self._ctx, self.state)
        self.enterRule(localctx, 24, self.RULE_mathExpr)
        self._la = 0 # Token type
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 134
            self.natExpr()
            self.state = 136
            self._errHandler.sync(self)
            _la = self._input.LA(1)
            if _la==21:
                self.state = 135
                self.mathOp()


        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class RwOpContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser
            self.arg_index = None # Token
            self.alloc_size = None # MathExprContext

        def OPPrefix(self):
            return self.getToken(ContractParser.OPPrefix, 0)

        def OPPostfix(self):
            return self.getToken(ContractParser.OPPostfix, 0)

        def OPRead(self):
            return self.getToken(ContractParser.OPRead, 0)

        def OPWrite(self):
            return self.getToken(ContractParser.OPWrite, 0)

        def OPAlloc(self):
            return self.getToken(ContractParser.OPAlloc, 0)

        def OPFree(self):
            return self.getToken(ContractParser.OPFree, 0)

        def NatNum(self):
            return self.getToken(ContractParser.NatNum, 0)

        def RetSym(self):
            return self.getToken(ContractParser.RetSym, 0)

        def RWOffsetPrefix(self):
            return self.getToken(ContractParser.RWOffsetPrefix, 0)

        def RWOffsetSuffix(self):
            return self.getToken(ContractParser.RWOffsetSuffix, 0)

        def Deref(self):
            return self.getToken(ContractParser.Deref, 0)

        def AddrOf(self):
            return self.getToken(ContractParser.AddrOf, 0)

        def mathExpr(self):
            return self.getTypedRuleContext(ContractParser.MathExprContext,0)


        def getRuleIndex(self):
            return ContractParser.RULE_rwOp

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitRwOp" ):
                return visitor.visitRwOp(self)
            else:
                return visitor.visitChildren(self)




    def rwOp(self):

        localctx = ContractParser.RwOpContext(self, self._ctx, self.state)
        self.enterRule(localctx, 26, self.RULE_rwOp)
        self._la = 0 # Token type
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 138
            _la = self._input.LA(1)
            if not((((_la) & ~0x3f) == 0 and ((1 << _la) & 6492782592) != 0)):
                self._errHandler.recoverInline(self)
            else:
                self._errHandler.reportMatch(self)
                self.consume()
            self.state = 139
            self.match(ContractParser.OPPrefix)
            self.state = 141
            self._errHandler.sync(self)
            _la = self._input.LA(1)
            if _la==21 or _la==22:
                self.state = 140
                _la = self._input.LA(1)
                if not(_la==21 or _la==22):
                    self._errHandler.recoverInline(self)
                else:
                    self._errHandler.reportMatch(self)
                    self.consume()


            self.state = 143
            localctx.arg_index = self._input.LT(1)
            _la = self._input.LA(1)
            if not(_la==12 or _la==15):
                localctx.arg_index = self._errHandler.recoverInline(self)
            else:
                self._errHandler.reportMatch(self)
                self.consume()
            self.state = 148
            self._errHandler.sync(self)
            _la = self._input.LA(1)
            if _la==35:
                self.state = 144
                self.match(ContractParser.RWOffsetPrefix)
                self.state = 145
                localctx.alloc_size = self.mathExpr()
                self.state = 146
                self.match(ContractParser.RWOffsetSuffix)


            self.state = 150
            self.match(ContractParser.OPPostfix)
        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class VarMapContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser
            self.callP = None # Token
            self.contrP = None # Token

        def MapSep(self):
            return self.getToken(ContractParser.MapSep, 0)

        def NatNum(self, i:int=None):
            if i is None:
                return self.getTokens(ContractParser.NatNum)
            else:
                return self.getToken(ContractParser.NatNum, i)

        def TagParam(self):
            return self.getToken(ContractParser.TagParam, 0)

        def Deref(self):
            return self.getToken(ContractParser.Deref, 0)

        def AddrOf(self):
            return self.getToken(ContractParser.AddrOf, 0)

        def getRuleIndex(self):
            return ContractParser.RULE_varMap

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitVarMap" ):
                return visitor.visitVarMap(self)
            else:
                return visitor.visitChildren(self)




    def varMap(self):

        localctx = ContractParser.VarMapContext(self, self._ctx, self.state)
        self.enterRule(localctx, 28, self.RULE_varMap)
        self._la = 0 # Token type
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 154
            self._errHandler.sync(self)
            token = self._input.LA(1)
            if token in [15]:
                self.state = 152
                localctx.callP = self.match(ContractParser.NatNum)
                pass
            elif token in [20]:
                self.state = 153
                self.match(ContractParser.TagParam)
                pass
            else:
                raise NoViableAltException(self)

            self.state = 156
            self.match(ContractParser.MapSep)
            self.state = 158
            self._errHandler.sync(self)
            _la = self._input.LA(1)
            if _la==21 or _la==22:
                self.state = 157
                _la = self._input.LA(1)
                if not(_la==21 or _la==22):
                    self._errHandler.recoverInline(self)
                else:
                    self._errHandler.reportMatch(self)
                    self.consume()


            self.state = 160
            localctx.contrP = self.match(ContractParser.NatNum)
        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class CallOpContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser

        def OPPrefix(self):
            return self.getToken(ContractParser.OPPrefix, 0)

        def Variable(self):
            return self.getToken(ContractParser.Variable, 0)

        def OPPostfix(self):
            return self.getToken(ContractParser.OPPostfix, 0)

        def OPCall(self):
            return self.getToken(ContractParser.OPCall, 0)

        def OPCallTag(self):
            return self.getToken(ContractParser.OPCallTag, 0)

        def ListSep(self, i:int=None):
            if i is None:
                return self.getTokens(ContractParser.ListSep)
            else:
                return self.getToken(ContractParser.ListSep, i)

        def varMap(self, i:int=None):
            if i is None:
                return self.getTypedRuleContexts(ContractParser.VarMapContext)
            else:
                return self.getTypedRuleContext(ContractParser.VarMapContext,i)


        def getRuleIndex(self):
            return ContractParser.RULE_callOp

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitCallOp" ):
                return visitor.visitCallOp(self)
            else:
                return visitor.visitChildren(self)




    def callOp(self):

        localctx = ContractParser.CallOpContext(self, self._ctx, self.state)
        self.enterRule(localctx, 30, self.RULE_callOp)
        self._la = 0 # Token type
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 162
            _la = self._input.LA(1)
            if not(_la==26 or _la==27):
                self._errHandler.recoverInline(self)
            else:
                self._errHandler.reportMatch(self)
                self.consume()
            self.state = 163
            self.match(ContractParser.OPPrefix)
            self.state = 164
            self.match(ContractParser.Variable)
            self.state = 169
            self._errHandler.sync(self)
            _la = self._input.LA(1)
            while _la==16:
                self.state = 165
                self.match(ContractParser.ListSep)
                self.state = 166
                self.varMap()
                self.state = 171
                self._errHandler.sync(self)
                _la = self._input.LA(1)

            self.state = 172
            self.match(ContractParser.OPPostfix)
        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class ParamOpContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser

        def OPParam(self):
            return self.getToken(ContractParser.OPParam, 0)

        def OPPrefix(self):
            return self.getToken(ContractParser.OPPrefix, 0)

        def NatNum(self):
            return self.getToken(ContractParser.NatNum, 0)

        def MapSep(self):
            return self.getToken(ContractParser.MapSep, 0)

        def paramReq(self, i:int=None):
            if i is None:
                return self.getTypedRuleContexts(ContractParser.ParamReqContext)
            else:
                return self.getTypedRuleContext(ContractParser.ParamReqContext,i)


        def OPPostfix(self):
            return self.getToken(ContractParser.OPPostfix, 0)

        def ListSep(self, i:int=None):
            if i is None:
                return self.getTokens(ContractParser.ListSep)
            else:
                return self.getToken(ContractParser.ListSep, i)

        def getRuleIndex(self):
            return ContractParser.RULE_paramOp

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitParamOp" ):
                return visitor.visitParamOp(self)
            else:
                return visitor.visitChildren(self)




    def paramOp(self):

        localctx = ContractParser.ParamOpContext(self, self._ctx, self.state)
        self.enterRule(localctx, 32, self.RULE_paramOp)
        self._la = 0 # Token type
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 174
            self.match(ContractParser.OPParam)
            self.state = 175
            self.match(ContractParser.OPPrefix)
            self.state = 176
            self.match(ContractParser.NatNum)
            self.state = 177
            self.match(ContractParser.MapSep)
            self.state = 178
            self.paramReq()
            self.state = 183
            self._errHandler.sync(self)
            _la = self._input.LA(1)
            while _la==16:
                self.state = 179
                self.match(ContractParser.ListSep)
                self.state = 180
                self.paramReq()
                self.state = 185
                self._errHandler.sync(self)
                _la = self._input.LA(1)

            self.state = 186
            self.match(ContractParser.OPPostfix)
        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class ParamReqContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser
            self.value = None # Token

        def ParamEqExcept(self):
            return self.getToken(ContractParser.ParamEqExcept, 0)

        def ParamEq(self):
            return self.getToken(ContractParser.ParamEq, 0)

        def ParamForbidEq(self):
            return self.getToken(ContractParser.ParamForbidEq, 0)

        def ParamGt(self):
            return self.getToken(ContractParser.ParamGt, 0)

        def ParamGtEq(self):
            return self.getToken(ContractParser.ParamGtEq, 0)

        def ParamLt(self):
            return self.getToken(ContractParser.ParamLt, 0)

        def ParamLtEq(self):
            return self.getToken(ContractParser.ParamLtEq, 0)

        def Variable(self):
            return self.getToken(ContractParser.Variable, 0)

        def NatNum(self):
            return self.getToken(ContractParser.NatNum, 0)

        def MarkArg(self):
            return self.getToken(ContractParser.MarkArg, 0)

        def getRuleIndex(self):
            return ContractParser.RULE_paramReq

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitParamReq" ):
                return visitor.visitParamReq(self)
            else:
                return visitor.visitChildren(self)




    def paramReq(self):

        localctx = ContractParser.ParamReqContext(self, self._ctx, self.state)
        self.enterRule(localctx, 34, self.RULE_paramReq)
        self._la = 0 # Token type
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 188
            _la = self._input.LA(1)
            if not((((_la) & ~0x3f) == 0 and ((1 << _la) & 17454747090944) != 0)):
                self._errHandler.recoverInline(self)
            else:
                self._errHandler.reportMatch(self)
                self.consume()
            self.state = 194
            self._errHandler.sync(self)
            token = self._input.LA(1)
            if token in [14]:
                self.state = 189
                localctx.value = self.match(ContractParser.Variable)
                pass
            elif token in [15]:
                self.state = 190
                localctx.value = self.match(ContractParser.NatNum)
                self.state = 192
                self._errHandler.sync(self)
                _la = self._input.LA(1)
                if _la==23:
                    self.state = 191
                    self.match(ContractParser.MarkArg)


                pass
            else:
                raise NoViableAltException(self)

        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class RelForbiddenContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser

        def rwOp(self):
            return self.getTypedRuleContext(ContractParser.RwOpContext,0)


        def callOp(self):
            return self.getTypedRuleContext(ContractParser.CallOpContext,0)


        def getRuleIndex(self):
            return ContractParser.RULE_relForbidden

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitRelForbidden" ):
                return visitor.visitRelForbidden(self)
            else:
                return visitor.visitChildren(self)




    def relForbidden(self):

        localctx = ContractParser.RelForbiddenContext(self, self._ctx, self.state)
        self.enterRule(localctx, 36, self.RULE_relForbidden)
        try:
            self.state = 198
            self._errHandler.sync(self)
            token = self._input.LA(1)
            if token in [24, 25, 31, 32]:
                self.enterOuterAlt(localctx, 1)
                self.state = 196
                self.rwOp()
                pass
            elif token in [26, 27]:
                self.enterOuterAlt(localctx, 2)
                self.state = 197
                self.callOp()
                pass
            else:
                raise NoViableAltException(self)

        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx


    class ReleaseOpContext(ParserRuleContext):
        __slots__ = 'parser'

        def __init__(self, parser, parent:ParserRuleContext=None, invokingState:int=-1):
            super().__init__(parent, invokingState)
            self.parser = parser
            self.forbidden = None # RelForbiddenContext
            self.until = None # CallOpContext

        def OPRelease1(self):
            return self.getToken(ContractParser.OPRelease1, 0)

        def OPPrefix(self, i:int=None):
            if i is None:
                return self.getTokens(ContractParser.OPPrefix)
            else:
                return self.getToken(ContractParser.OPPrefix, i)

        def OPPostfix(self, i:int=None):
            if i is None:
                return self.getTokens(ContractParser.OPPostfix)
            else:
                return self.getToken(ContractParser.OPPostfix, i)

        def OPRelease2(self):
            return self.getToken(ContractParser.OPRelease2, 0)

        def relForbidden(self):
            return self.getTypedRuleContext(ContractParser.RelForbiddenContext,0)


        def callOp(self):
            return self.getTypedRuleContext(ContractParser.CallOpContext,0)


        def getRuleIndex(self):
            return ContractParser.RULE_releaseOp

        def accept(self, visitor:ParseTreeVisitor):
            if hasattr( visitor, "visitReleaseOp" ):
                return visitor.visitReleaseOp(self)
            else:
                return visitor.visitChildren(self)




    def releaseOp(self):

        localctx = ContractParser.ReleaseOpContext(self, self._ctx, self.state)
        self.enterRule(localctx, 38, self.RULE_releaseOp)
        try:
            self.enterOuterAlt(localctx, 1)
            self.state = 200
            self.match(ContractParser.OPRelease1)
            self.state = 201
            self.match(ContractParser.OPPrefix)
            self.state = 202
            localctx.forbidden = self.relForbidden()
            self.state = 203
            self.match(ContractParser.OPPostfix)
            self.state = 204
            self.match(ContractParser.OPRelease2)
            self.state = 205
            self.match(ContractParser.OPPrefix)
            self.state = 206
            localctx.until = self.callOp()
            self.state = 207
            self.match(ContractParser.OPPostfix)
        except RecognitionException as re:
            localctx.exception = re
            self._errHandler.reportError(self, re)
            self._errHandler.recover(self, re)
        finally:
            self.exitRule()
        return localctx





