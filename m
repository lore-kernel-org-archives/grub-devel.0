Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xc9cf-0007lu-H3
	for mharc-grub-devel@gnu.org; Thu, 09 Oct 2014 05:02:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45613)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xc9cd-0007ll-ES
	for grub-devel@gnu.org; Thu, 09 Oct 2014 05:02:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xc9cc-0001pL-95
	for grub-devel@gnu.org; Thu, 09 Oct 2014 05:02:55 -0400
Received: from mail-qg0-x229.google.com ([2607:f8b0:400d:c04::229]:33341)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xc9cc-0001pH-5P
	for grub-devel@gnu.org; Thu, 09 Oct 2014 05:02:54 -0400
Received: by mail-qg0-f41.google.com with SMTP id f51so1072676qge.0
	for <grub-devel@gnu.org>; Thu, 09 Oct 2014 02:02:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=LeR5QRHVzKMta27yBBhtlTKnQv951/LzpDt1yIWh5Bw=;
	b=gGYLMM7MgcrBsf0GfEYsu6SY7itCHGoeChHp09hO8SN6LulpeOv0MayKg/T7XlttJf
	eYqaA8vTw8LjO6ofXSjylTEqgktD8j7C8iCv8bgixAc/NEKTH2KZgXcSyQG8HgjTub1k
	WVovnVxl94ftqJLwe225D+bWvWMyULKu4d/fnvgb3XzrbhP+sXmSBrR6uE2zyA6dAdGv
	iA48j2RKaKbS+oT0B1Ph2JafVLuNjL/LFERyK2g9oq4iSCz3KOzKUbQAv2GC44opG2ib
	YPiIb/UMC6UhFzhwwncSLHzp6ytTZfCM/hdgPQFayCLbmRWM7Ys1sSchWCCcR52awMvw
	mqjg==
MIME-Version: 1.0
X-Received: by 10.224.136.72 with SMTP id q8mr6261976qat.31.1412845373569;
	Thu, 09 Oct 2014 02:02:53 -0700 (PDT)
Received: by 10.140.225.136 with HTTP; Thu, 9 Oct 2014 02:02:53 -0700 (PDT)
In-Reply-To: <CAJp2OCM8Dgm_SHsHSeq6iZd2cQ4fBjh13bgkWBZXo4nTCRFNUw@mail.gmail.com>
References: <CAJp2OCM8Dgm_SHsHSeq6iZd2cQ4fBjh13bgkWBZXo4nTCRFNUw@mail.gmail.com>
Date: Thu, 9 Oct 2014 13:02:53 +0400
Message-ID: <CAA91j0UPczeqmH1jKqZuq_KR6N8--VfMPgYauD_j+ryOvLsMgw@mail.gmail.com>
Subject: Re: Openwrt x86_64 grub2 fallback feature
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::229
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
X-List-Received-Date: Thu, 09 Oct 2014 09:02:56 -0000

On Thu, Oct 9, 2014 at 12:40 PM, Alex Nikitenko
<alexzoidbergnikitenko@gmail.com> wrote:
> Hello.
>
> I was trying to bring up GRUB fallback feature on x86_64 based OpenWRT
> build.
> I used this article as a reference.
> http://www.linuxscrew.com/2012/04/24/grub-fallback-boot-good-kernel-if-new-one-crashes/
> It's for Fedora, but I hope, that I can do something similar for openwrt.
>
> Here's my config:
>
> serial --unit=0 --speed=38400 --word=8 --parity=no --stop=1
> terminal_input console serial; terminal_output console serial
>
>
> set default="saved"
> set timeout="5"
> set root='(hd0,msdos1)'
> set fallback="0 1"
>
> menuentry "OpenWrt" {
>         linux /boot/vmlinuz root=/dev/sda2 rootfstype=ext4 rootwait
> console=tty0 console=ttyS0,38400n8 noinitrd
>         savedefault fallback
> }
>
> menuentry "OpenWrt-backup" {
>         linux /boot/vmlinuz-backup root=/dev/sda3 rootfstype=ext4 rootwait
> console=tty0 console=ttyS0,38400n8 noinitrd
>         savedefault fallback
> }
>
> menuentry "OpenWrt (failsafe)" {
>         linux /boot/vmlinuz failsafe=true root=/dev/sda2 rootfstype=ext4
> rootwait console=tty0 console=ttyS0,38400n8 noinitrd
> }
>
> But, when I try to boot  openwrt with this config I get message, that
> command is not recognized.
>
> Booting `OpenWrt'
> error: can't find command `savedefault'.

savedefault is function defined in /etc/grub.d/00_header which is used
by grub-mkconfig. If you do not use grub-mkconfig, you need to simply
use save_env explicitly or copy function in your grub.cfg.

> Press any key to continue...
>
> I believe, that in order to make fallback feature work, I need loadenv
> module enabled. I enabled it, but it didn't help.
> I also found an information, that I might be getting troubles with
> savedefault because my kernel and rootfs are stored on 4GB USB stick. Is
> this a problem?
> Can I reconfigure a grub somehow in order to have this feature?
>
> Thanks,
> Alex
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

