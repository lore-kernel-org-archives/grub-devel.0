Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pUA4B-0007Vo-VM
	for mharc-grub-devel@gnu.org; Mon, 20 Feb 2023 12:35:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pUA4A-0007V9-34
 for grub-devel@gnu.org; Mon, 20 Feb 2023 12:35:06 -0500
Received: from mail-qv1-xf34.google.com ([2607:f8b0:4864:20::f34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pUA46-0008W0-Rp
 for grub-devel@gnu.org; Mon, 20 Feb 2023 12:35:05 -0500
Received: by mail-qv1-xf34.google.com with SMTP id nf5so1793249qvb.5
 for <grub-devel@gnu.org>; Mon, 20 Feb 2023 09:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=vn7CBZsxBB/RpPIKtHOJhtxdZbPpNKD3AiD4EsOG+yc=;
 b=RLfMKVMqRtcDkOyd8E4BRYlXF4/WH2s4MH7S0yXmeylXKJhPgisFQMgTW0u9AARtoO
 7CIw5jWbBvHu/ogmarofhJQKRw+YsOjN3imSDZrb/hZEZilfbOeT6/qD6G0zbYwk4i7o
 wfDUbIBF4l2MFj4XbrDKWpnyIlOckJa22Zc1EF+Ax4U+C8MbzmEBZYLx5J6s5BQtFsnI
 aw+Bagxn0M8u2CDz0D/YQVbXFb6Wyt2BC/bhv3HsLvsqMD2ID2wtXuOke7b368LxJebl
 toxpJ99ymN+zsm/nbJPMYYUHnt/O4AGP7M/Fzg6mf7WOpeFL9MGAdufYt3MJztz9EYOM
 nTFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=vn7CBZsxBB/RpPIKtHOJhtxdZbPpNKD3AiD4EsOG+yc=;
 b=o888fCHz2SDM5/Xd3DvLZ9s9CvP898GY2g+qE8URiPP0V7o9wQIKsBj7Z9S/AcI2e8
 F85ZM5QZJDbdM8lxrYPUA62K00ThLM2wKVGJhKXC96N9alxlq1AhZzTGBt595Z2gEKE4
 gbu9kKnqE3upqGEj+LM3pGfJBA6KQWShiNQ1rrRI1qMyhv+bNXb8gFKBDBthzrzAVRUk
 9Y/WRrWOlBKK3BV0i7EzE+Ho2ao04AEJgVcOXYOylCTwyFRiR6KgI2/gC53q8o2H1AjS
 s/Kg80Cq7qPzl/Cez5mzBMxZg9UyJ0oFWrHxPfqyjVLpPa+nwlEI1K3YtV8NZE/j0TDO
 xdmg==
X-Gm-Message-State: AO0yUKW4t8LxjcTOM7ki5fciAycBFaEUJZu4jGMYn80J882YGaP4iCL0
 wWucCnRd2+rpgwHw6t/zC+OsxRDHsz4uIhbx
X-Google-Smtp-Source: AK7set/0BYUWW9xcs9sGihgEIClv/3c9cFbxNuj9JKF2WBgwaC2Jnk/OZ5iuuDv2puaFHPdeZxemAg==
X-Received: by 2002:a05:6214:3017:b0:570:bf43:480 with SMTP id
 ke23-20020a056214301700b00570bf430480mr5957467qvb.4.1676914501061; 
 Mon, 20 Feb 2023 09:35:01 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 203-20020a370cd4000000b0073bb00eb0besm6869584qkm.22.2023.02.20.09.34.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 20 Feb 2023 09:35:00 -0800 (PST)
Date: Mon, 20 Feb 2023 11:34:53 -0600
From: Glenn Washburn <development@efficientek.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Running bootstrap script fails on Debian unstable
Message-ID: <20230220113453.622a1347@crass-HP-ZBook-15-G2>
In-Reply-To: <681a6034eae9d1c4ff74b70c4100bbc626ad3def.camel@physik.fu-berlin.de>
References: <f66182718e428603039400756f5a98bd80f4b2c4.camel@physik.fu-berlin.de>
 <7a3073b5-387b-0ea7-704f-4fa1d9b65a79@ionic.de>
 <681a6034eae9d1c4ff74b70c4100bbc626ad3def.camel@physik.fu-berlin.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f34;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf34.google.com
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
X-List-Received-Date: Mon, 20 Feb 2023 17:35:06 -0000

Hi Adrian,

On Mon, 20 Feb 2023 15:26:35 +0100
John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> wrote:

> Hi Mihai!
> 
> On Mon, 2023-02-20 at 15:01 +0100, Mihai Moldovan wrote:
> > * On 2/20/23 10:28, John Paul Adrian Glaubitz wrote:
> > > I wanted to start the current GRUB master branch on various
> > > architectures and it turns out that the bootstrap script
> > > currently fails on Debian unstable due to the autoconf syntax
> > > changes:
> > > 
> > > running: AUTOPOINT=true LIBTOOLIZE=true autoreconf --verbose
> > > --install --force -I m4  --no-recursive [...]
> > > autoreconf: running: /usr/bin/autoconf --include=m4 --force
> > > configure.ac:429: error: possibly undefined macro:
> > > AC_CHECK_HEADERS If this token and others are legitimate, please
> > > use m4_pattern_allow. See the Autoconf documentation.
> > > configure.ac:520: error: possibly undefined macro: AC_LINK_IFELSE
> > > configure.ac:1631: error: possibly undefined macro: AC_LANG_CALL
> > > autoreconf: error: /usr/bin/autoconf failed with exit status: 1
> > > ./bootstrap: autoreconf failed
> > > 
> > > Does anyone know how to address this issue?
> > 
> > Nothing that would immediately stick out. How is this invoked? Are
> > you using sbuild to build the package in an automatic fashion,
> > maybe even via buildd?
> 
> No. I am using a clean Debian unstable environment created with
> schroot with the necessary build dependencies installed to perform a
> manual build.
> 
> > Can you reproduce it locally (but still in a clean chroot, like via
> > passing --anything-failed-commands='%SBUILD_SHELL' to the sbuild
> > call and having an interactive shell) to easily debug this?
> 
> I'm performing a manual, local build.
> 
> > AC_CHECK_HEADERS should be defined in
> > /usr/share/autoconf/autoconf/headers.m4 (and additionally in the
> > frozen m4 file at /usr/share/autoconf/autoconf/autoconf.m4f , but
> > I've never really grasped the concept of frozen m4 files) and
> > AC_LINK_IFELSE in /usr/share/autoconf/autoconf/lang.m4 .
> > 
> > These are standard macros, so if autoconf cannot find them,
> > something really weird must be going on. You'll probably have to
> > strace autoreconf to figure out what it's reading. Unfortunately,
> > debugging autotools is a nightmare.
> 
> Well, autoconf was changed in incompatible ways with version 2.70 and
> I assume that this is the problem. See for example [1].

Does the 2.06 release build with the new autoconf? It looks like sid is
using 2.06, I don't see any special patches for configure.ac, and I
presume that the sid grub binary is built with the new autoconf. If
this all is true, then I'd guess some of the recent configure.ac
changes may have something to do with it.

Glenn

> 
> Adrian
> 
> > [1] https://lwn.net/Articles/839395/
> 

