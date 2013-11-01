Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VcMkq-0003ri-C3
	for mharc-grub-devel@gnu.org; Fri, 01 Nov 2013 17:59:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34362)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VcMkj-0003rF-Te
	for grub-devel@gnu.org; Fri, 01 Nov 2013 17:59:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VcMkd-000549-MB
	for grub-devel@gnu.org; Fri, 01 Nov 2013 17:59:37 -0400
Received: from mail-ee0-x22b.google.com ([2a00:1450:4013:c00::22b]:54032)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VcMkd-000542-BF
	for grub-devel@gnu.org; Fri, 01 Nov 2013 17:59:31 -0400
Received: by mail-ee0-f43.google.com with SMTP id b47so40248eek.16
	for <grub-devel@gnu.org>; Fri, 01 Nov 2013 14:59:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=ZR8TaPEQKhp8HREGABm4cQ1quorv3uV8JfPHLXd5PV0=;
	b=SvX03pG735RSpJMfQmQ1SjCFBWuVqLlbR5olyhgwFyKpY75+5pT8BfUoX1DvUC7krB
	/xJj8gufVfvVqD3nazji65FWEOI78Qj28GObQoZN7FmHH2z06gPyzIpfrlp5OhMIIxim
	1Daqwqnb3WnGIkoJOBBK1mthqaNU8X+rXTD7AhelZ6S+fiqAoEXwJRqHlakSJTXedSBy
	1VDe2L0wdez4FERPXVilNH+70WwJzD7CzoQ70WkiNNpkHaNIZxLGJi5C78KYXr4P6QYT
	5V+7gTtdhxgRlvJ+UPtjFHYSbgu3FVua1zv8ZFRV3Q3ivLwZz6BFa5Aq84rC7wRpsFB/
	/foA==
X-Received: by 10.14.37.4 with SMTP id x4mr5119453eea.16.1383343169889;
	Fri, 01 Nov 2013 14:59:29 -0700 (PDT)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id z12sm12694940eev.6.2013.11.01.14.59.28
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 01 Nov 2013 14:59:28 -0700 (PDT)
Message-ID: <5274243E.3080101@gmail.com>
Date: Fri, 01 Nov 2013 22:59:26 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>	<51EBFE3F.2020509@volny.cz>	<CALUrRGfOaz=kOjmshpWqr3PJwFcrB5aB37Ewa426RtbsgjrOgw@mail.gmail.com>	<754db81ef5b348866aa9285809d3889d@mail.volny.cz>	<51F2960A.6030805@volny.cz>	<CALUrRGfQ4LEuSRGmotvT6odFwy7nh+WkDXjSDzFmPEtqJWjYJA@mail.gmail.com>	<51F2AE5E.5070700@gmail.com>	<CALUrRGchN_chd5L_A0BVHyZ7e3LJ0gv7tqry0q8yFeKffZVyDQ@mail.gmail.com>	<51F522F1.1030507@volny.cz>	<51F524DE.4040903@volny.cz>	<CALUrRGeS7zMGhz6A_SRrv0YLo5gvwoaPZngoKGn69Puu5a6kbw@mail.gmail.com>	<5238AD0C.60608@gmail.com>	<CALUrRGeduz4CEZmCq-oQRVp=u+6uRNP2UqZOQuVjxLe0FKWG=A@mail.gmail.com>	<CALUrRGeXHE7pCAtdEc0vR1KD0DLR2b_yfbKhFLF3DBuD4tRJ3g@mail.gmail.com>	<526D5531.7030601@gmail.com>	<CALUrRGcXHm+S9cFxGc+kUYYZaKEobJBWjCVAEB_S-KfntS6vLw@mail.gmail.com>	<526D7190.2090305@volny.cz>	<526D9702.4060403@gmail.com>
	<52700009.1020903@volny.cz> <5270026F.7000503@gmail.co m>
	<52741C88.8090803@volny.cz>
In-Reply-To: <52741C88.8090803@volny.cz>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2QJCPOHMKSTQBBPVXRGMX"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22b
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
X-List-Received-Date: Fri, 01 Nov 2013 21:59:43 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2QJCPOHMKSTQBBPVXRGMX
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01.11.2013 22:26, Ale=C5=A1 Nesrsta wrote:
>=20
>=20
> Dne 29.10.2013 19:46, Vladimir '=CF=86-coder/phcoder' Serbinenko napsal=
(a):
>> On 29.10.2013 19:35, Ale=C5=A1 Nesrsta wrote:
>>> Only short note below...
>>>
>>> Dne 27.10.2013 23:43, Vladimir '=CF=86-coder/phcoder' Serbinenko naps=
al(a):
>>>> On 27.10.2013 21:03, Ale=C5=A1 Nesrsta wrote:
>>>>>
>>>>>
>>>>> 2.
>>>>> I don't see loading of OHCI module in debug output !
>>>>> Do you really have this module included in your image?
>>>> I have to second this: OHCI module if loaded and there is at least o=
ne
>>>> PCI device available it will show "pciid =3D %x" message.
>>>> Can you modify grub_real_dprintf in misc.c to:
>>>> if (!debug)
>>>>     debug =3D "all";
>>>>
>>>> So we can be sure that the message wasn't simply lost due to late
>>>> setting of debug variable.
>>>
>>>
>>> AFAIK, dl.c module should display for each loaded module something li=
ke
>>> this (when debug=3Dall as in Javier case):
>>> "kern/dl.c:630: module name: ehci"
>>> This is missing for OHCI module in debug output sent by Javier, even
>>> grub.cfg command to load OHCI is present on the beginning of debug
>>> output:
>>> ...
>>> script/lexer.c:321: token 288 text [insmod]
>>>
>>> script/script.c:50: malloc 0x8ff1d920
>>>
>>> script/script.c:50: malloc 0x8ff1d900
>>>
>>> script/script.c:163: arglist
>>>
>>> script/script.c:50: malloc 0x8ff1d8d0
>>>
>>> script/lexer.c:321: token 288 text [ohci]
>>> ...
>>>
>>> I.e., from my point of view, it is sure that OHCI module was not load=
ed
>>> - but there is no debug output which can explain why...
>> It's possible that a module named ohci already loaded.
> Hm. Originally I didn't believe it but you are right. Additionally, it
> is probably the case of the second Javier dump - there is missing dl.c
> message also for loading of EHCI module even it is working - so EHCI ha=
d
> to be loaded before insmod command.
>=20
> Is it there some way how Javier can avoid it?
> I.e., how to load USB drivers at the time when their debug output can b=
e
> captured - ? We need to see debug output of initialization of OHCI
> controller and connected devices...
>=20
--disk-module=3Dpata to grub-install.
> BR, Ales
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



------enig2QJCPOHMKSTQBBPVXRGMX
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ0JD4ACgkQNak7dOguQgnncwEAnECubsHdG4Xx2RuuwFq7Py7i
rvlUpphNriltvndGApwBAIjjbYNOqO8otz7DXEDL2Fmhio5mAVxmY9lizyy02fwr
=+hi9
-----END PGP SIGNATURE-----

------enig2QJCPOHMKSTQBBPVXRGMX--

