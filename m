Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oSVYK-0005TX-Rr
	for mharc-grub-devel@gnu.org; Sun, 28 Aug 2022 23:35:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40042)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oSVYJ-0005Rd-9E
 for grub-devel@gnu.org; Sun, 28 Aug 2022 23:35:07 -0400
Received: from mail-vs1-xe32.google.com ([2607:f8b0:4864:20::e32]:46916)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oSVYF-00050g-2C
 for grub-devel@gnu.org; Sun, 28 Aug 2022 23:35:06 -0400
Received: by mail-vs1-xe32.google.com with SMTP id d126so7098781vsd.13
 for <grub-devel@gnu.org>; Sun, 28 Aug 2022 20:35:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=3wWeWPkVeWdZvB+bObFJuZXycrTT7G1xpiMnyG+5bvo=;
 b=Lpm/iT52rGTOAuWLor2EUvNFJ6sxLN3S2YKP/5E+/DWJYN6JrX+GmDbgCSLju+vGLA
 YAIe9KmkjJv2ZxTd6//alHOWvozhNBzt2ct0U1Y1M7iRiJwXO9h3UTvJbIBDGFGkl7A9
 FONqcQhSlFRlqsPHSLkBa8uSZvs0i1XsY0RYosveegsX8mMhdn2Ci4XsrQnoH+gOc8Yc
 5OWcb9N/3aK3jbKC9D7I8Og5n8D2vMG/pmkEHXKX5f3Vnh9LcNSqFDZiRgIS8wDqbOv8
 uxU/bM6fer9BrwA05Z/BG9Pla9a+JsZxF6DtpUr+RovpnUQkfi/AOmEd1HnKjb8rdbuU
 8BPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=3wWeWPkVeWdZvB+bObFJuZXycrTT7G1xpiMnyG+5bvo=;
 b=s+F0vJkq407v6WBMQ5LQW6enZH06qCB1xGDcEmWLQPZkHBFotPcWmhL47hCOnpLphT
 LPOK7aFTZMOsjc8YyaJiZ+ZDC9GCI1BeOKQft1PO1ZsxgAa7UaxKMbbxcktgzmEnb7yF
 fnCBhG+59NsG/2yhG2xZcvWNI2ev7Ecqb81MISanCipnApiblW4KL2UFdxmEXyzKHgzT
 agsRMVQxFIXDDl731Zz4fRP8JApXVYXkGlf9b16odn4Y7cMFQLch34flD7Biw8r/EDPy
 Zg8ezWFFU34MYj8QDxy7i/RKjfT/qQQyZOHMyD3bIEioLQi/7Dd62zwy5RrwaYMCZcdM
 KpkQ==
X-Gm-Message-State: ACgBeo0LcuGe1mHpImAjUzqud0K49z/8F4ui2WsjNgwwOY6rdxyR5SiP
 YEgavpAmU8mrIpe8YUWe9/HD8Q==
X-Google-Smtp-Source: AA6agR6drYVSRPpl5ft9oZ5KGR4UYUqmPsAgElYb18xDBpzspKS8T49hyJ72v8L0oDXYPxUtdfpVfA==
X-Received: by 2002:a67:dd12:0:b0:384:ce1e:1e84 with SMTP id
 y18-20020a67dd12000000b00384ce1e1e84mr2526599vsj.39.1661744101661; 
 Sun, 28 Aug 2022 20:35:01 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 u145-20020a1f2e97000000b003947087bb6csm166016vku.31.2022.08.28.20.35.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 28 Aug 2022 20:35:01 -0700 (PDT)
Date: Sun, 28 Aug 2022 22:34:58 -0500
From: Glenn Washburn <development@efficientek.com>
To: Flavio Suligoi <f.suligoi@asem.it>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Paul Menzel
 <pmenzel@molgen.mpg.de>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v3] version: add a module to get GRUB version
