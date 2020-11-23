Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kh8CA-00028v-2h
	for mharc-grub-devel@gnu.org; Mon, 23 Nov 2020 04:31:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54434)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kh8C7-00028k-T2
 for grub-devel@gnu.org; Mon, 23 Nov 2020 04:31:37 -0500
Received: from mail-wr1-x441.google.com ([2a00:1450:4864:20::441]:39091)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kh8C6-0003u8-6c
 for grub-devel@gnu.org; Mon, 23 Nov 2020 04:31:35 -0500
Received: by mail-wr1-x441.google.com with SMTP id e7so345438wrv.6
 for <grub-devel@gnu.org>; Mon, 23 Nov 2020 01:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=akZiayiDyQKrXXJdR1Eu1UX3sicQMlEl1cMtnw7GrPk=;
 b=UqsUZ0e4KQ8y4ksJGmT+oLZ7yoEn6XjMhoTqSIW+DsmBGO4GPwE244zJy0ouizUD21
 5SBZWHYtFJed/NRhKTyzpBJITTLe3mLAMnJbxslioIW5H07UgjGa3p3PsEyNwU5o/HC9
 D2nJfg9KM87lFt8EKRKRmpHawyXlxV1kAiAo9Y6zUpbkblEwjUXBEl442WDFVos1roGy
 iVXYG+yEHGCaiQ50G2TjRlby2bnzGbBUToGkAFtPsagFITU66QTdq42+C7qybA1a1+FV
 Rt1MEye09U+TjDeKRRRn4lJgK519iZUEXTsuuj1nwSSqPd6T6DZGpYKsTZI2mSZRKGBa
 dZnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=akZiayiDyQKrXXJdR1Eu1UX3sicQMlEl1cMtnw7GrPk=;
 b=EwOPz50J1j84XGmIzbhYI2tGPV3ZWu5WQ4/JquMQ9l77cu80tRM+Gl3YKyVVlLOu2v
 SBVNzkJmXaLFN9j9A4TtNy6sVHq2c8bJ87/W+ClW75kYdiMHmMvaKFb4gsIyYoKdurQ9
 8mhNbojCb0k26F9zWIVMo4EwoCk1rHdlAHxAgfCjbs6D6SnZX72t1Udppw4S2A93ge9l
 Z4PtEHIs1OHoR8EDx6g/LyLkvuql4FtbQm56Y67FXFe7UzntC47dkDuzsOe5dHOdvkrO
 xrT/A9BUj/R9rtmqLhsb0lBYxDa01RltlMsXs7bL78FuESUDGDYtunVraOo7oTB2OeV4
 yDVA==
X-Gm-Message-State: AOAM532w2IwzYR83g0MXRg8Q9vdJ3MWBCcpvYobcmWKHwuferLGSI4TP
 wo76/FIyVNilfFfPwhgTR4ISW5ym2MiLxQ==
X-Google-Smtp-Source: ABdhPJx4l8x4whF0MXvLW9vnunKS4cGTOfNDol6cnOGMKmw/a+oMZg2xHMWfHfQ6l/CBSF6pBIV8qA==
X-Received: by 2002:adf:c3c8:: with SMTP id d8mr29661967wrg.366.1606123892165; 
 Mon, 23 Nov 2020 01:31:32 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id q5sm19530320wrf.41.2020.11.23.01.31.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 23 Nov 2020 01:31:31 -0800 (PST)
Date: Mon, 23 Nov 2020 03:31:23 -0600
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v2 0/2] error: Do compile-time format string checking on
 grub_error.
Message-ID: <20201123033123.06a69b1e@crass-HP-ZBook-15-G2>
In-Reply-To: <cover.1604812408.git.development@efficientek.com>
References: <20201005061739.640766-1-development@efficientek.com>
 <cover.1604812408.git.development@efficientek.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::441;
 envelope-from=development@efficientek.com; helo=mail-wr1-x441.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 23 Nov 2020 09:31:37 -0000

On Sat,  7 Nov 2020 23:26:17 -0600
Glenn Washburn <development@efficientek.com> wrote:

> I've separated this into two patches from the previous one, but
> nothing else has changed (except the commit message). I think at
> least the first patch should be applied. Since I don't have a setup
> to test every architecture+platform build of grub, I can't gaurantee
> that the second patch won't cause a build error on some other
> architecture+platform combo. However, if it does, I'll bet it'll get
> fixed quickly.  However, for that reason, I suggest the second patch
> be applied after the 2.06 release (might be moot at this point). This
> series has successfully built for me for i386-pc and x86_64-efi.
> 

Daniel, have you had a chance to take a look at these?  If so, is there
anything I can do to help get these merged?

Glenn

> Glenn Washburn (2):
>   error: Fix issues mostly related to incorrect length modifiers in
>     calls to grub_error().
>   error: Do compile-time format string checking on grub_error.
> 
>  grub-core/commands/pgp.c           |  2 +-
>  grub-core/disk/ata.c               |  4 ++--
>  grub-core/disk/cryptodisk.c        | 14 ++++++++------
>  grub-core/disk/dmraid_nvidia.c     |  2 +-
>  grub-core/disk/luks2.c             |  6 +++---
>  grub-core/efiemu/i386/loadcore64.c |  3 ++-
>  grub-core/fs/hfsplus.c             |  3 ++-
>  grub-core/fs/zfs/zfs.c             |  2 +-
>  grub-core/kern/efi/efi.c           |  2 +-
>  grub-core/kern/efi/mm.c            |  2 +-
>  grub-core/kern/x86_64/dl.c         |  2 +-
>  grub-core/loader/efi/chainloader.c |  4 ++--
>  grub-core/loader/i386/bsd.c        |  3 ++-
>  grub-core/loader/i386/pc/linux.c   |  4 ++--
>  grub-core/net/tftp.c               |  2 +-
>  grub-core/parttool/msdospart.c     |  4 ++--
>  grub-core/script/lexer.c           |  2 +-
>  grub-core/video/bochs.c            |  4 ++--
>  include/grub/err.h                 |  3 ++-
>  19 files changed, 37 insertions(+), 31 deletions(-)
> 

