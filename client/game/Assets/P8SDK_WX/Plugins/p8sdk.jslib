mergeInto(LibraryManager.library, {
    P8Log: function (message) {
        console.log(UTF8ToString(message));
    },
});