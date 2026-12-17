// Inserts an Event FX with "Process Volume after Event Effects" already ON (fadesAfterFx = true),
// so event volume and fades are applied after Melodyne instead of before it.
// Macro arguments: cid (plug-in class ID, default Melodyne), tail (seconds, default 0).

// Celemony's fixed VST3 class ID for Melodyne (same on every PC)
var kMelodyneCID = "{5653544D-6C70-676D-656C-6F64796E6520}";

function VolumeAfterFxTask ()
{
	this.interfaces = [Host.Interfaces.IEditTask, Host.Interfaces.IPersistAttributes];
	this.cid = kMelodyneCID;
	this.tail = 0;

	// IPersistAttributes (macro arguments)
	this.storeValues = function (attributes)
	{
		attributes.setAttribute ("cid", this.cid);
		attributes.setAttribute ("tail", this.tail);
		return Host.Results.kResultOk;
	}

	this.restoreValues = function (attributes)
	{
		if(attributes.contains ("cid") && String (attributes.getAttribute ("cid")) != "")
			this.cid = String (attributes.getAttribute ("cid"));
		if(attributes.contains ("tail"))
			this.tail = Number (attributes.getAttribute ("tail")) || 0;
		return Host.Results.kResultOk;
	}

	// IEditTask
	this.prepareEdit = function (context)
	{
		return Host.Results.kResultOk;
	}

	this.performEdit = function (context)
	{
		var fx = context.functions.root.createFunctions ("AudioEffectFunctions");
		var iterator = context.iterator;
		if(!fx || !iterator)
			return Host.Results.kResultFailed;

		var firstSlot = null;
		while(!iterator.done ())
		{
			var audioEvent = iterator.next ();
			var slot = fx.insertEventEffect (audioEvent, this.cid, true);
			if(this.tail != 0)
				fx.setEventEffectTail (audioEvent, this.tail);
			if(!firstSlot)
				firstSlot = slot;
		}
		if(firstSlot)
			firstSlot.openEditor ();
		return Host.Results.kResultOk;
	}
}

function createInstance ()
{
	return new VolumeAfterFxTask;
}
