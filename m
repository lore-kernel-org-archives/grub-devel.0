Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TSVmI-0004oZ-KZ
	for mharc-grub-devel@gnu.org; Sun, 28 Oct 2012 12:31:58 -0400
Received: from eggs.gnu.org ([208.118.235.92]:34967)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1TSVmF-0004nZ-Cb
	for grub-devel@gnu.org; Sun, 28 Oct 2012 12:31:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1TSVmD-00077O-Il
	for grub-devel@gnu.org; Sun, 28 Oct 2012 12:31:55 -0400
Received: from mail-ob0-f169.google.com ([209.85.214.169]:51621)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1TSVmA-00076j-Jb
	for grub-devel@gnu.org; Sun, 28 Oct 2012 12:31:53 -0400
Received: by mail-ob0-f169.google.com with SMTP id va7so4480660obc.0
	for <grub-devel@gnu.org>; Sun, 28 Oct 2012 09:31:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=g6BFg+fs0ScfT2eZ8F3beQu4o2Eh4T6T3gV8ZCGPtZM=;
	b=r982gb0omJ6G9Ld5VF7VAz5tWSum0oz47PENEryAnFrnT+HhgwAGe4dyzwz4padgpH
	u10kzuWbw+A6/xCA7Z1i86Bh3Bqf45sA7HvriQQGMXRBGlFLe1SseHWMMxbmf0CvGyth
	DCJLgPyFmRg35ZIZgcFh7LlFRqMVyJTbLyUzGi7e81nOU8lYNPmNUTD5ccgnUZNNScEw
	CtIFY5DA0pwTDKQ3X+FnqNu+gh9TfiB9SZTUqTrtcwzgqK913H9mH8Ialvl34MJUWBkc
	Zf99TwlSJjE+A4lSvIPQle4nwBX2s4MPSzwCVcpo7Mh+ucGCTK6gD5mfmos6mC6+wfCQ
	xCdw==
MIME-Version: 1.0
Received: by 10.182.190.19 with SMTP id gm19mr22957093obc.47.1351441909804;
	Sun, 28 Oct 2012 09:31:49 -0700 (PDT)
Received: by 10.76.87.34 with HTTP; Sun, 28 Oct 2012 09:31:49 -0700 (PDT)
Date: Sun, 28 Oct 2012 10:31:49 -0600
Message-ID: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
Subject: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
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
X-List-Received-Date: Sun, 28 Oct 2012 16:31:56 -0000

As it was announced on 2.0 release, I attempted to compile/install
vanilla grub on a mini-pc, with 4.7 gcc...

I just used:

./configure --prefix=/usr --sysconfdir=/etc
make
sudo make install

After installing I removed old grub generated stuff, and ran:

sudo grub-install --boot-directory=/boot --target=mipsel-loongson
--recheck /dev/sda

That automatically generate a /boot/grub.elf image.  Then after
editing /etc/default/grub I ran:

sudo grub-mkconfig -o /boot/grub/grub.cfg

So far so good...  I already have as a /boot/boot.cfg menu entry, one
dedicated to use the grub elf image:

title   Boot with GNU GRUB2
        kernel  (wd0,0)/grub.elf
        args    console=tty no_auto_cmd

When rebooting, and selecting to use the grub.elf image, I get the
grub menu, and apparently it works, cause after the timeout expires it
selects the first grub menu entry, and everything works.  However a
bad thing is that the usb keyboard does not work on the grub menu.

I then tried to manually generate a grub.elf image by running:

sudo grub-mkimage -O mipsel-fuloong-elf -o /boot/grub.elf linux ata
usb_keyboard ohci part_msdos ext2 xfs part_gpt ls halt reboot usbms
usb gzio search lspci help ahci blocklist date elf pata configfile
echo

And the grub.elf generated got worse, cause not only I still didn't
get the usb keyboard to work, but the menu was not loaded, the only
thing available was the grub prompt, which is useless without
keyboard, :-)

I also tried:

sudo grub-mkimage -O mipsel-fuloong-elf -o /boot/grub.elf linux ata
usb_keyboard ohci part_msdos ext2 xfs part_gpt ls halt reboot usbms
gzio search lspci help ahci blocklist date elf pata configfile echo

But that didn't make any difference.

Then I said, well perhaps the latest bzr revision has some fix in it.
And I went through the slower procees of "./autogen.sh" prior to the
same configure, and make steps...

That didn't help either.  Teh automatically generated elf image works
but without usb keyboard support, and the manually generated one
doesn't work either as 2.0 didn't...

Any hints?

Thanks,

-- 
Javier.

