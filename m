Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VaYnS-0002be-Hr
	for mharc-grub-devel@gnu.org; Sun, 27 Oct 2013 18:26:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51703)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VaYnQ-0002aj-6P
	for grub-devel@gnu.org; Sun, 27 Oct 2013 18:26:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VaYnP-0002v4-93
	for grub-devel@gnu.org; Sun, 27 Oct 2013 18:26:55 -0400
Received: from mail-vb0-x22a.google.com ([2607:f8b0:400c:c02::22a]:39246)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VaYnP-0002ux-47
	for grub-devel@gnu.org; Sun, 27 Oct 2013 18:26:55 -0400
Received: by mail-vb0-f42.google.com with SMTP id p14so2735958vbm.1
	for <grub-devel@gnu.org>; Sun, 27 Oct 2013 15:26:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=hdHVuCtUF54QH21bjMEg39iBx9IBr4QKA5yh3EouYks=;
	b=OKKNi5H/Ly1WnbtRUBpYV3MGGzcgQZggo+tz2qi3iW9+hofhNfvan5YCEdcPd3xPEH
	zI5/hnvgT8eprwDXpuLRAQNuyZp0N3lv5i242jmSqerYAPuSd4b3J/8gQ8CEfmLJsJEv
	0uWp/NGePYoVGC/82hb/Yf41nweQM/w5ShKbMmD3K+z6VTZnQ8eJp/qnQHoJ/IOnwMDr
	pFSp6EICD5x2KhOx7RlZ9SSSpdsQw1KO0G4pL3zcoBqoGD02ZvMzrfm00zvF2QAKgtfj
	ilZ9n1OICm1P61UvMsSWTo7qiT+/cHUuYbcaDrNbNxYX4MJKehcdZ80DDScnK2IuBbFL
	75iA==
MIME-Version: 1.0
X-Received: by 10.58.144.168 with SMTP id sn8mr42682veb.33.1382912814631; Sun,
	27 Oct 2013 15:26:54 -0700 (PDT)
Received: by 10.221.57.200 with HTTP; Sun, 27 Oct 2013 15:26:54 -0700 (PDT)
In-Reply-To: <CALUrRGc6wzDPph-fW1qnyEx+qJoJ0oRLRL1eZnzCudNQAnw2uQ@mail.gmail.com>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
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
	<CALUrRGe7z6VZR2Y3oGKEpcUa=oh-8+LRmBJ9U-NpK-CrJEdTWw@mail.gmail.com>
	<526D8DED.9040109@gmail.com>
	<CALUrRGc6wzDPph-fW1qnyEx+qJoJ0oRLRL1eZnzCudNQAnw2uQ@mail.gmail.com>
Date: Sun, 27 Oct 2013 16:26:54 -0600
Message-ID: <CALUrRGe5UHp1GAbM7As+fJ8oq2G7LgbQ4Eo=uWKptdO31VBDYg@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c02::22a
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
X-List-Received-Date: Sun, 27 Oct 2013 22:26:57 -0000

On Sun, Oct 27, 2013 at 4:18 PM, Javier Vasquez <j.e.vasquez.v@gmail.com> wrote:
>>> ...
>>> sudo grub-install --boot-directory=/boot --target=mipsel-loongson
>>> --recheck /dev/sda
>>>
>> Add --modules="ehci ohci usb_keyboard"
>>>
>>> ...
>
> OK, I'll do it, however, please notice that without that, the image is
> already including ohci, and that my manual attempt also included it,
> as well as usb_keyboard, :-)
>
> I "echoed" what gets executed finally, by modifying grub-install, and it's:
>
> ++++++++++++
> /usr/bin/grub-mkimage -c /boot/grub/mipsel-loongson/load.cfg -d
> /usr/lib/grub/mipsel-loongson -O mipsel-loongson-elf
> --output=/boot/grub/mipsel-loongson/core.elf --prefix=/grub pata ahci
> ohci usbms ext2 part_msdos search_fs_uuid
> ++++++++++++
>
> Notice all those modules, except by search_fs_uuid, are included in
> the prior manual attempts also, and instead of that one, "search" was
> included instead.
>
> I'll let you know soon, :-)


Not a surprise to me, but it didn't work :-(

I'll generate dump...


-- 
Javier.

