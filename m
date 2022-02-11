Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nIZpL-0007C5-PJ
	for mharc-grub-devel@gnu.org; Fri, 11 Feb 2022 12:35:23 -0500
Received: from eggs.gnu.org ([209.51.188.92]:40016)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maskray@google.com>)
 id 1nIZpK-0007Bs-2W
 for grub-devel@gnu.org; Fri, 11 Feb 2022 12:35:22 -0500
Received: from [2607:f8b0:4864:20::b29] (port=44769
 helo=mail-yb1-xb29.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <maskray@google.com>)
 id 1nIZpF-0002s5-N6
 for grub-devel@gnu.org; Fri, 11 Feb 2022 12:35:21 -0500
Received: by mail-yb1-xb29.google.com with SMTP id x136so25243850ybe.11
 for <grub-devel@gnu.org>; Fri, 11 Feb 2022 09:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=c3UTsGfz0hgiiRcWHA8GywH01K5644J4mcZWLbu2aQg=;
 b=m88jWWVy4/gJtpzykA9z4WvlCKsfAPeO+9lKb0+qkLgk/tdBzDzfVp+nCG3P2fKsDh
 5u5N2+G4rSCJIvi7lGQaPBScw/UHrxq3HRKC8tjNO68gI5geWS2oquZNX3AeRwqV4wQq
 6c1whmI/DBsCHuL9xpC3pfX7iOD7xxq8IBFEQChmOznYT3aJySTMbDiOxUYWuCnr02CC
 yZNcgUo6YeT7iIHNlW/Tw4/XqNvwwHImAtOqPHDSv9SBb/H0ZpcscKQ2RuzonzQSFDQz
 E/iHRL3YZ1ozAmaJjZERXUUkIflKxuj/P+IxIvKe51rD5nr/VxXMfJGPLkvx03LalUbd
 P+/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=c3UTsGfz0hgiiRcWHA8GywH01K5644J4mcZWLbu2aQg=;
 b=qO32N3XFJY5mf/YxhJftpBqRiHOGN3W9cOc5ex2kveqCdcqR+JC+MxhAkSFrEMzXW4
 Oeiqu4Mqr9Y2P+xDE7s05Q4DMxSEnHtUXtMqQ0lHF5S4l0+Y/PpXCnPj4ossn3EhROoz
 ZRmI38j4ZJ/nX+roiNTrS7NUqcotsENaHB/hUhsvSA36jxcPbruFigY19zohxnf+GESm
 vgGDefN2jQIrubmKcWpF6QeleVx1o+6INwfPhvUiVHc+GKdE8rYqlNELDOHul5swHx2h
 7HJ5n1Mp3yJGYYa7mJF/gIarebbr7T4SwLvFJC78xYEpJo8Adpesd3F07Ei14f93FE+y
 RYLQ==
X-Gm-Message-State: AOAM531neY6afuNCquwMACp5rAQOEeULdbqZbrvrSAuBq+NRx9HnVzap
 hzR6ksQ/W1ksS4fCAw7chc1+VEjc0zU2vsTrM4LeTdIqCPk=
X-Google-Smtp-Source: ABdhPJwdPUCqUIDz7ugNL4Uaw76Bz3/KFdmi3ZKxO4+yHQWXUUULe8PuIWdQiqwUuMhAKMYmiNB3sqnpaaWJJ7/8c1k=
X-Received: by 2002:a25:c401:: with SMTP id u1mr2218679ybf.190.1644600914946; 
 Fri, 11 Feb 2022 09:35:14 -0800 (PST)
MIME-Version: 1.0
References: <20220208232527.2660589-1-maskray@google.com>
 <20220211140331.nweoapcfn3jidrb3@tomti.i.net-space.pl>
In-Reply-To: <20220211140331.nweoapcfn3jidrb3@tomti.i.net-space.pl>
From: =?UTF-8?B?RsSBbmctcnXDrCBTw7JuZw==?= <maskray@google.com>
Date: Fri, 11 Feb 2022 09:35:04 -0800
Message-ID: <CAFP8O3+HEj-Q2ZsrCO=eaP9O3aOzFgCBymX_RK6xgwC1d6J_cg@mail.gmail.com>
Subject: Re: [PATCH] configure: Replace -Wl,-r,-d with -Wl,-r
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::b29
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::b29;
 envelope-from=maskray@google.com; helo=mail-yb1-xb29.google.com
X-Spam_score_int: -167
X-Spam_score: -16.8
X-Spam_bar: ----------------
X-Spam_report: (-16.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 ENV_AND_HDR_SPF_MATCH=-0.5, PDS_HP_HELO_NORDNS=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 11 Feb 2022 17:35:22 -0000

On Fri, Feb 11, 2022 at 6:04 AM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Tue, Feb 08, 2022 at 03:25:27PM -0800, Fangrui Song via Grub-devel wrote:
> > In GNU ld and ld.lld, -d is used with -r to allocate space to COMMON symbols.
> > This behavior is presumably to work around legacy projects which inspect
> > relocatable output by themselves and do not handle COMMON symbols. grub does
> > not do this.
> >
> > See https://github.com/llvm/llvm-project/issues/53660
> > -d is quite useless and ld.lld may remove -d or make it a no-op for the
> > 15.0.0 release.
> > ---
> >  acinclude.m4                |  2 +-
> >  conf/Makefile.common        |  2 +-
> >  grub-core/Makefile.core.def | 20 ++++++++++----------
> >  grub-core/genmod.sh.in      |  4 ++--
> >  4 files changed, 14 insertions(+), 14 deletions(-)
> >
> > diff --git a/acinclude.m4 b/acinclude.m4
> > index 6e14bb553..fa7840f09 100644
> > --- a/acinclude.m4
> > +++ b/acinclude.m4
> > @@ -430,7 +430,7 @@ link_nopie_needed=no]
> >  AC_MSG_CHECKING([whether linker needs disabling of PIE to work])
> >  AC_LANG_CONFTEST([AC_LANG_SOURCE([[]])])
> >
> > -[if eval "$ac_compile -Wl,-r,-d -nostdlib -Werror -o conftest.o" 2> /dev/null; then]
> > +[if eval "$ac_compile -Wl,-r -nostdlib -Werror -o conftest.o" 2> /dev/null; then]
>
> It looks that these changes do not break any builds. So, I am OK with
> them. Though should not we add -fno-common to the CFLAGS too, e.g.:
>
> diff --git a/configure.ac b/configure.ac
> index 5c01af0fa..d1eaafee1 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -85,9 +85,9 @@ fi
>
>  # Enable support for "restrict" keyword and other
>  # features from gnu99 C language standard.
> -BUILD_CFLAGS="-std=gnu99 $BUILD_CFLAGS"
> -HOST_CFLAGS="-std=gnu99 $HOST_CFLAGS"
> -TARGET_CFLAGS="-std=gnu99 $TARGET_CFLAGS"
> +BUILD_CFLAGS="-std=gnu99 -fno-common $BUILD_CFLAGS"
> +HOST_CFLAGS="-std=gnu99 -fno-common $HOST_CFLAGS"
> +TARGET_CFLAGS="-std=gnu99 -fno-common $TARGET_CFLAGS"
>
>  # Default HOST_CPPFLAGS
>  HOST_CPPFLAGS="$HOST_CPPFLAGS -Wall -W"
>
> Daniel

Adding -fno-common to ensure no COMMON symbol will also be a good idea.
Are you making the change? :)

