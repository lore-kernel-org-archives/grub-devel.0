Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vhhid-0008Tf-2Z
	for mharc-grub-devel@gnu.org; Sat, 16 Nov 2013 10:23:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52572)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VhhiV-0008T9-RG
	for grub-devel@gnu.org; Sat, 16 Nov 2013 10:23:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VhhiP-0005UW-OF
	for grub-devel@gnu.org; Sat, 16 Nov 2013 10:23:23 -0500
Received: from mail-ee0-f53.google.com ([74.125.83.53]:64652)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VhhiP-0005UL-Ht
	for grub-devel@gnu.org; Sat, 16 Nov 2013 10:23:17 -0500
Received: by mail-ee0-f53.google.com with SMTP id b57so1614005eek.12
	for <grub-devel@gnu.org>; Sat, 16 Nov 2013 07:23:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=N1hpDWZbZ8+4L51Yj8JbGZSVbLhmm36t+0ftHEIcHgI=;
	b=ZZa/73assluxRV0Kc/BONVT1W1Ic/VcIVbp3nOaoif/fAtXZOPggh/xg0QVmfj3CX3
	OObi4YeC3rTa61QwlIeFjzL/UbrB/Cz4NAGVVyidAFEUSbsPhPWPj9tIPedBX6Lz7P/u
	OqbaM5dwBq2OIn62qut58b38sTk3H2yVjqYm1ddpamP1uZ/jK8rQi5nrW7gL7HUYVKRz
	A0z5in/7FMSes8DiO6AeX8LlVRdAlcpoY48U1Ft3kvsZPptSRpT27XKtmLVPzfvO8+hi
	nhgFl8qZ/9f7FTQdRANrplOdpJevg65sFqt0Z9lCYf35kt397gAHDgEdBr9yQw6vGsXU
	kblA==
X-Gm-Message-State: ALoCoQmxALIuWM3sAMVw7leAY9GcqSChwpKlQDbdn0i/Q6BtiH+mEtOIuh7oEFNzsGU1HiGwd01t
X-Received: by 10.14.1.130 with SMTP id 2mr8675327eed.24.1384615396625;
	Sat, 16 Nov 2013 07:23:16 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id 8sm17657944eem.15.2013.11.16.07.23.15
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Sat, 16 Nov 2013 07:23:15 -0800 (PST)
Date: Sat, 16 Nov 2013 16:23:28 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] arm: fix u-boot port syscall interface va_arg handling
	(was Re: [PATCH] [ARM] Enable boot module for arm)
Message-ID: <20131116152327.GJ30374@rocoto.smurfnet.nu>
References: <5286C02B.9050404@gmail.com>
	<20131116123941.GC30374@rocoto.smurfnet.nu>
	<528769EF.9070207@gmail.com>
	<20131116130010.GD30374@rocoto.smurfnet.nu>
	<5287707F.5090207@gmail.com>
	<20131116135340.GE30374@rocoto.smurfnet.nu>
	<52877B24.2040002@gmail.com>
	<20131116142835.GF30374@rocoto.smurfnet.nu>
	<20131116144531.GG30374@rocoto.smurfnet.nu>
	<52878D14.5050909@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <52878D14.5050909@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.83.53
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 16 Nov 2013 15:23:29 -0000

On Sat, Nov 16, 2013 at 04:19:48PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> >> @@ -138,6 +138,7 @@ FUNCTION(grub_uboot_syscall)
> >>         mov     lr, pc
> >>         ldr     pc, grub_uboot_syscall_ptr
> >>         str     r8, gd_backup
> >> +       str     r9, gd_backup + 4
> >>  
> >>         ldr     r8, transition_space
> >>         ldr     lr, transition_space + 4
> >>
> >> Can I push this fix too?
> > 
> > Umm, at second thought - the gd pointer(s) wouldn't be changing.
> > So the correct fix would rather be to 
> > -         str     r8, gd_backup
> > ?
> > 
> Was this tested?

Tested on Ian's qemu, with an "mmc" block device..

/
    Leif

