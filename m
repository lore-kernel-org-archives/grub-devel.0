Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TSVr0-0005qd-SY
	for mharc-grub-devel@gnu.org; Sun, 28 Oct 2012 12:36:50 -0400
Received: from eggs.gnu.org ([208.118.235.92]:49491)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1TSVqz-0005qK-4X
	for grub-devel@gnu.org; Sun, 28 Oct 2012 12:36:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1TSVqy-0000ps-01
	for grub-devel@gnu.org; Sun, 28 Oct 2012 12:36:49 -0400
Received: from mail-ob0-f169.google.com ([209.85.214.169]:51166)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1TSVqx-0000pl-Qh
	for grub-devel@gnu.org; Sun, 28 Oct 2012 12:36:47 -0400
Received: by mail-ob0-f169.google.com with SMTP id va7so4482815obc.0
	for <grub-devel@gnu.org>; Sun, 28 Oct 2012 09:36:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=LYPt3zVhtSGQtdu7sP5H5uImxtBI+VWyY/od3epXyOc=;
	b=Q7isbG1Yevroj3Pnc7iGevKlG9DEfBtUEvc7/NSR/7LpVzwsCCA4hav2FsfBf4Tmf6
	aiupAUkOcNcDXJ+VlLvSLZNv8KgHy9BYPgoK6wLysWjcvwPv06XwKb2va4I52i1hC7v/
	1b1QnI7nzu6oDe3MqhWsWrZ59hqyhQiX6oIj1kEQWY0gb9e1UmcmHWSwQQTFP70ThdeC
	Epu7Ot0/A7+KRyKWYnLwj49y7JHt6l0XH+qsPbMQ894QFHDtfQhVaxeRYI1vNfLEB0OU
	xSTkEKreixXFuLEH2iMGhUiZTuASrpifYZCaFBSEps806CVO7vijhvHLG3y1NtdQzE79
	XhZg==
MIME-Version: 1.0
Received: by 10.182.69.50 with SMTP id b18mr22726439obu.75.1351442207339; Sun,
	28 Oct 2012 09:36:47 -0700 (PDT)
Received: by 10.76.87.34 with HTTP; Sun, 28 Oct 2012 09:36:47 -0700 (PDT)
In-Reply-To: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
Date: Sun, 28 Oct 2012 10:36:47 -0600
Message-ID: <CALUrRGfQ6GOraRWRbfE5K-BMieAiT5SZshTOBzqQp225CLAiMA@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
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
X-List-Received-Date: Sun, 28 Oct 2012 16:36:50 -0000

On Sun, Oct 28, 2012 at 10:31 AM, Javier Vasquez
<j.e.vasquez.v@gmail.com> wrote:
> As it was announced on 2.0 release, I attempted to compile/install
> vanilla grub on a mini-pc, with 4.7 gcc...
>
> I just used:
>
> ./configure --prefix=/usr --sysconfdir=/etc
> make
> sudo make install
>
> After installing I removed old grub generated stuff, and ran:
>
> sudo grub-install --boot-directory=/boot --target=mipsel-loongson
> --recheck /dev/sda
>
> That automatically generate a /boot/grub.elf image.  Then after
> editing /etc/default/grub I ran:
>
> sudo grub-mkconfig -o /boot/grub/grub.cfg
>
> So far so good...  I already have as a /boot/boot.cfg menu entry, one
> dedicated to use the grub elf image:
>
> title   Boot with GNU GRUB2
>         kernel  (wd0,0)/grub.elf
>         args    console=tty no_auto_cmd
>
> When rebooting, and selecting to use the grub.elf image, I get the
> grub menu, and apparently it works, cause after the timeout expires it
> selects the first grub menu entry, and everything works.  However a
> bad thing is that the usb keyboard does not work on the grub menu.
>
> I then tried to manually generate a grub.elf image by running:
>
> sudo grub-mkimage -O mipsel-fuloong-elf -o /boot/grub.elf linux ata
> usb_keyboard ohci part_msdos ext2 xfs part_gpt ls halt reboot usbms
> usb gzio search lspci help ahci blocklist date elf pata configfile
> echo
>
> And the grub.elf generated got worse, cause not only I still didn't
> get the usb keyboard to work, but the menu was not loaded, the only
> thing available was the grub prompt, which is useless without
> keyboard, :-)
>
> I also tried:
>
> sudo grub-mkimage -O mipsel-fuloong-elf -o /boot/grub.elf linux ata
> usb_keyboard ohci part_msdos ext2 xfs part_gpt ls halt reboot usbms
> gzio search lspci help ahci blocklist date elf pata configfile echo
>
> But that didn't make any difference.
>
> Then I said, well perhaps the latest bzr revision has some fix in it.
> And I went through the slower procees of "./autogen.sh" prior to the
> same configure, and make steps...
>
> That didn't help either.  Teh automatically generated elf image works
> but without usb keyboard support, and the manually generated one
> doesn't work either as 2.0 didn't...
>
> Any hints?
>
> Thanks,
>
> --
> Javier.

Forgot to mention that also tried on 2.0 to configure with
"--target=mipsel --with-platform=loongson" prior to the make steps,
and that didn't help.  I went back to the "guesses" by configure,
cause the alternative besides not helping further was generating
unusual (at least to me) /etc/grub.d files, :-).  The point is that it
didn't work either...

-- 
Javier.

