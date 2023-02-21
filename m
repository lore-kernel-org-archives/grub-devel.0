Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pUJLv-0002Wr-NU
	for mharc-grub-devel@gnu.org; Mon, 20 Feb 2023 22:30:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pUJLu-0002St-3o
 for grub-devel@gnu.org; Mon, 20 Feb 2023 22:30:02 -0500
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pUJLr-0003uJ-L9
 for grub-devel@gnu.org; Mon, 20 Feb 2023 22:30:01 -0500
Received: by mail-qt1-x82a.google.com with SMTP id l12so3356386qtr.0
 for <grub-devel@gnu.org>; Mon, 20 Feb 2023 19:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=h0fy+OTCJT+ReFJZqONUMrJof/MQsIKC7S2JgGo/3/w=;
 b=UzAzP1geeQDcUKxdf7yrYVYeqGMpMAHoXG03DM9ImsyY/Yh5+XCUFcT0R4Hx8gQhFF
 ZWtzHYYaHiquYVj1JKfwcPZyRvLza15ob7y+jEzZ3wcFqbqBNEsCd2mNh0GmPgMAZ1cK
 mArqvkVgaBhMaXt7ac9Iq5loNzZunaRvUVgj2jWo+kaAcO4N6SOSR9HfKLQWaMu6EiPU
 Vnf1EuFRVOGB9OLAkvPuqqAMGnBKA+5ZIIH5adS2cVSP/acFfRkmhJ7N4kCuemGVtR10
 kWML/Yfr1ElI1XKY+N0nLuiOH+iMVsCgr2CyC4T8LOQi5GeclzCA38TYIxnTOXtEhkE5
 H0lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=h0fy+OTCJT+ReFJZqONUMrJof/MQsIKC7S2JgGo/3/w=;
 b=zOb3v71B4Xi4ojkGfyR6PKT+oVoj29uNbzy54P2AICBh+EktfXLmEoVjRyIL4DzoIr
 DGdnEV8Z/X0hs6wAoex7sQQ0Sl5gOvfXCGgcO2jTj0ZGrnMXsupOa2lvjxpAIhLz33wv
 +jarPLT+BZyEV3pK8hyE72U5ymkeq2rq/vIMZ2KztsIUT5Y7jxHsEHsQM/Q8eJyix+a7
 LcZz5YeqbluKgnv0E50lKvq1AJXSVr96ppkBBpXDtxIEnA9b6bDqLWPumhu3YbOxiWz6
 WRxJYuJ6mx3GPEbl6FAq8K8tveL4K0P3rxl1ZxJzZVMjGX1ltlcPC4iJe5J4VGE5VaGR
 x1bA==
X-Gm-Message-State: AO0yUKVuQyfettm77uZneQ/2nN3EoLZr5+xsQ2DL+oh8Ykwlg/QQxJiv
 k5RbsOkRLez1MyYLGa294zHcYHVvXUVNpJA6
X-Google-Smtp-Source: AK7set/51u9HMsNlVj2rBaFfQTnqKY8+wt5wa9j3DfuFVcm8EWmb0kInOeBpDMI+A92jsqTy4+juEg==
X-Received: by 2002:ac8:5783:0:b0:3bd:de7:6163 with SMTP id
 v3-20020ac85783000000b003bd0de76163mr5156909qta.16.1676950198244; 
 Mon, 20 Feb 2023 19:29:58 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 fa3-20020a05622a4cc300b003b643951117sm1960437qtb.38.2023.02.20.19.29.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 20 Feb 2023 19:29:57 -0800 (PST)
Date: Mon, 20 Feb 2023 21:29:48 -0600
From: Glenn Washburn <development@efficientek.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Running bootstrap script fails on Debian unstable
Message-ID: <20230220212948.62907269@crass-HP-ZBook-15-G2>
In-Reply-To: <fac2829e44f223253138fe515aa7f04a6fa696b2.camel@physik.fu-berlin.de>
References: <f66182718e428603039400756f5a98bd80f4b2c4.camel@physik.fu-berlin.de>
 <7a3073b5-387b-0ea7-704f-4fa1d9b65a79@ionic.de>
 <681a6034eae9d1c4ff74b70c4100bbc626ad3def.camel@physik.fu-berlin.de>
 <20230220113453.622a1347@crass-HP-ZBook-15-G2>
 <fac2829e44f223253138fe515aa7f04a6fa696b2.camel@physik.fu-berlin.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82a;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 21 Feb 2023 03:30:02 -0000

