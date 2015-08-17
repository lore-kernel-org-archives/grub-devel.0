Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZRLJJ-0005PG-Ol
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2015 10:22:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44691)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZRLJG-0005N5-5y
	for grub-devel@gnu.org; Mon, 17 Aug 2015 10:22:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZRLJE-0000pQ-8M
	for grub-devel@gnu.org; Mon, 17 Aug 2015 10:22:46 -0400
Received: from mail-oi0-x22d.google.com ([2607:f8b0:4003:c06::22d]:35640)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZRLJE-0000oW-1x
	for grub-devel@gnu.org; Mon, 17 Aug 2015 10:22:44 -0400
Received: by oiew67 with SMTP id w67so62231745oie.2
	for <grub-devel@gnu.org>; Mon, 17 Aug 2015 07:22:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=40w534OvH+7FSYtTdjg3NaLlwbJrkyWzJi82YmPGgx4=;
	b=YWmrtLOVdH/FKD4IN8CesBD9tX1QaIKiL/7ydDxmOqfs/R6vuITz9aBIudE3Aa6Puh
	I4dL+ktHkoI2Z6/YA+8l/wv4PLXWT3KunUh9L2WDMyhO+1oTQqjopVku0bOXqyg20/z0
	pI6pKUxfDP8Mof8b8CCEfV/lC4T4dKQSs66lZINm3kGDl5cz718DrZVLQHrMVEYjeNHV
	eya/vY6/21HR+l6e+DuEsISx9R6972vyf9WB6Y0l1Lv0PNq/WIU/wsYekfbPycniQTsk
	DHJROhCB32+OUIfrqQ9+0qXWLuPcOwimw0TbG0vrTUCjqoEMkHaFISAyzRAw2Ck6vZ/Q
	sTbg==
MIME-Version: 1.0
X-Received: by 10.202.177.68 with SMTP id a65mr1382856oif.64.1439821363468;
	Mon, 17 Aug 2015 07:22:43 -0700 (PDT)
Received: by 10.202.224.139 with HTTP; Mon, 17 Aug 2015 07:22:43 -0700 (PDT)
In-Reply-To: <1467654.OnXeFgi1KE@melech-hp>
References: <16954915.kKtRLGMXJZ@melech-hp> <55CEDC63.7010604@gmail.com>
	<CAHh2SOTOC1jw9ZUK2xQA+Q2n8-kRukH=tr9RQLVGdxPLBg=xBA@mail.gmail.com>
	<1467654.OnXeFgi1KE@melech-hp>
Date: Mon, 17 Aug 2015 17:22:43 +0300
Message-ID: <CAA91j0UX2zYTfikhza618Jtbk=We7_xXP0OMSrJSFeJUHqK1yQ@mail.gmail.com>
Subject: Re: Kernel panics (in QEMU) when booting with GRUB2 + OVMF + QEMU.
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::22d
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
X-List-Received-Date: Mon, 17 Aug 2015 14:22:48 -0000

On Sun, Aug 16, 2015 at 8:25 AM, Mark Lee <mark@markelee.com> wrote:
> On Saturday, August 15, 2015 08:31:42 PM Jordan Uggla wrote:
>> Specifically, while Mark entered something like "initrd
>> /boot/initramfs-foo-bar", and everything he had typed was echoed back
>> to him on screen as expected, the error message he received was (if I
>> recall correctly) something about the file "/boot/initra" not being
>> found. In other words, the error message indicated that somewhere the
>> file name entered had been truncated. I suspect that this happened
>> when grub was interpreting the grub.cfg as well, and thus the linux
>> command succeeded but the initramfs command failed, and while grub
>> still tried to boot, the missing initramfs resulted in the kernel
>> panic.
> That was a personal error. I was typing "/vmlinuz-linux ..." instead of "linux
> /vmlinuz-linux ..." . The same went for the initrd.
>
>> This, along with other symptoms from previous tries, seems to
>> indicate to me that there is memory corruption somewhere, either due
>> to a bug in grub or in OVMF.
> I have reproduced the error yet again. It is the same error as I listed in the
> first post.

Error itself simply says that kernel cannot find root fs. It does not
say anything about why it happened.

>               Find pictures of the qemu OVMF error :
> https://drive.google.com/file/d/0Bx2cO4TT8XjeMTNLTHJRZzhiSHM/view?usp=sharing

You have incorrect kernel command line. It should be root=/dev/sda3
not root/dev/sda3.

> https://drive.google.com/file/d/0Bx2cO4TT8XjeM2dpS1RLQXJMdkE/view?usp=sharing
>
> Regards,
> Mark
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

