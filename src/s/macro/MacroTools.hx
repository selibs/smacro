package s.macro;

#if macro
import haxe.macro.Expr;
import haxe.macro.Type;

using haxe.macro.TypeTools;

class MacroTools {
	public static function toTypeParamDecl(t:TypeParameter):TypeParamDecl {
		var tp = t.t.getClass();
		return {
			name: t.name,
			constraints: switch tp.kind {
				case KTypeParameter(constraints):
					constraints.map(c -> c.toComplexType());
				default: null;
			},
			defaultType: t.defaultType?.toComplexType(),
			// params: [], // TODO
			meta: tp.meta.get()
		}
	}
}
#end
