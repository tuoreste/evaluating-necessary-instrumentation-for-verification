# Generated from external/CoVerLang/Grammars/ContractParser.g4 by ANTLR 4.13.2
from antlr4 import *
if "." in __name__:
    from .ContractParser import ContractParser
else:
    from ContractParser import ContractParser

# This class defines a complete generic visitor for a parse tree produced by ContractParser.

class ContractParserVisitor(ParseTreeVisitor):

    # Visit a parse tree produced by ContractParser#start.
    def visitStart(self, ctx:ContractParser.StartContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#contract.
    def visitContract(self, ctx:ContractParser.ContractContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#precondition.
    def visitPrecondition(self, ctx:ContractParser.PreconditionContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#postcondition.
    def visitPostcondition(self, ctx:ContractParser.PostconditionContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#exprList.
    def visitExprList(self, ctx:ContractParser.ExprListContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#exprFormula.
    def visitExprFormula(self, ctx:ContractParser.ExprFormulaContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#functags.
    def visitFunctags(self, ctx:ContractParser.FunctagsContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#tagUnit.
    def visitTagUnit(self, ctx:ContractParser.TagUnitContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#expression.
    def visitExpression(self, ctx:ContractParser.ExpressionContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#natExpr.
    def visitNatExpr(self, ctx:ContractParser.NatExprContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#multExpr.
    def visitMultExpr(self, ctx:ContractParser.MultExprContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#mathOp.
    def visitMathOp(self, ctx:ContractParser.MathOpContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#mathExpr.
    def visitMathExpr(self, ctx:ContractParser.MathExprContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#rwOp.
    def visitRwOp(self, ctx:ContractParser.RwOpContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#varMap.
    def visitVarMap(self, ctx:ContractParser.VarMapContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#callOp.
    def visitCallOp(self, ctx:ContractParser.CallOpContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#paramOp.
    def visitParamOp(self, ctx:ContractParser.ParamOpContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#paramReq.
    def visitParamReq(self, ctx:ContractParser.ParamReqContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#relForbidden.
    def visitRelForbidden(self, ctx:ContractParser.RelForbiddenContext):
        return self.visitChildren(ctx)


    # Visit a parse tree produced by ContractParser#releaseOp.
    def visitReleaseOp(self, ctx:ContractParser.ReleaseOpContext):
        return self.visitChildren(ctx)



del ContractParser