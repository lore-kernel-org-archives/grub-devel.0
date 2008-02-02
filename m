Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLJDy-000410-Ps
	for mharc-grub-devel@gnu.org; Sat, 02 Feb 2008 09:20:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLJDx-0003yS-Gc
	for grub-devel@gnu.org; Sat, 02 Feb 2008 09:20:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLJDs-0003o8-Lu
	for grub-devel@gnu.org; Sat, 02 Feb 2008 09:20:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLJDs-0003nu-FU
	for grub-devel@gnu.org; Sat, 02 Feb 2008 09:20:00 -0500
Received: from ti-out-0910.google.com ([209.85.142.186])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JLJDr-0007lH-R0
	for grub-devel@gnu.org; Sat, 02 Feb 2008 09:20:00 -0500
Received: by ti-out-0910.google.com with SMTP id a20so21474tia.10
	for <grub-devel@gnu.org>; Sat, 02 Feb 2008 06:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=bksSglT82mHIgFnTqKlDOi8omtaIAHZkVtU+m1Dzkg4=;
	b=wc6iXgv/FlExd9Rv1haEzEpUwVFahCGqyM61DPlQrTtjFmt5HfOccsex96Qgx8jd/JVK7yNXjIC0W5I4vSSpD1l55dD62sxtWQzYyA8WR+aTUxDYQNlXoc/MymakTAphfXBYfVachNpC8yZv+7rmSBI4xeiTb+8kW1eA8kNWPn4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=tC2fYFvjmj4jjF6xTV4lB8VPp+5kgZ0sqSdeCSNgkRsCRNcR72ob4oySFEHwVzU2+u2GLKL90lH37MSiKG0ROUWyMoyNQQ9QBStMRHsu4SPVKigRcHPIpwb9IbSNoVtmDGcXWahEKJBRU6slMePfzUi1jPxnOAR21asHOWYjoI0=
Received: by 10.110.31.5 with SMTP id e5mr2670451tie.35.1201961995860;
	Sat, 02 Feb 2008 06:19:55 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Sat, 2 Feb 2008 06:19:55 -0800 (PST)
Message-ID: <ca0f59980802020619l7099e0bdm6ded748df07a9e1f@mail.gmail.com>
Date: Sat, 2 Feb 2008 22:19:55 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980801310443q1f39145bu4a41d0c592313480@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801291122i70412c03u2dd4982b1b9c97ac@mail.gmail.com>
	<ca0f59980801310038w61dc3815t1521f023cb822bc@mail.gmail.com>
	<20080131110906.GC12043@thorin> <200801311236.44594.okuji@enbug.org>
	<ca0f59980801310443q1f39145bu4a41d0c592313480@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] eltorito cdrom boot
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 02 Feb 2008 14:20:06 -0000

On Jan 31, 2008 8:43 PM, Bean <bean123ch@gmail.com> wrote:
> 2008-01-31  Bean  <bean123ch@gmail.com>
>
>         * conf/i386-pc.rmk (pkglib_IMAGES): Add cdboot.img.
>         (cdboot_img_SOURCES): New variable.
>         (cdboot_img_ASFLAGS): New variable.
>         (cdboot_img_LDFLAGS): New variable.
>
>         * boot/i386/pc/cdboot.S: New file.
>
>         * disk/i386/pc/biosdisk.c (cd_start): New variable.
>         (cd_count): Likewise.
>         (grub_biosdisk_get_drive): Add support for cd device.
>         (grub_biosdisk_call_hook): Likewise.
>         (grub_biosdisk_iterate): Likewise.
>         (grub_biosdisk_open): Likewise.
>         (GRUB_BIOSDISK_CDROM_RETRY_COUNT): New macro.
>         (grub_biosdisk_rw): Support reading from cd device.
>         (GRUB_MOD_INIT): Iterate cd devices.
>
>         * include/grub/i386/pc/biosdisk.h (GRUB_BIOSDISK_FLAG_CDROM): New macro.
>         (GRUB_BIOSDISK_MACHINE_CDROM_START): Likewise.
>         (GRUB_BIOSDISK_MACHINE_CDROM_END): Likewise.
>
>         * kern/i386/pc/init.c (make_install_device): Check for cd device.
>

any objection for this patch ? i would like to commit it soon.

-- 
Bean


