package s.macro;

import haxe.macro.Context;
import haxe.macro.Expr.Field;

class Builder {
    final fields:Array<Field>;

    public function new() {
        fields = Context.getBuildFields();    
    }

    function addField(name) {
        
    }
}