Message-ID: <20220828223458.6e7b408d@crass-HP-ZBook-15-G2>
In-Reply-To: <1587988203-13047-1-git-send-email-f.suligoi@asem.it>
References: <1587988203-13047-1-git-send-email-f.suligoi@asem.it>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e32;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe32.google.com
X-Spam_score_int: -8
X-Spam_score: -0.9
X-Spam_bar: /
X-Spam_report: (-0.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, TVD_APPROVED=1,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 29 Aug 2022 03:35:07 -0000

On Mon, 27 Apr 2020 13:50:03 +0200
Flavio Suligoi <f.suligoi@asem.it> wrote:

> Sometimes, writing a custom grub.cfg configuration file, especially with
> embedded systems, it is indispensable to know the version of the running GRUB.
> This is essential for every automatic sw update procedure.
> 
> The easier way to know the GRUB version is by dedicated environment variables.
> In this way any scripts in grub.cfg file can use it directly.
> 
> The classic GRUB version "major.minor" is now extended adding two additional
> items, called "git" and "oem", creating the following composed version string:
> 
>                       major.minor[.git][-oem]
> 
>   - major : the major version (mandatory and automatically added)
>   - minor : the minor version (mandatory and automatically added)
>   - git   : the GIT SHA-1 hash of the current commit in the GRUB repository
>             (optional)
>   - oem   : a custom number/string (max 256 chars) for special uses
> 
> For example a full version string could be: 2.05.c543d67-1.0.0
> 
> The above version items are readable by some dedicated environment variables:
> 
>   - grub_ver            : the full version (always set)
>   - grub_ver_major      : the major version (always set)
>   - grub_ver_minor      : the minor version (always set)
>   - grub_ver_git_commit : the SHA-1 hash of the current GIT commit (optional)
>   - grub_ver_oem        : the custom OEM number/string (optional)
> 
> The four version items are managed using the new file "VERSION".
> In this file it is possible:
> 
> - change the value of each of the four version items
> - comment/uncomment the two new items "git" and "oem"
> 
> Note: the two new items ("git" and "oem") can be enabled/disabled independently.
> 
> Signed-off-by: Flavio Suligoi <f.suligoi@asem.it>
> Reviewed-by: Paul Menzel <pmenzel@molgen.mpg.de>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Is there a reason this hasn't been committed yet? It seems like a good
idea and has been reviewed. Perhaps forgotten? I think this would be
good to get in before the next release. There are some minor issues
that I think should be fixed/changed before inclusion (see below).

> ---
> 
> Changes in v3: patch fully revisited:
>                - remove "version" command
>                - add environment variables for version(s)
>                - add "VERSION" file for fersion number/string management
> Changes in v2: cosmetic changes
> Changes in v1: cosmetic changes
> 
>  VERSION                 | 61 +++++++++++++++++++++++++++++++++++++++++++++
>  config.h.in             |  9 +++++++
>  configure.ac            | 29 +++++++++++++++++++++-
>  docs/grub-dev.texi      | 49 ++++++++++++++++++++++++++++++++++++
>  docs/grub.texi          | 66 +++++++++++++++++++++++++++++++++++++++++++++++++
>  grub-core/normal/main.c | 30 ++++++++++++++++++++++
>  6 files changed, 243 insertions(+), 1 deletion(-)
>  create mode 100644 VERSION
> 
> diff --git a/VERSION b/VERSION
> new file mode 100644
> index 0000000..30a2a9f
> --- /dev/null
> +++ b/VERSION
> @@ -0,0 +1,61 @@
> +# VERSION - GRUB Version
> +#
> +# GRUB  --  GRand Unified Bootloader
> +#
> +# Copyright (C) 2020 Free Software Foundation, Inc.
> +#
> +# Copying and distribution of this file, with or without modification,
> +# are permitted in any medium without royalty provided the copyright
> +# notice and this notice are preserved.  This file is offered as-is,
> +# without warranty of any kind.
> +#
> +#
> +# This file contains the GRUB version, composed of four elements:
> +#
> +#   MAJOR.MINOR.GIT_COMMIT.OEM
> +#
> +# - MAJOR is the version major number (mandatory and automatically added)
> +# - MINOR is the version minor number (mandatory and automatically added)
> +# - GIT_COMMIT is the hash of the current git commit (optional)
> +# - OEM is the custom OEM version (optional)
> +#
> +#
> +# How to use the two optional version elements (GIT_COMMIT and OEM)
> +#
> +# The standard version is always automatically added with "./configure".
> +#
> +# The GIT_COMMIT version number can be added simply uncommenting
> +# the macro "GIT_COMMIT_ENABLE" in this file, i.e.:
> +#
> +#                              MAJOR 2
> +#                              MINOR 05
> +#                              GIT_COMMIT_ENABLE
> +#                              # OEM 1.0.0
> +#
> +# The OEM version number/string (256 chars max) can be added uncommenting
> +# the macro "OEM", followed by the OEM string/number custom version, i.e:
> +#
> +#                              MAJOR 2
> +#                              MINOR 05
> +#                              # GIT_COMMIT_ENABLE
> +#                              OEM 1.0.0
> +#
> +#
> +#
> +# NOTE: the GIT_COMMIT version and the OEM version are indipendent and can be

s/indipendent/independent/

> +#       also enabled simultaneously.
> +#
> +# IMPORTANT: don't insert spaces inside any version number/string.

s/don't/Don't/

> +# IMPORTANT: run again the commands:

s/run/Run/

> +#
> +#              ./bootstrap
> +#              ./configure
> +#              ./autogen.sh
> +#
> +#            after changing also only one of the version elements.
> +#
> +
> +MAJOR 2
> +MINOR 05

This of course will now change to 11 if this gets in before the release.

> +# GIT_COMMIT_ENABLE
> +# OEM 1.0.0
> diff --git a/config.h.in b/config.h.in
> index 9e8f991..15c1947 100644
> --- a/config.h.in
> +++ b/config.h.in
> @@ -52,6 +52,15 @@
>  #define PACKAGE_STRING "@PACKAGE_STRING@"
>  /* Define to the version of this package. */
>  #define PACKAGE_VERSION "@PACKAGE_VERSION@"
> +/* Define the major version of this package. */
> +#define PACKAGE_VERSION_MAJOR "@PACKAGE_VERSION_MAJOR@"
> +/* Define the minor version of this package. */
> +#define PACKAGE_VERSION_MINOR "@PACKAGE_VERSION_MINOR@"
> +/* Define the GIT version of this package. */
> +#define PACKAGE_VERSION_GIT_COMMIT "@PACKAGE_VERSION_GIT_COMMIT@"
> +/* Define the custom OEM version of this package. */
> +#define PACKAGE_VERSION_OEM "@PACKAGE_VERSION_OEM@"
> +
>  /* Define to the full name of this package. */
>  #define PACKAGE_NAME "@PACKAGE_NAME@"
>  /* Define to the address where bug reports for this package should be sent. */
> diff --git a/configure.ac b/configure.ac
> index 88c0adb..3bb85b5 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -31,7 +31,34 @@ dnl (such as BUILD_CC, BUILD_CFLAGS, etc.) for the build type and variables
>  dnl with the prefix "TARGET_" (such as TARGET_CC, TARGET_CFLAGS, etc.) are
>  dnl used for the target type. See INSTALL for full list of variables.
>  
> -AC_INIT([GRUB],[2.05],[bug-grub@gnu.org])
> +# Create default version string as: major.minor (see VERSION file)
> +m4_define([version_major],
> +  m4_esyscmd([grep -o '^[^#]*' VERSION | grep MAJOR | tr -s [:space:] | cut -d ' ' -f2 | tr -d '\n']))
> +m4_define([version_minor],
> +  m4_esyscmd([grep -o '^[^#]*' VERSION | grep MINOR | tr -s [:space:] | cut -d ' ' -f2 | tr -d '\n']))
> +m4_define([version_full], [version_major.version_minor])
> +
> +# Add GIT version, if required (see VERSION file)
> +m4_define([version_git_commit_enable],
> +  m4_esyscmd([grep -o '^[^#]*' VERSION | grep GIT_COMMIT_ENABLE | tr -d '\n']))
> +m4_define([version_git_commit_hash], m4_esyscmd([git log -n1 --format=format:"%h"]))
> +m4_ifnblank(version_git_commit_enable,
> +  [m4_append([version_full], [version_git_commit_hash], [.])], )
> +
> +# Add custom OEM version, if required (see VERSION file)
> +m4_define([version_oem],
> +  m4_esyscmd([grep -o '^[^#]*' VERSION | grep OEM | tr -s [:space:] | cut -d ' ' -f2 | tr -d '\n']))
> +m4_ifnblank(version_oem,
> +  [m4_append([version_full], [version_oem], [-])], )
> +
> +AC_INIT([GRUB],[version_full],[bug-grub@gnu.org])
> +
> +# Set shell variables for single versions (major, minor, GIT commit, OEM)
> +AC_SUBST([PACKAGE_VERSION_MAJOR], ["version_major"])
> +AC_SUBST([PACKAGE_VERSION_MINOR], ["version_minor"])
> +AS_IF([test "version_git_commit_enable" = "GIT_COMMIT_ENABLE"],
> +  [AC_SUBST([PACKAGE_VERSION_GIT_COMMIT], ["version_git_commit_hash"])], [])
> +AC_SUBST([PACKAGE_VERSION_OEM], ["version_oem"])
>  
>  AC_CONFIG_AUX_DIR([build-aux])
>  
> diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
> index 24d17b8..9b6e0d2 100644
> --- a/docs/grub-dev.texi
> +++ b/docs/grub-dev.texi
> @@ -355,6 +355,7 @@ anymore.
>  * Getting started::
>  * Typical Developer Experience::
>  * When you are approved for write access to project's files::
> +* Version::
>  @end menu
>  
>  @node Getting started
> @@ -482,6 +483,54 @@ If your intention is to just get started, please do not submit a inclusion
>  request. Instead, please subscribe to the mailing list, and communicate first
>  (e.g. sending a patch, asking a question, commenting on another message...).
>  
> +@node Version
> +@section Version
> +
> +The version of the GRUB source, in its complete form, is composed of four
> +parameters:
> +@itemize @bullet
> +@item
> +@samp{major}: the major version number (mandatory and automatically added)
> +@item
> +@samp{minor}: the minor version number (mandatory and automatically added)
> +@item
> +@samp{git}: the GIT current commit SHA-1 hash number (optional)
> +@item
> +@samp{oem}: the OEM custom number/string (optional)
> +@end itemize
> +
> +The above four parameters are assembled as:
> +
> +@samp{major.minor[.git][-oem]}
> +
> +This version is exposed in the main menu and also as the following single
> +environment variables (see the main GRUB user manual for details):
> +@itemize @bullet
> +@item
> +@samp{grub_ver}: the full complete GRUB version
> +@item
> +@samp{grub_ver_major}: the major version number (mandatory and automatically added)
> +@item
> +@samp{grub_ver_minor}: the minor version number (mandatory and automatically added)
> +@item
> +@samp{grub_ver_git_commit}: the GIT current commit SHA-1 hash number (optional)
> +@item
> +@samp{grub_ver_oem}: the OEM custom number/string (optional)
> +@end itemize
> +
> +To enable the two optional version items (@samp{git} and @samp{oem}), see the
> +file @file{VERSION} in the GRUB source code.
> +
> +In most cases, the default version configuration @samp{major.minor} is
> +sufficient.
> +The other two optional versions, expecially the @samp{oem}, can be useful
> +expecially in embedded systems, where GRUB can be heavily customized and an
> +automatic update tool is used (i.e. same OTA update systems. etc.). In these
> +cases, for example, the main version (@samp{major.minor} remains unchanged, but
> +the @samp{oem} version can evolve in the time (bugfixex, new features added,

s/bugfixex/bug fixes/

> +...). Reading the @samp{oem} version, the automatic update tool can decide if
> +the GRUB binary updating is necessary.
> +
>  @node Updating External Code
>  @chapter Updating external code
>  
> diff --git a/docs/grub.texi b/docs/grub.texi
> index d6408d2..e95cbba 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -3214,6 +3214,12 @@ These variables have special meaning to GRUB.
>  * gfxterm_font::
>  * grub_cpu::
>  * grub_platform::
> +* grub_ver::
> +* grub_ver_major::
> +* grub_ver_minor::
> +* grub_ver_git_commit::
> +* grub_ver_oem::
> +* grub_git

I think this line should be removed. First of all there's a sntactic
issue, and second I don't see a variable grub_git mentioned anywhere
else.

>  * icondir::
>  * lang::
>  * locale_dir::
> @@ -3493,6 +3499,66 @@ In normal mode (@pxref{normal}), GRUB sets the @samp{grub_platform} variable
>  to the platform for which GRUB was built (e.g. @samp{pc} or @samp{efi}).
>  
>  
> +@node grub_ver
> +@subsection grub_ver
> +
> +In normal mode (@pxref{normal}), GRUB sets the @samp{grub_ver} variable to the
> +current GRUB version (i.e. @value{VERSION}).
> +
> +In its complete form, the @samp{grub_ver} variable is composed of four
> +parameters:
> +@itemize @bullet
> +@item
> +@samp{major}: the major version number (mandatory and automatically added;
> +@pxref{grub_ver_major})
> +@item
> +@samp{minor}: the minor version number (mandatory and automatically added;
> +@pxref{grub_ver_minor})
> +@item
> +@samp{git}: the GIT current commit hash number (optional,
> +@pxref{grub_ver_git_commit})
> +@item
> +@samp{oem}: the OEM custom number/string (optional, @pxref{grub_ver_oem})
> +@end itemize
> +
> +The above four parameters are assembled as:
> +
> +@samp{major.minor[.git][-oem]}
> +
> +To enable the two optional version items (@samp{git} and @samp{oem}), see the
> +file @file{VERSION} in the GRUB source code.
> +
> +@node grub_ver_major
> +@subsection grub_ver_major
> +
> +In normal mode (@pxref{normal}), GRUB sets the @samp{grub_ver_major} variable to
> +the current GRUB major version (@pxref{grub_ver}).
> +
> +@node grub_ver_minor
> +@subsection grub_ver_minor
> +
> +In normal mode (@pxref{normal}), GRUB sets the @samp{grub_ver_minor} variable to
> +the current GRUB minor version (@pxref{grub_ver}).
> +
> +@node grub_ver_git_commit
> +@subsection grub_ver_git_commit
> +
> +In normal mode (@pxref{normal}), GRUB can sets the @samp{grub_ver_git_commit}
> +variable to the current GRUB commit (@pxref{grub_ver}). In other words, this version is
> +simply the GIT SHA-1 hash (in short form), of the current commit of the GRUB GIT
> +repository.
> +To enable @samp{grub_ver_git_commit}, see the file @file{VERSION} in the GRUB
> +source code.
> +
> +@node grub_ver_oem
> +@subsection grub_ver_oem
> +
> +In normal mode (@pxref{normal}), GRUB can sets the @samp{grub_ver_oem} variable
> +to a custom number/string (256 chars max) decided by the OEM who has customized
> +the GRUB source code (@pxref{grub_ver}).
> +To enable @samp{grub_ver_oem}, see the file @file{VERSION} in the GRUB
> +source code.
> +
>  @node icondir
>  @subsection icondir
>  
> diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c
> index c4ebe9e..df5f6db 100644
> --- a/grub-core/normal/main.c
> +++ b/grub-core/normal/main.c
> @@ -512,6 +512,7 @@ static const char *features[] = {
>  GRUB_MOD_INIT(normal)
>  {
>    unsigned i;
> +  char tmp_str[256];

This can be done away with, see below.

>  
>    grub_boot_time ("Preparing normal module");
>  
> @@ -563,11 +564,40 @@ GRUB_MOD_INIT(normal)
>        grub_env_set (features[i], "y");
>        grub_env_export (features[i]);
>      }
> +
> +  /* Set env vars for cpu and platform names */
>    grub_env_set ("grub_cpu", GRUB_TARGET_CPU);
>    grub_env_export ("grub_cpu");
>    grub_env_set ("grub_platform", GRUB_PLATFORM);
>    grub_env_export ("grub_platform");
>  
> +  /* Set env var for complete version */
> +  grub_env_set ("grub_ver", PACKAGE_VERSION);

Does this not need to be exported?

> +
> +  /* Set env vars for major and minor versions (see VERSION file) */
> +  grub_env_set ("grub_ver_major", PACKAGE_VERSION_MAJOR);
> +  grub_env_export ("grub_ver_major");
> +  grub_env_set ("grub_ver_minor", PACKAGE_VERSION_MINOR);
> +  grub_env_export ("grub_ver_minor");
> +
> +  /* Set env var for version about git commit hash (see VERSION file) */
> +  grub_memset (tmp_str, 0, sizeof(tmp_str));
> +  grub_strcpy (tmp_str, PACKAGE_VERSION_GIT_COMMIT);
> +  if (grub_strlen (tmp_str) != 0)
> +    {
> +      grub_env_set ("grub_ver_git_commit", PACKAGE_VERSION_GIT_COMMIT);
> +      grub_env_export ("grub_ver_git_commit");
> +    }

I would suggest the following to replace the lines up to the next new
line: 

   /* Set env var for version about git commit hash (see VERSION file)
   */ if (grub_strlen (PACKAGE_VERSION_GIT_COMMIT) != 0)
     {
       grub_env_set ("grub_ver_git_commit", PACKAGE_VERSION_GIT_COMMIT);
       grub_env_export ("grub_ver_git_commit");
     }

> +
> +  /* Set env var for OEM version */
> +  grub_memset (tmp_str, 0, sizeof(tmp_str));
> +  grub_strcpy (tmp_str, PACKAGE_VERSION_OEM);
> +  if (grub_strlen (tmp_str) != 0)
> +    {
> +      grub_env_set ("grub_ver_oem", PACKAGE_VERSION_OEM);
> +      grub_env_export ("grub_ver_oem");
> +    }
> +

Same as above.

Glen

>    grub_boot_time ("Normal module prepared");
>  }
>  

