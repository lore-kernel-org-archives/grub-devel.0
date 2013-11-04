Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vd8gV-00027Z-UK
	for mharc-grub-devel@gnu.org; Sun, 03 Nov 2013 20:10:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34101)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1Vd8gQ-00026o-Qi
	for grub-devel@gnu.org; Sun, 03 Nov 2013 20:10:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1Vd8gL-0000OJ-S5
	for grub-devel@gnu.org; Sun, 03 Nov 2013 20:10:22 -0500
Received: from mail-vc0-x22b.google.com ([2607:f8b0:400c:c03::22b]:59417)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1Vd8gL-0000OE-N7
	for grub-devel@gnu.org; Sun, 03 Nov 2013 20:10:17 -0500
Received: by mail-vc0-f171.google.com with SMTP id ik5so4186219vcb.2
	for <grub-devel@gnu.org>; Sun, 03 Nov 2013 17:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=h7k+6d4VWkm3vgQCfHNps7gyjVi54Wc8VnDpc4TvG28=;
	b=ooiPjvHNUjoUvFD1tf+4TBNzgUsZt0KFf++qxrM742kR49QRPtuCr18Od08eBTBTc8
	51McbwAvbOuOLeqjooW4DDP17NHR2mP0Dr3LBsl/i01UmCbiEMIjVtCw6juVeGOKZ0qH
	uXh5a7qzsXd6GQYmvd2li4gQFS7laQygYvAUgpISPGhBf/Mhjbj1yT7EWKdh0I1ei6it
	pZCDRjHkpe1Lgh+P82f0TzCwkS0X8xJIz+Xbgy3BT/EwSywpdh/jNcRwGZmYjvsO6MUq
	qrKcqsPgBzFD9nnURTkIePlBTEK6gCTBn1JGDdCUBtXG1KSAoDQ4FuVdrPlwqnprSICZ
	VStg==
MIME-Version: 1.0
X-Received: by 10.220.174.200 with SMTP id u8mr9629955vcz.6.1383527417147;
	Sun, 03 Nov 2013 17:10:17 -0800 (PST)
Received: by 10.220.214.73 with HTTP; Sun, 3 Nov 2013 17:10:17 -0800 (PST)
In-Reply-To: <5274243E.3080101@gmail.com>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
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
	<526D7190.2090305@volny.cz> <526D9702.4060403@gmail.com>
	<52700009.1020903@volny.cz> <52741C88.8090803@volny.cz>
	<5274243E.3080101@gmail.com>
Date: Sun, 3 Nov 2013 19:10:17 -0600
Message-ID: <CALUrRGeai5wPs2rJb_bA6DRCPxrkGuwmGzCDm7H19Z=nbTHuZA@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::22b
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
X-List-Received-Date: Mon, 04 Nov 2013 01:10:25 -0000

On 11/1/13, Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =
wrote:
> On 01.11.2013 22:26, Ale=C5=A1 Nesrsta wrote:
>>
>>
>> Dne 29.10.2013 19:46, Vladimir '=CF=86-coder/phcoder' Serbinenko napsal(=
a):
>>> On 29.10.2013 19:35, Ale=C5=A1 Nesrsta wrote:
>>>> Only short note below...
>>>>
>>>> Dne 27.10.2013 23:43, Vladimir '=CF=86-coder/phcoder' Serbinenko napsa=
l(a):
>>>>> On 27.10.2013 21:03, Ale=C5=A1 Nesrsta wrote:
>>>>>>
>>>>>>
>>>>>> 2.
>>>>>> I don't see loading of OHCI module in debug output !
>>>>>> Do you really have this module included in your image?
>>>>> I have to second this: OHCI module if loaded and there is at least on=
e
>>>>> PCI device available it will show "pciid =3D %x" message.
>>>>> Can you modify grub_real_dprintf in misc.c to:
>>>>> if (!debug)
>>>>>     debug =3D "all";
>>>>>
>>>>> So we can be sure that the message wasn't simply lost due to late
>>>>> setting of debug variable.
>>>>
>>>>
>>>> AFAIK, dl.c module should display for each loaded module something lik=
e
>>>> this (when debug=3Dall as in Javier case):
>>>> "kern/dl.c:630: module name: ehci"
>>>> This is missing for OHCI module in debug output sent by Javier, even
>>>> grub.cfg command to load OHCI is present on the beginning of debug
>>>> output:
>>>> ...
>>>> script/lexer.c:321: token 288 text [insmod]
>>>>
>>>> script/script.c:50: malloc 0x8ff1d920
>>>>
>>>> script/script.c:50: malloc 0x8ff1d900
>>>>
>>>> script/script.c:163: arglist
>>>>
>>>> script/script.c:50: malloc 0x8ff1d8d0
>>>>
>>>> script/lexer.c:321: token 288 text [ohci]
>>>> ...
>>>>
>>>> I.e., from my point of view, it is sure that OHCI module was not loade=
d
>>>> - but there is no debug output which can explain why...
>>> It's possible that a module named ohci already loaded.
>> Hm. Originally I didn't believe it but you are right. Additionally, it
>> is probably the case of the second Javier dump - there is missing dl.c
>> message also for loading of EHCI module even it is working - so EHCI had
>> to be loaded before insmod command.
>>
>> Is it there some way how Javier can avoid it?
>> I.e., how to load USB drivers at the time when their debug output can be
>> captured - ? We need to see debug output of initialization of OHCI
>> controller and connected devices...
>>
> --disk-module=3Dpata to grub-install.
>> BR, Ales
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>

Hmm,

The following just fails:

% sudo grub-install --boot-directory=3D/boot --target=3Dmipsel-loongson
--modules=3D"ehci ohci usb_keyboard" --disk-module=3Dpata --recheck
/dev/sda
/usr/bin/grub-mkimage: error: cannot open
`grub-core/kern/disk.c:196:.mod': No such file or directory.

I just compiled/installed grub from git checksum
323de05ba27594861c75eec0b39cb01049a023c9.

I suppose I better wait, so that I can provide the right output dump.

Thanks,

--=20
Javier.

