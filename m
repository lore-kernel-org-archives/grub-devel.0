Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LMOT2-00051r-LA
	for mharc-grub-devel@gnu.org; Mon, 12 Jan 2009 10:12:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LMOSz-00051H-OK
	for grub-devel@gnu.org; Mon, 12 Jan 2009 10:12:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LMOSy-00050z-5e
	for grub-devel@gnu.org; Mon, 12 Jan 2009 10:12:37 -0500
Received: from [199.232.76.173] (port=43144 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LMOSy-00050w-0M
	for grub-devel@gnu.org; Mon, 12 Jan 2009 10:12:36 -0500
Received: from an-out-0708.google.com ([209.85.132.251]:30393)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1LMOSx-0002rE-Mw
	for grub-devel@gnu.org; Mon, 12 Jan 2009 10:12:35 -0500
Received: by an-out-0708.google.com with SMTP id c38so3492257ana.21
	for <grub-devel@gnu.org>; Mon, 12 Jan 2009 07:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:sender
	:to:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references
	:x-google-sender-auth;
	bh=TmRrCrfjKQVP0VNlNIGd0zVH5oaNrgbZWc91wRiB0Lk=;
	b=hMh9CJnlUlT/9Y8ky54fNkdGfwqDwSPm4EIuh6GCF9ClcJ6RlaL0z2wfosItioi1HW
	66vlUXWP5LSrD70ziPZJ4uiDkqGBILPYv+7ZBYZ4jS1jMITxoMi87WN4EyJ5KsK5US6B
	45JmBW3bIUWoeJZFzrd9g2ZDkyIkCuWMvqOzw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:sender:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references:x-google-sender-auth;
	b=K8KKQUyUCJx+S6WBQ9ciKQzkV5GR+6onT3FmCPE5ESM+h/JKxPB0PJxnZ9GYqEhyE/
	jyipwjpn5pni2wrVyzzPnmx9EmTd2DDbc+oX5z+oubq6fJ000y165hhB1UIvR5eB7QHG
	PHdoRhZ9jV7xxkxZjfRrFyouh0roEuD11FmdM=
Received: by 10.65.11.12 with SMTP id o12mr4463212qbi.119.1231773153608;
	Mon, 12 Jan 2009 07:12:33 -0800 (PST)
Received: by 10.86.58.6 with HTTP; Mon, 12 Jan 2009 07:12:33 -0800 (PST)
Message-ID: <a5d587fb0901120712i39eeaba3o709ba64d4d68f61@mail.gmail.com>
Date: Mon, 12 Jan 2009 16:12:33 +0100
From: "Michal Suchanek" <hramrach@centrum.cz>
Sender: hramrach@gmail.com
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48f46e890901080402g678703a9xcd3261d16ec45427@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<48f46e890901080402g678703a9xcd3261d16ec45427@mail.gmail.com>
X-Google-Sender-Auth: 3983891d3352d8c5
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: EFI Boot on MacPro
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
X-List-Received-Date: Mon, 12 Jan 2009 15:12:37 -0000

2009/1/8 peter cros <pxwpxw8@gmail.com>:
> Successfully booting linux 2.6.27 on MacBook2,1 - details.
>
> i386 grub.efi, SVN version 1913.
>
> ubuntu 810, kernel version  2.6.27-7-generic (installed today).
>    2244272 2008-10-24 19:29 vmlinuz-2.6.27-7-generic
>    8177710 2009-01-08 16:48 initrd.img-2.6.27-7-generic
>
> grub.cfg - (sym links, /vmlinuz->  /initrd.img-> )
> menuentry "search-vmlinuz root=sda3" {
>     search --set  /vmlinuz
>  linux  /vmlinuz root=/dev/sda3  video=efifb
>  initrd  /initrd.img
> }
>
> disabled agp modules using blacklist (intel_agp, agpgart)
> and xorg.conf change to Driver "fbdev". (Also possible to get to X gui
> desktop without disabling agp, but with no virtual console display).
>

FWIW I can boot Linux 2.6.28 (32bit only, the CPU probably does not do
64bit) on a Mac mini.

I load grub directly without rEFIt. The vesa framebuffer has wrong
colours and both imacfb and intelfb produce distorted image (or they
did with some 2.6.27 kernel at least).

However, X works with AGP and DRM with the alien coloured console
intact - it's possible to switch between X and the console without any
immediately visible additional problems.

The X driver works as nicely as it does on any other hardware, at
least I do not see any glitches.

Thanks

Michal


