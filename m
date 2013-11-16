Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VhgrV-0003DK-3p
	for mharc-grub-devel@gnu.org; Sat, 16 Nov 2013 09:28:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44917)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VhgrN-0003D9-LU
	for grub-devel@gnu.org; Sat, 16 Nov 2013 09:28:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VhgrH-00072Y-MT
	for grub-devel@gnu.org; Sat, 16 Nov 2013 09:28:29 -0500
Received: from mail-we0-f174.google.com ([74.125.82.174]:34337)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VhgrH-00072T-GT
	for grub-devel@gnu.org; Sat, 16 Nov 2013 09:28:23 -0500
Received: by mail-we0-f174.google.com with SMTP id t61so4578730wes.5
	for <grub-devel@gnu.org>; Sat, 16 Nov 2013 06:28:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=nu5CZDGpsvE/v34RPIOMBkE/0g9h0yguka53eyTleZk=;
	b=NjMNZYuQdYN5FYyYu6jrx4XoCEpoIqpg1mepz2od7uOKHBn+rIN77SEv0JIOzpOOYb
	MRIj5BqVpxzzqoQyfNRBIGG7x2SOAiH4xFpY9e7uR/VMht9Ug5F56YJJtze0r4Z/HjDY
	UarjT5An9tBiT7l7wfE5vCpgpvmFZwAlnjgqASyUUfxp5vQD5L1Kd+HpfnmVSCaA/LuH
	ntmMpCsT8AAsGu9KpO5hNoQsJw9mWzJa2MECqcqg3LMOIxxpz3IQXE2d6XoTOHBOHQwZ
	E5o4ojLnzqnJKSN2FGVQSHf3cYQAls/JjuiD+X9UUqnYlEMj1HZskjvAQxXnuT0bHlXj
	0sbg==
X-Gm-Message-State: ALoCoQnwGNod7MfahhzPBwvxE8C2jHB5TCLDBTMvOro78zNnwkJFoHgcZMK8G2KxHUpIvTyHTpkn
X-Received: by 10.180.208.107 with SMTP id md11mr10623344wic.47.1384612102800; 
	Sat, 16 Nov 2013 06:28:22 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id y20sm5462836wib.0.2013.11.16.06.28.21
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Sat, 16 Nov 2013 06:28:22 -0800 (PST)
Date: Sat, 16 Nov 2013 15:28:35 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] arm: fix u-boot port syscall interface va_arg handling
	(was Re: [PATCH] [ARM] Enable boot module for arm)
Message-ID: <20131116142835.GF30374@rocoto.smurfnet.nu>
References: <20130727074625.64ad89d2@opensuse.site>
	<51F34AE4.1080709@gmail.com>
	<20131115231325.1d3fa95a@opensuse.site>
	<5286C02B.9050404@gmail.com>
	<20131116123941.GC30374@rocoto.smurfnet.nu>
	<528769EF.9070207@gmail.com>
	<20131116130010.GD30374@rocoto.smurfnet.nu>
	<5287707F.5090207@gmail.com>
	<20131116135340.GE30374@rocoto.smurfnet.nu>
	<52877B24.2040002@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <52877B24.2040002@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.174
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
X-List-Received-Date: Sat, 16 Nov 2013 14:28:35 -0000

On Sat, Nov 16, 2013 at 03:03:16PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> > Updated patch attached.
> 
> Go ahead.

Argh...

I pushed the above, and almost immediately I realised that in this
situation we also need to store u-boot's version of r9 on return:

diff --git a/grub-core/kern/arm/uboot/startup.S b/grub-core/kern/arm/uboot/start
index df1e329..26313ba 100644
--- a/grub-core/kern/arm/uboot/startup.S
+++ b/grub-core/kern/arm/uboot/startup.S
@@ -138,6 +138,7 @@ FUNCTION(grub_uboot_syscall)
        mov     lr, pc
        ldr     pc, grub_uboot_syscall_ptr
        str     r8, gd_backup
+       str     r9, gd_backup + 4
 
        ldr     r8, transition_space
        ldr     lr, transition_space + 4

Can I push this fix too?

/
    Leif

