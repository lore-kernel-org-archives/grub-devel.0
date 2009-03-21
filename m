Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ll3S8-00089Q-4o
	for mharc-grub-devel@gnu.org; Sat, 21 Mar 2009 11:49:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ll3S5-00087m-Mv
	for grub-devel@gnu.org; Sat, 21 Mar 2009 11:49:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ll3S1-00085y-Bh
	for grub-devel@gnu.org; Sat, 21 Mar 2009 11:49:36 -0400
Received: from [199.232.76.173] (port=49533 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ll3S1-00085s-6T
	for grub-devel@gnu.org; Sat, 21 Mar 2009 11:49:33 -0400
Received: from fg-out-1718.google.com ([72.14.220.152]:25935)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1Ll3S0-0000Hb-Ig
	for grub-devel@gnu.org; Sat, 21 Mar 2009 11:49:32 -0400
Received: by fg-out-1718.google.com with SMTP id 19so393360fgg.7
	for <grub-devel@gnu.org>; Sat, 21 Mar 2009 08:49:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=gFKQDBaVf18ot0u+x/uJtLlf929+tZ5sCPDOFTkvKg0=;
	b=ogup/hSYC5GLUxa/c2hPPpYJgskyW2w99uO1VBra6UOyXB3HdY1BUztd+52704vUAT
	LbcNiYb6xENILwhtCeZUiYFP2VIgy+k9zN+pysc0vK+AnJU01gN5a2O9Jrxws3xjmlMQ
	Yf5Lc07BnX5WPyUSGlMUv9tM8hjZbztC8Q1Vg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=pYZEnPQtQFQl5hSH9dCiwTuXLd8OiCfLsIkVCMXWM7CjT7Qi+ua8gfY4bqIKdXNGxK
	VvQtpjptnUFujbKXKa44rjDnc+3qfnE21qZGvZASH7sia2KU/NPW9gMjwovg4r8B/voc
	eEyGjHwo6oEiS1I+4cqaN9CVPD8TsDPabfhp0=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.95.8 with SMTP id s8mr2287038fgb.79.1237650570683; Sat, 21 
	Mar 2009 08:49:30 -0700 (PDT)
In-Reply-To: <ca0f59980903210338t7e479dhf2ce69207c450c62@mail.gmail.com>
References: <ca0f59980903210338t7e479dhf2ce69207c450c62@mail.gmail.com>
Date: Sat, 21 Mar 2009 16:49:30 +0100
X-Google-Sender-Auth: 50f84cc881811452
Message-ID: <acc911d90903210849i4ab80572t1026326ca842dc@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New frame buffer detection algorithm and loadrom
	command for efi platform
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
X-List-Received-Date: Sat, 21 Mar 2009 15:49:37 -0000

nice ... will try to test this asap.

2009/3/21 Bean <bean123ch@gmail.com>:
> Hi,
>
> This patch improves the frame buffer detection algorithm. It uses pci
> to find the video memory base, then scan it for frame buffer.
>
> It also add a loadrom command which can be used to enable accel
> graphic driver. The idea is that you can grab the video bios dump, and
> optionally the IVT from pc mode, then load them in efi.
>
> To grab bios dump:
> sudo dd if=/dev/mem of=bios.bin bs=65536 skip=12 count=1
>
> You can also include the system bios by changing the count to 4.
>
> To grab IVT dump:
> sudo dd if=/dev/mem of=ivt.bin bs=1024 count=1
>
> Then, to load them in grub-efi (ivt.bin is optionally):
> loadrom /bios.bin /ivt.bin
>
> Here are some of the findings concerning different video cards:
>
> Old 32-bit efi model, intel card:
> Works with intel driver, no need to load vbios or ivt.
>
> New 64-bit efi model, intel card:
> Works with intel driver, needs to load vbios.
>
> New 64-bit efi model, nvidia card:
> Works with nvidia driver, no needs to load vbios or ivt. However, the
> backlight value is set too low so desktop is barely visible. You need
> to use a small tool to adjust backlight. The nv driver doesn't work.
>
> New 64-bit efi model, ati radeon card:
> Works with fglrx driver, needs to load vbios and ivt. The radeonhd
> driver doesn't work.
>
> --
> Bean
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


