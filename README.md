# Status 
 
CI build available at [ITI VHL](https://build.fhir.org/ig/IHE/ITI.VHL/branches/master/index.html) 

# Building locally

Build scripts (`_build.*`, `_updatePublisher.*`, `_genonce.*`, `_gencontinuous.*`) are no longer allowed in this repository. The IG Publisher (seen with 3.0.11) reports scripts committed to the root folder as an error, and announces that a future version will stop the build and that the ci-build will refuse the IG.

Get the scripts from [HL7/ig-publisher-scripts](https://github.com/HL7/ig-publisher-scripts) and keep them as local copies only; they are listed in `.gitignore`. Alternatively, download the [IG Publisher](https://github.com/HL7/fhir-ig-publisher/releases/latest) to `input-cache/publisher.jar` and run:

```
java -jar input-cache/publisher.jar -ig .
```

# History 

First draft of Volume 1 is [in a google document](https://docs.google.com/document/d/1yidC89m90LsoYU89dkodLU2Wd8BBNAzjAchrRbO51uE/edit?tab=t.0)



