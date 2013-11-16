Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vhh7u-0006ix-V6
	for mharc-grub-devel@gnu.org; Sat, 16 Nov 2013 09:45:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47117)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Vhh7m-0006gU-Lp
	for grub-devel@gnu.org; Sat, 16 Nov 2013 09:45:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Vhh7g-0003Vl-Gf
	for grub-devel@gnu.org; Sat, 16 Nov 2013 09:45:26 -0500
Received: from mail-ea0-f180.google.com ([209.85.215.180]:56944)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Vhh7g-0003Ve-B0
	for grub-devel@gnu.org; Sat, 16 Nov 2013 09:45:20 -0500
Received: by mail-ea0-f180.google.com with SMTP id b11so1896782eae.11
	for <grub-devel@gnu.org>; Sat, 16 Nov 2013 06:45:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=iP7efN/XsqcjlUeeiAku/7G2Xl/0y10mCa1Mv3VXV4I=;
	b=lV/ASK2OtZLwEXGoSN2hAFYfxwYdU3OuDRwLA2bGx6Y4F90S17uXCfolUzvsGvifdg
	ljM2YMIxmNadAhYmdjdoZxET5lG7suH77gXz9N9IVp2W8RXqJQ7tTgfzD8rm7vWouxgV
	YqecmjfyMeYDjnbxuK+6rlZB9DGg/FijGXpH8JgXHnPPQBjBbHL/tByeBth1zwYJgw/A
	6YqoPkzkfSegqD8p6peZdiyP5wK6Y3T0Oa92BZ1QJR6W7jRUZ304tp3/PvEi54tbQld1
	/0vl0d7807kV3FST5DmYp+WuUyNG4BPfTgAZYoIYk3uHufeR52uY9gbX9mJPI6/96y38
	td9g==
X-Gm-Message-State: ALoCoQk5zuMoJXRNzjhPU58frYuv/i92SGjGckjxtSD0ERmbeVzXWhg2zEAWzuHf5RRdAKWTPgYD
X-Received: by 10.14.3.130 with SMTP id 2mr8129487eeh.36.1384613119086;
	Sat, 16 Nov 2013 06:45:19 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id g8sm17354094eep.20.2013.11.16.06.45.17
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Sat, 16 Nov 2013 06:45:18 -0800 (PST)
Date: Sat, 16 Nov 2013 15:45:31 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] arm: fix u-boot port syscall interface va_arg handling
	(was Re: [PATCH] [ARM] Enable boot module for arm)
Message-ID: <20131116144531.GG30374@rocoto.smurfnet.nu>
References: <51F34AE4.1080709@gmail.com>
	<20131115231325.1d3fa95a@opensuse.site>
	<5286C02B.9050404@gmail.com>
	<20131116123941.GC30374@rocoto.smurfnet.nu>
	<528769EF.9070207@gmail.com>
	<20131116130010.GD30374@rocoto.smurfnet.nu>
	<5287707F.5090207@gmail.com>
	<20131116135340.GE30374@rocoto.smurfnet.nu>
	<52877B24.2040002@gmail.com>
	<20131116142835.GF30374@rocoto.smurfnet.nu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20131116142835.GF30374@rocoto.smurfnet.nu>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.215.180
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
X-List-Received-Date: Sat, 16 Nov 2013 14:45:33 -0000

On Sat, Nov 16, 2013 at 03:28:35PM +0100, Leif Lindholm wrote:
> I pushed the above, and almost immediately I realised that in this
> situation we also need to store u-boot's version of r9 on return:
> 
> diff --git a/grub-core/kern/arm/uboot/startup.S b/grub-core/kern/arm/uboot/start
> index df1e329..26313ba 100644
> --- a/grub-core/kern/arm/uboot/startup.S
> +++ b/grub-core/kern/arm/uboot/startup.S
> @@ -138,6 +138,7 @@ FUNCTION(grub_uboot_syscall)
>         mov     lr, pc
>         ldr     pc, grub_uboot_syscall_ptr
>         str     r8, gd_backup
> +       str     r9, gd_backup + 4
>  
>         ldr     r8, transition_space
>         ldr     lr, transition_space + 4
> 
> Can I push this fix too?

Umm, at second thought - the gd pointer(s) wouldn't be changing.
So the correct fix would rather be to 
-         str     r8, gd_backup
?

/
    Leif

