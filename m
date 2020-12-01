Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kjyhW-00031Z-Cf
	for mharc-grub-devel@gnu.org; Tue, 01 Dec 2020 00:59:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:41714)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kjyhS-000305-P1
 for grub-devel@gnu.org; Tue, 01 Dec 2020 00:59:43 -0500
Received: from mail-lj1-x241.google.com ([2a00:1450:4864:20::241]:35946)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kjyhO-0000kD-RO
 for grub-devel@gnu.org; Tue, 01 Dec 2020 00:59:42 -0500
Received: by mail-lj1-x241.google.com with SMTP id i17so922264ljd.3
 for <grub-devel@gnu.org>; Mon, 30 Nov 2020 21:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=Zhh5qrzhHslecboTWBEK320hwwNVq4lMzR4o8LEcE2A=;
 b=w9Z9X9Y5JCWh8PgFG7lrWBGlb/Aj57jxSwF4BM1BpXXK92VCbUzC7UvwPj8Z/qjNi7
 tfDpEaxIBQZpfBc1Iw/N52gpcRYSS1vMqVOjja34UL0z8rE3/R/xtr66zB4+JHmHsIfq
 iJTd9OI2odY0kyqwqfxTpriIvBR1ZAYShkBJjddMTxcYyIgFx5hlYeMFZOzf+Tf+7M7W
 gk/zbr8VWqFK+0Hh60mLmqOswqza95R5znRPts1XwwIj9uuOpAMVNN2Ydvf8mqV31YYa
 W0uxMtFg4Xej84/G3P6aKKLVVB+Mx0PhfIr6tnQjDWHtGIz+4FI9hil3nc7pox123d57
 M+Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=Zhh5qrzhHslecboTWBEK320hwwNVq4lMzR4o8LEcE2A=;
 b=OhC61V60hdb2YpBYCF/eZ++2Odgm/F2NYZwGGrZwSytLzzuMVYpigZHQ1wbaEka9nT
 5zpl5tXh2MBJdw7H5ohQs70dcVto0vFOOM/Cqj4b8RVsuP7nKH1+xRSU52RqR9PSGBFH
 XgFkMaCYbBV0mgnTJ+T0ke/2Y0L3Qh+bev/EPsAgV15EWk10sUwTmp6l2V6EOza7Hy0V
 /I9pnUpihvRWzhekxsGCxokAX4beRGtWqsZ8lUyuKz2MQZkOUarksyasAOUxBOvjzKAo
 GlUlaHkSD7qIRBdmykhKp4oXEihmMEgnT0xlslTFLf7DKVEE8s13KGNqqqjBnl7uNs1F
 5afg==
X-Gm-Message-State: AOAM531KOxY3WikE6eG+8liJ1JwRDFCm8R4KW65Ma8FphdR9D2h4V2ZJ
 MyrqwTf/Ud7L7ZSS6Alcrk46gcf5wV3/lA==
X-Google-Smtp-Source: ABdhPJxOuWz6qTrQjNmpiGpLzvnqlfnXz1GsttnL+gnNLr9bq9kOdbQ5LI/fMHdNARt6Chd/SBXm+w==
X-Received: by 2002:a2e:6e14:: with SMTP id j20mr523766ljc.372.1606802375731; 
 Mon, 30 Nov 2020 21:59:35 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id m8sm85081lfg.134.2020.11.30.21.59.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2020 21:59:35 -0800 (PST)
Date: Mon, 30 Nov 2020 23:59:24 -0600
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: development@efficientek.com, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v2 0/2] error: Do compile-time format string checking on
 grub_error.
Message-ID: <20201130235924.2ac12454@crass-HP-ZBook-15-G2>
In-Reply-To: <20201123033123.06a69b1e@crass-HP-ZBook-15-G2>
References: <20201005061739.640766-1-development@efficientek.com>
 <cover.1604812408.git.development@efficientek.com>
 <20201123033123.06a69b1e@crass-HP-ZBook-15-G2>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::241;
 envelope-from=development@efficientek.com; helo=mail-lj1-x241.google.com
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
X-List-Received-Date: Tue, 01 Dec 2020 05:59:44 -0000

On Mon, 23 Nov 2020 03:31:23 -0600
Glenn Washburn <development@efficientek.com> wrote:

> On Sat,  7 Nov 2020 23:26:17 -0600
> Glenn Washburn <development@efficientek.com> wrote:
> 
> > I've separated this into two patches from the previous one, but
> > nothing else has changed (except the commit message). I think at
> > least the first patch should be applied. Since I don't have a setup
> > to test every architecture+platform build of grub, I can't gaurantee
> > that the second patch won't cause a build error on some other
> > architecture+platform combo. However, if it does, I'll bet it'll get
> > fixed quickly.  However, for that reason, I suggest the second patch
> > be applied after the 2.06 release (might be moot at this point).
> > This series has successfully built for me for i386-pc and
> > x86_64-efi.
> > 
> 
> Daniel, have you had a chance to take a look at these?  If so, is
> there anything I can do to help get these merged?

Disregard this patch series. There are some issues with it. I've
re-done the series as many patches that can stand on their own, so they
can get merged in piece meal.  I'll start a new thread for them.

Glenn

> 
> > Glenn Washburn (2):
> >   error: Fix issues mostly related to incorrect length modifiers in
> >     calls to grub_error().
> >   error: Do compile-time format string checking on grub_error.
> > 
> >  grub-core/commands/pgp.c           |  2 +-
> >  grub-core/disk/ata.c               |  4 ++--
> >  grub-core/disk/cryptodisk.c        | 14 ++++++++------
> >  grub-core/disk/dmraid_nvidia.c     |  2 +-
> >  grub-core/disk/luks2.c             |  6 +++---
> >  grub-core/efiemu/i386/loadcore64.c |  3 ++-
> >  grub-core/fs/hfsplus.c             |  3 ++-
> >  grub-core/fs/zfs/zfs.c             |  2 +-
> >  grub-core/kern/efi/efi.c           |  2 +-
> >  grub-core/kern/efi/mm.c            |  2 +-
> >  grub-core/kern/x86_64/dl.c         |  2 +-
> >  grub-core/loader/efi/chainloader.c |  4 ++--
> >  grub-core/loader/i386/bsd.c        |  3 ++-
> >  grub-core/loader/i386/pc/linux.c   |  4 ++--
> >  grub-core/net/tftp.c               |  2 +-
> >  grub-core/parttool/msdospart.c     |  4 ++--
> >  grub-core/script/lexer.c           |  2 +-
> >  grub-core/video/bochs.c            |  4 ++--
> >  include/grub/err.h                 |  3 ++-
> >  19 files changed, 37 insertions(+), 31 deletions(-)
> > 

