**This wiki is under construction; see [GitHub #57](https://github.com/NOAA-OWP/wres/issues/57)**

Basic instructions for cloning, building, and unit testing the WRES software, as well as executing it with a simple example, are provided in the [landing page](https://github.com/NOAA-OWP/wres) for this WRES GitHub project. This wiki provides more detailed instructions related to specific needs of developers or links to other wiki pages to provide that information.

# Instructions for developing WRES in an IDE

Instructions below are provided for [Eclipse](https://www.eclipse.org/downloads) and [IntelliJ IDEA](https://www.jetbrains.com/idea/download)(community edition), which are the IDEs that have been employed by the WRES team developers. Of those two, Intellij IDEA is recommended. Note that, when setting up Eclipse, choose "Java Developer" profile to be installed.

## What version of Java do I need? 

Use your package manager to install the latest OpenJDK >17. As described below, the WRES uses a Gradle toolchain, so builds through Gradle will automatically employ the correct version of Java. This local install is necessary in order for the IDE to employ the correct version of Java, or a compatible version, when building through the IDE during development.

## How do I prepare my IDE for WRES development?

The WRES uses the Gradle build tool:

https://docs.gradle.org/current/userguide/userguide.html

You will need to install a Gradle plugin for your IDE. It is also recommended that you install tools to help with static analysis, such as SonarLint, and a protocol buffers plugin to work with protocol buffers, which are used for messaging between various modules.

## How do I setup a development project in my IDE given I already have a clone of the repository?

In both Eclipse and IntelliJ IDEA, import the WRES project, using your clone, into your IDE. Be sure to import it as a Gradle project.

## How should I build the code and unit test the software within the IDEA?

You should delegate to Gradle when building and testing the project in order to ensure accurate/consistent builds. The project may not build accurately when delegating to your IDE. 

To select the build environment in IDEA, navigate to Settings -> Build, Execution, Deployment -> Gradle and choose Gradle (default) for Build and run using and Run tests using (tested with IDEA version 2022.3.2 Community Edition). In between a full clean/build, you may elect to use the IDE build tools, in order to achieve improved performance. For example, when developing unit tests, it is quicker to build and run these tests using the IDE.

As of 20230224, the WRES is built against Java 17. This is managed with a Gradle toolchain in the build.gradle of each project. The purpose of the toolchain is to acquire (if needed) and apply a compatible JDK during the build pipeline, rather than delegate to whatever JDK is being used to run the Gradle daemon.

## How do I setup code formatting rules employed for WRES development?

To facilitate following the established OWP/WRES guidelines on formatting, there are formatting rules in the repository for Eclipse and IntelliJ IDEA.

**For Eclipse users**, there are two files to import. Navigate to,

Window -> Preferences -> Java -> Code Style -> Clean Up

and import,

`[repository clone]/devUtils/wres_eclipse_cleanup_profile.xml`

Then, navigate to,

Window -> Preferences -> Java -> Code Style -> Formatter

and import,

`[repository clone]/devUtils/wres_eclipse_format_settings.xml`

**For intellij idea users**, there is one file to import. Navigate to,

File -> Settings -> Editor -> Java

and select the Scheme (Gear button/downarrow),

`[repository clone]/devUtils/wres_idea_format_settings.xml`

# Instructions for editing wikis

Writing and editing wikis comes with two rules:

**RULE 1: If a Table of Contents is deemed necessary, then use the `add_toc.sh` script in the `wres.wiki` repository.** To do so, do the following:

1. Check out the `wres.wiki` repository and identify the markdown to which a ToC is to be added.
2. Run `add_toc.sh markdown.md` for the desired markdown file.
3. Review the `.new` version of the file that it creates. Edit as necessary.
4. Move the `.new` version into place.
5. Push the changes to the `wres.wiki` repository. 

The above process needs to be repeated whenever a section header is modified, added, or deleted in a wiki with a ToC.  

**RULE 2: If enumerations (i.e. numbered sections) are deemed necessary, then declare an anchor for each enumerated heading, as described below, and refer to the non-enumerated anchor instead of the raw link whenever you want to refer to the section.** In this way, we are able to keep section numbers out of references so that section numbers can be modified (e.g., due to new sections or reordering) without having to update every reference.

An anchor is created by using the `a` HTML tag and defining a `name` for the anchor as an attribute. For example:

```
<a name="what-are-the-other-capabilities-of-the-wres"></a>
# 1.1 What are the other capabilities of the WRES?
```

Whenever that header/section is referenced elsewhere, the anchor <ins>must</ins> be used instead of the direct header link. In the example above, the anchor link would be referenced as, `...#what-are-the-other-capabilities-of-the-wres`, where `...` is the wiki containing the anchor. 

