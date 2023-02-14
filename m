Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pRyfv-0005Gb-B9
	for mharc-grub-devel@gnu.org; Tue, 14 Feb 2023 12:01:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pRyft-0005Dr-RA
 for grub-devel@gnu.org; Tue, 14 Feb 2023 12:01:01 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pRyfr-0007F1-Mc
 for grub-devel@gnu.org; Tue, 14 Feb 2023 12:01:01 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-5258f66721bso215419967b3.1
 for <grub-devel@gnu.org>; Tue, 14 Feb 2023 09:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=abfyoFiY8rtE7/Gt7Pkzv6ifuBcL8VZxwk+Vf2Hk44c=;
 b=JXVzFfFdQFPzmoL1AZcHlH8yu6uV92E8gRTqMm+tMHluA4ZPVyJdyTedGhmhCb3OEm
 c/oK0Ny+gkkrYPZOaB+MAAx+iDwC/N2tntCCC7EG+wGy2tNGg/6I4J1UHKIlnMVsu4+I
 85q7jzy8PIU99q7ZRWB7X7d3MnSIr7fK55KNvtrJ3yqlmZlX9tBbDolgbeAXrJ3H90Cz
 RuHyEkQF7+YLWb4qyZ8Rj0eGoSpbn5IFzxOlYvgqPmNkBSdN6986GXuKVjxWnBjlqVOd
 0KfPEthqjr+dV2mCB/3Dk9gEdkztPkKadq365ab8rsrTdNyugrmz3CQUqf2KiQw2rz7J
 578A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=abfyoFiY8rtE7/Gt7Pkzv6ifuBcL8VZxwk+Vf2Hk44c=;
 b=jzzaCXiaMgsVvN29jv50hnFo7FIBOjWA79BU9H22LrnBX2rTdhNggWhNIz+eLlT4l7
 JfCYSimroUaGsOkrU2icXsgaagqnaEGe34p3QP8oIgHBadZLTURMYZmmjjBfByL4W5jO
 ipanxfid0oF99bYlOHvy4J7cMhi+3j14NrT+JdZ6BY/99PVkWBcPERBuUumSMjfoRDpL
 lmSgi/wWD6g+kmXZROgxRBZ6FY65FHMvAO5CiQDVYgPBHrxPlocAUTW1WS3z6kFxhFxf
 O7OhNxey+wQEpDS3Q9jlx8/5VZZUHYPazxE36Zv6TQTawA2sTRpTN3QhAD737XecYAul
 Sgew==
X-Gm-Message-State: AO0yUKWZNDykTBuh9FxBjT5w755pSC5wX6RkkUUyZ/SAMsmmIQ+ZJK2t
 usWyBYWU6ftqyRqDrz+mRgANpc3K4g48522Z
X-Google-Smtp-Source: AK7set9sgiC11+1R8L5iI7XUc9UtTlD/nMwVhP3/2YP+tvMoeNTltzE9j6W0+BgsjKfM86l+mgJKLA==
X-Received: by 2002:a05:7500:3e81:b0:f7:eaa7:7a70 with SMTP id
 li1-20020a0575003e8100b000f7eaa77a70mr75649gab.35.1676394058170; 
 Tue, 14 Feb 2023 09:00:58 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 y63-20020a379642000000b0073b6a06911asm100447qkd.95.2023.02.14.09.00.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 Feb 2023 09:00:57 -0800 (PST)
Date: Tue, 14 Feb 2023 11:00:50 -0600
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: make check: grub-mkrescue fails missing unicode.pf2. Leftovers
 in /tmp
Message-ID: <20230214110050.7c9a0f93@crass-HP-ZBook-15-G2>
In-Reply-To: <2253139101359014739@scdbackup.webframe.org>
References: <20230213160053.441da7b2@crass-HP-ZBook-15-G2>
 <2253139101359014739@scdbackup.webframe.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=development@efficientek.com; helo=mail-yw1-x112c.google.com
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
X-List-Received-Date: Tue, 14 Feb 2023 17:01:02 -0000

On Tue, 14 Feb 2023 10:10:02 +0100
"Thomas Schmitt" <scdbackup@gmx.net> wrote:

> Hi,
> 
> Glenn Washburn wrote:
> > You have the package xfonts-unifont installed correct?
> 
> Urm, no. (I have no desktop running. Just fvwm.)
> Is the need for this package documented somewhere ?

IIRC, xfonts-unifont is pulled in by the unifont package on Debian, but
it is the one with the files you need. No, its not documented, but then
not every single debian package name needed is documented because the
documentation is partially distribution agnostic. If it were documented
it would be in ./INSTALL, which does talk about needing unifonts. If
you'd like to modify that file to help other Debian users, I'm
supportive.

> 
> Well, now it is installed. I do
> 
>   $ ./configure
>   ...
>   GRUB2 will be compiled with following components:
>   ...
>   With unifont from /usr/share/fonts/X11/misc/unifont.pcf.gz
>   ...
>   $ make
>   ...
>   $ make check
> 
> The complaints about the xorriso run do not appear any more.
> 
> 
> Now grub_func_test fails with other log messages:
> 
>   qemu-system-i386: -fw_cfg name=etc/sercon-port,string=0: warning:
> externally provided fw_cfg item names should be prefixed with "opt/"
> Functional test failure: shift_test: shift_test: PASS
>   ...
>   cmdline_cat_test:
>    tests/video_checksum.c:checksum:615: assert failed: 0 Checksum
> cmdline_cat_2560x1440xrgba8888:44 failed: 0x62031fea vs 0x8071678a
> ... about 300 lines of this kind ...
> tests/video_checksum.c:checksum:615: assert failed: 0 Checksum
> cmdline_cat_640x480xi16:1 failed: 0x46514dfc vs 0xc69be699
> cmdline_cat_test: FAIL ... gfxterm_menu:
>    tests/video_checksum.c:checksum:615: assert failed: 0 Checksum
> gfxterm_high_2560x1440xrgba8888:18 failed: 0xc4dbc501 vs 0xfc345163
> ... about 1400 lines ... tests/video_checksum.c:checksum:615: assert
> failed: 0 Checksum gfxterm_menu_640x480xi16:1 failed: 0x3bc388a0 vs
> 0xd9f04953 gfxterm_menu: FAIL ... more passed tests ...
>   TEST FAILURE
>   FAIL grub_func_test (exit status: 1)
> 
> Those messages are outside my range of knowledge.
> If i shall try to tackle them, i'd need exact instructions.

These are very old, well known, and expected failures. I would love for
someone to fix them, but there's little interest. Daniel Axten looked
into fixing them a couple years ago, but looks like a pain[1]. I think
we should either only checksum the part of the image that doesn't
contain the version number, or generate the checksums in
grub-core/tests/checksums.h at build time.

Glenn

[1] https://lists.gnu.org/archive/html/grub-devel/2020-08/msg00018.html

