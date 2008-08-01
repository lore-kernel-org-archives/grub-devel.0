Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOlbQ-0003mg-B1
	for mharc-grub-devel@gnu.org; Thu, 31 Jul 2008 23:46:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOlbN-0003kI-CO
	for grub-devel@gnu.org; Thu, 31 Jul 2008 23:46:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOlbI-0003d2-0t
	for grub-devel@gnu.org; Thu, 31 Jul 2008 23:46:49 -0400
Received: from [199.232.76.173] (port=33940 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOlbH-0003ci-Ro
	for grub-devel@gnu.org; Thu, 31 Jul 2008 23:46:43 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:49507)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KOlbH-0002iM-5e
	for grub-devel@gnu.org; Thu, 31 Jul 2008 23:46:43 -0400
Received: by ti-out-0910.google.com with SMTP id u5so202635tia.10
	for <grub-devel@gnu.org>; Thu, 31 Jul 2008 20:46:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=j5W7pbsgmLcSgpb+A9jO8FxwL8mJwQO0LW2//u8o8hE=;
	b=pMCdGmH5HwRpm9UNLYYex6PmbKENcKZVpzXZ7ZhlOE+47UJGjw5cG40GNDARIvjmJO
	El+rIK6XCBioPW/FZ6AE7GG8AZHXDvXtjfpSoPkT9i3GXv4RWM2QkWy1rpDAA8SfAB+5
	QLllt6WH3uOaavmw+kOhpXQC2KNy9Uz2203pY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=xr4l0zd0LptvO8jxH5xkjnTWJwiUQ9RrIYq7ngXikvro688kw/zdu/Va5yjUFTuUhb
	22hJ2xGwI6zfd2uRPZny2F9MdL2Xf/A8NMuW3DUR6w9w7gEcqXEp620hax1fEXm4DWCG
	UAlEMnqr924zyL4fu6vcstFYlo3caaxrYNfgg=
Received: by 10.110.5.18 with SMTP id 18mr8525672tie.56.1217562401191;
	Thu, 31 Jul 2008 20:46:41 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 31 Jul 2008 20:46:41 -0700 (PDT)
Message-ID: <ca0f59980807312046m664cad71s98e3aa9edd506795@mail.gmail.com>
Date: Fri, 1 Aug 2008 11:46:41 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807300950t5e155c9dw29ab517bab9bdab0@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807300950t5e155c9dw29ab517bab9bdab0@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] PXE support for grub2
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
X-List-Received-Date: Fri, 01 Aug 2008 03:46:50 -0000

On Thu, Jul 31, 2008 at 12:50 AM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
> This patch add the (pxe) device that can be used to load files using
> the pxe service. It also add a user land command pxe that can be used
> to show pxe information as well as set some parameter.
>
> To create a pxe boot image:
>
> ./grub-mkimage -d . -o core.img pxe
> cat pxeboot.img core.img > g2pxe
>
> g2pxe is the pxe boot file, copy it to tftp server, you also need to
> copy *.mod, fs.lst, command.lst, moddep.lst and grub.cfg to /boot/grub
> directory in the tftp server.
>
> To test it in qemu, copy the files to directory such as /tftp, then:
>
> qemu -boot n -tftp /tftp -bootp /g2pxe
>
> usage for pxe command:
>
> pxe info
> Show information about pxe, like block size, client ip, etc.
>
> pxe blksize size
> Set block size. tftp transfer in trunks of bytes, the size can be
> configured. The minimum size is 512, which is also the default. The
> maximum size is 1432. Normally, you can increase download speed by
> setting larger block size, but some old tftp server may not support
> it. Also, qemu doesn't support size other than 512.
>
> pxe unload
> Unload the pxe runtime environment.
>
> Please note that this patch depends on my other patch bufio, you need
> to apply that first.
>
> 2008-07-30  Bean  <bean123ch@gmail.com>
>
>        * boot/i386/pc/pxeboot.S: Use drive number 0x7F for pxe.
>
>        * conf/i386-pc.rmk (kernel_img_HEADERS): Add machine/pxe.h.
>        (pkglib_MODULES): Add pxe.mod and pxecmd.mod.
>        (pxe_mod_SOURCES): New macro.
>        (pxe_mod_CFLAGS): Likewise.
>        (pxe_mod_LDFLAGS): Likewise.
>        (pxecmd_mod_SOURCES): Likewise.
>        (pxecmd_mod_CFLAGS): Likewise.
>        (pxecmd_mod_LDFLAGS): Likewise.
>
>        * kern/i386/pc/startup.S (grub_pxe_scan): New function.
>        (grub_pxe_call): Likewise.
>
>        * kern/i386/pc/init.c (make_install_device): Set root to (pxe) for pxe boot.
>
>        * include/grub/disk.h (grub_disk_dev_id): Add GRUB_DISK_DEVICE_PXE_ID.
>
>        * commands/i386/pc/pxecmd.c: New file.
>
>        * disk/i386/pc/pxe.c: Likewise.
>
>        * include/grub/i386/pc/pxe.h: Likewise.

Hi,

Any comment ?

-- 
Bean


