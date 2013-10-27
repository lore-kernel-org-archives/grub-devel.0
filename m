Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VaWno-00077h-7I
	for mharc-grub-devel@gnu.org; Sun, 27 Oct 2013 16:19:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36515)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VaWnl-000777-9J
	for grub-devel@gnu.org; Sun, 27 Oct 2013 16:19:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VaWnk-0005nq-3d
	for grub-devel@gnu.org; Sun, 27 Oct 2013 16:19:09 -0400
Received: from mail-vb0-x22c.google.com ([2607:f8b0:400c:c02::22c]:62597)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VaWnj-0005nm-Tz
	for grub-devel@gnu.org; Sun, 27 Oct 2013 16:19:08 -0400
Received: by mail-vb0-f44.google.com with SMTP id 11so4092747vbe.17
	for <grub-devel@gnu.org>; Sun, 27 Oct 2013 13:19:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=I+taScwwByoMzlPyyIN6DR5+eV6w6VNCX/7LXIzz2lg=;
	b=lWRK8Tzv0VrfgH877gZh0pb9TYWM2oZlkE/W/9aRxXvUgmduehmZ+ELQCvMSptl4Gx
	8haqyWsyi8aZ4mMvbpdKRTLiZeqFy+ziVZ612yHc4JvTCxkpT3G8TlzRPMW4tfgWXM44
	TH7ZT8nO9xBAm0sPQR3vVVTINFa4ZVqe32fLgwHxfqAYbk8uPS5ycJ688Hy8zBJNnbL6
	g2hx8MkTKTljZIzB44oEtrRjypC82XkBkj6RIsmTSX1sv/2+2zxUa/XasNwTbwgtP+AK
	eiJkYPQed1/R7mMquSpL343BHHvgk2mj3UzVNgqZAXQjOmXIa1WJOCOT0xIJWsUiTWws
	Qpdw==
MIME-Version: 1.0
X-Received: by 10.58.168.205 with SMTP id zy13mr10924844veb.19.1382905147475; 
	Sun, 27 Oct 2013 13:19:07 -0700 (PDT)
Received: by 10.221.57.200 with HTTP; Sun, 27 Oct 2013 13:19:07 -0700 (PDT)
In-Reply-To: <526D7190.2090305@volny.cz>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<CALUrRGcBdVTyi6Ppo2sOsE8kCAVCNiHNABqrS5SewBqr6uTBBg@mail.gmail.com>
	<51EB078D.3070303@volny.cz>
	<CALUrRGeeL2VCjZW+oPBjA3KKzoBHp2LKNpm55rxOU-y2tfDG4Q@mail.gmail.com>
	<51EBFE3F.2020509@volny.cz>
	<CALUrRGfOaz=kOjmshpWqr3PJwFcrB5aB37Ewa426RtbsgjrOgw@mail.gmail.com>
	<754db81ef5b348866aa9285809d3889d@mail.volny.cz>
	<51F2960A.6030805@volny.cz>
	<CALUrRGfQ4LEuSRGmotvT6odFwy7nh+WkDXjSDzFmPEtqJWjYJA@mail.gmail.com>
	<51F2AE5E.5070700@gmail.com>
	<CALUrRGchN_chd5L_A0BVHyZ7e3LJ0gv7tqry0q8yFeKffZVyDQ@mail.gmail.com>
	<51F522F1.1030507@volny.cz> <51F524DE.4040903@volny.cz>
	<CALUrRGeS7zMGhz6A_SRrv0YLo5gvwoaPZngoKGn69Puu5a6kbw@mail.gmail.com>
	<5238AD0C.60608@gmail.com>
	<CALUrRGeduz4CEZmCq-oQRVp=u+6uRNP2UqZOQuVjxLe0FKWG=A@mail.gmail.com>
	<CALUrRGeXHE7pCAtdEc0vR1KD0DLR2b_yfbKhFLF3DBuD4tRJ3g@mail.gmail.com>
	<526D5531.7030601@gmail.com>
	<CALUrRGcXHm+S9cFxGc+kUYYZaKEobJBWjCVAEB_S-KfntS6vLw@mail.gmail.com>
	<526D7190.2090305@volny.cz>
Date: Sun, 27 Oct 2013 14:19:07 -0600
Message-ID: <CALUrRGe7z6VZR2Y3oGKEpcUa=oh-8+LRmBJ9U-NpK-CrJEdTWw@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c02::22c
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
X-List-Received-Date: Sun, 27 Oct 2013 20:19:10 -0000

On Sun, Oct 27, 2013 at 2:03 PM, Ale=C5=A1 Nesrsta <starous@volny.cz> wrote=
:
> Dne 27.10.2013 19:33, Javier Vasquez napsal(a):
>
>> OK, I'll re-dump removing such call, :-)
>
> Hi Javier,
>
> maybe it is not necessary - at least with your current configuration.
> Why:
>
> 1.
> This:
>
> "...
> bus/usb/ehci.c:1772: detect_dev: EHCI STATUS: 0000c004
>
> bus/usb/ehci.c:1774: detect_dev: iobase=3D0xb4073010, port=3D0, status=3D=
0x1403
>
> bus/usb/ehci.c:1772: detect_dev: EHCI STATUS: 0000c004
>
> bus/usb/ehci.c:1774: detect_dev: iobase=3D0xb4073010, port=3D1, status=3D=
0x1403
> ..."
>
> does mean:
>
> On EHCI ports 0 and 1 are connected Low speed devices.
> EHCI cannot handle Low and Full speed devices on root ports (by design) -=
 it
> have to be done by companion controller(s), i.e. by OHCI or UHCI (or via
> USB2 hub...).
> In your case it should be OHCI.
>
>
> 2.
> I don't see loading of OHCI module in debug output !
> Do you really have this module included in your image?
>
>
> I recommend to check and regenerate your GRUB image to be able to load OH=
CI
> module.
> And possibly change order of loading of USB modules - load EHCI as first =
and
> OHCI as second module. (It is not critical but little bit more effective.=
)
>
> Then try if USB keyboard will work. If not, send new full debug output.
>
> BR,
> Ales


Well, going back to some old e-mails I sent, I'm using the ELF image
generated by grub-install, since when generating it by hand with
grub-mkimage it doesn't even offer the menu, and it does offer the
prompt, but still with NO keyboard.

On the other hand, I believe as part of prior experiments I've already
tried loading ohci after ehci, and that didn't make any difference...

Can you please make a suggestion on how to generate the ELF image?
Notice I included ohci on the prior mkimage attempts, and that didn't
make the keyboard work...

Quoting past e-mail:

+++++++++
I just used:

./configure --prefix=3D/usr --sysconfdir=3D/etc
make
sudo make install

After installing I removed old grub generated stuff, and ran:

sudo grub-install --boot-directory=3D/boot --target=3Dmipsel-loongson
--recheck /dev/sda

That automatically generate a /boot/grub.elf image.  Then after
editing /etc/default/grub I ran:

sudo grub-mkconfig -o /boot/grub/grub.cfg

So far so good...  I already have as a /boot/boot.cfg menu entry, one
dedicated to use the grub elf image:

title   Boot with GNU GRUB2
        kernel  (wd0,0)/grub.elf
        args    console=3Dtty no_auto_cmd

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
+++++++++

Thanks,

--=20
Javier.

