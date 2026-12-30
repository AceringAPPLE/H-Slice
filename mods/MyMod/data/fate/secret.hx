// Secret song: pressing 7 during FATE, or choosing Chart Editor, loads it instead of the editor.
// Both routes set PlayState.chartingMode. This watcher also runs while the game is fading out,
// when normal song scripts are frozen.
var watching = false;

function watch() {
    if (!watching || !PlayState.chartingMode) return;
    watching = false;
    PlayState.chartingMode = false;
    PlayState.isStoryMode = false;    // after the secret song, go back to Freeplay
    PlayState.instance.callOnLuas('goSecret', []);
}

// H-Slice calls onCreate on every HScript file and reports an error if there is none.
function onCreate() {}

function onCreatePost() {
    PlayState.chartingMode = false;
    watching = true;
    FlxG.signals.preUpdate.add(watch);
}

function onUpdate(elapsed) {
    if (watching && FlxG.keys.justPressed.SEVEN && !PlayState.instance.endingSong) {
        PlayState.chartingMode = true;
        PlayState.instance.inCutscene = true;    // stops the engine from opening the editor as well
    }
}

function onDestroy() {
    watching = false;
    FlxG.signals.preUpdate.remove(watch);
}
