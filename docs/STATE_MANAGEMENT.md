# State management

`AppProviders` provides configuration, network client and the mock repository. The example route creates its own ChangeNotifier; Provider disposes it. The example exposes initial, loading, success, empty and error states, and ignores async completion after disposal. Visual widget state can remain local. Existing Home state is unchanged.