On Mon, 20 Feb 2023 18:50:05 +0100
John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> wrote:

> Hi Glenn!
> 
> On Mon, 2023-02-20 at 11:34 -0600, Glenn Washburn wrote:
> > Does the 2.06 release build with the new autoconf? It looks like
> > sid is using 2.06, I don't see any special patches for
> > configure.ac, and I presume that the sid grub binary is built with
> > the new autoconf. If this all is true, then I'd guess some of the
> > recent configure.ac changes may have something to do with it.
> 
> Very good point. I checked out grub-2.06 to verify that theory, but
> it actually shows the same problem:
> 
> autoreconf: export WARNINGS=
> autoreconf: Entering directory '.'
> autoreconf: running: true --force
> autoreconf: running: aclocal -I m4 --force -I m4
> autoreconf: configure.ac: tracing
> autoreconf: configure.ac: not using Libtool
> autoreconf: configure.ac: not using Intltool
> autoreconf: configure.ac: not using Gtkdoc
> autoreconf: running: /usr/bin/autoconf --include=m4 --force
> configure.ac:54: warning: The macro `AC_CONFIG_HEADER' is obsolete.
> configure.ac:54: You should run autoupdate.
> ./lib/autoconf/status.m4:719: AC_CONFIG_HEADER is expanded from...
> configure.ac:54: the top level
> configure.ac:336: warning: AC_PROG_LEX without either yywrap or
> noyywrap is obsolete ./lib/autoconf/programs.m4:716: _AC_PROG_LEX is
> expanded from... ./lib/autoconf/programs.m4:709: AC_PROG_LEX is
> expanded from... configure.ac:336: the top level
> configure.ac:361: warning: The macro `AC_GNU_SOURCE' is obsolete.
> configure.ac:361: You should run autoupdate.
> ./lib/autoconf/specific.m4:312: AC_GNU_SOURCE is expanded from...
> m4/gnulib-comp.m4:34: gl_EARLY is expanded from...
> configure.ac:361: the top level
> configure.ac:361: warning: AC_COMPILE_IFELSE was called before
> AC_USE_SYSTEM_EXTENSIONS ./lib/autoconf/specific.m4:312:
> AC_GNU_SOURCE is expanded from... m4/gnulib-comp.m4:34: gl_EARLY is
> expanded from... configure.ac:361: the top level
> configure.ac:361: warning: The macro `AC_HELP_STRING' is obsolete.
> configure.ac:361: You should run autoupdate.
> ./lib/autoconf/general.m4:204: AC_HELP_STRING is expanded from...
> m4/threadlib.m4:38: gl_THREADLIB_EARLY_BODY is expanded from...
> m4/threadlib.m4:31: gl_THREADLIB_EARLY is expanded from...
> m4/gnulib-comp.m4:34: gl_EARLY is expanded from...
> configure.ac:361: the top level
> configure.ac:372: warning: The macro `AC_GNU_SOURCE' is obsolete.
> configure.ac:372: You should run autoupdate.
> ./lib/autoconf/specific.m4:312: AC_GNU_SOURCE is expanded from...
> configure.ac:372: the top level

It looks like the debian build log[1] for sid has the same messages, up
to here. The package goes on to build successfully.

> configure.ac:423: error: possibly undefined macro: AC_CHECK_HEADERS
>       If this token and others are legitimate, please use
> m4_pattern_allow. See the Autoconf documentation.
> configure.ac:514: error: possibly undefined macro: AC_LINK_IFELSE
> configure.ac:1608: error: possibly undefined macro: AC_LANG_CALL
> autoreconf: error: /usr/bin/autoconf failed with exit status: 1
> ./bootstrap: autoreconf failed

Do you have installed all the packages that are installed in that build
log? Are you applying all the patches or just building from 2.06 git?

Glenn

[1]
https://buildd.debian.org/status/fetch.php?pkg=grub2&arch=amd64&ver=2.06-8&stamp=1675915603&raw=0

