Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VaUfm-0007KW-LV
	for mharc-grub-devel@gnu.org; Sun, 27 Oct 2013 14:02:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46248)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VaUfd-0007IS-8S
	for grub-devel@gnu.org; Sun, 27 Oct 2013 14:02:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VaUfT-0005jQ-F5
	for grub-devel@gnu.org; Sun, 27 Oct 2013 14:02:37 -0400
Received: from mail-ea0-x22b.google.com ([2a00:1450:4013:c01::22b]:34603)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VaUfT-0005jM-8Q
	for grub-devel@gnu.org; Sun, 27 Oct 2013 14:02:27 -0400
Received: by mail-ea0-f171.google.com with SMTP id h10so119836eak.2
	for <grub-devel@gnu.org>; Sun, 27 Oct 2013 11:02:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=VYSg18uRaQ9KIbME74GylJGvAGrLYBkZbagYeCRLIdE=;
	b=yLI5QnuSvEwY8gfZ9+eMegxCqsHueHDacM3/KGunYyFTi7wCZ2bBIDLf4KouBJRCfg
	bCYYqPZ2NspLQYx1CXo/3o73RbzumRa0JkHFUcWkq+V15vJfs4Ab4d1UlmGin+9ive9N
	05PAlzgi5Qe8O3esdlUzbWIVyR7yINVIC0S8IXPz5gKedAaSDpodFSmjsZC6ntJGzZPP
	hAOqEfVKVyAE1XiCgao2+ixIm2eUvXzVkUHXHPvEiY60CQUdmwsQtu9fJzQkFlRiG/rH
	rRI2ZYqnkVCo1qV6QPvTnIj6WVoXkbhpupdiZzsnT8LMR5qL3PCp/ztSQ+j63VS4TL+i
	seDQ==
X-Received: by 10.14.5.3 with SMTP id 3mr8436eek.49.1382896946202;
	Sun, 27 Oct 2013 11:02:26 -0700 (PDT)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id m54sm46845636eex.2.2013.10.27.11.02.25
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 27 Oct 2013 11:02:25 -0700 (PDT)
Message-ID: <526D5531.7030601@gmail.com>
Date: Sun, 27 Oct 2013 19:02:25 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<51E45E19.6080401@volny.cz> <51E59E32.4080608@volny.cz>
	<51E59EFE.6080301@volny.cz> <51E81366.10804@volny.cz>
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
In-Reply-To: <CALUrRGeXHE7pCAtdEc0vR1KD0DLR2b_yfbKhFLF3DBuD4tRJ3g@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2VBHMMEMBIJGRGUHGNOGE"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22b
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
X-List-Received-Date: Sun, 27 Oct 2013 18:02:45 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2VBHMMEMBIJGRGUHGNOGE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 27.10.2013 18:54, Javier Vasquez wrote:
> On Tue, Sep 17, 2013 at 2:33 PM, Javier Vasquez <j.e.vasquez.v@gmail.co=
m> wrote:
>> On Tue, Sep 17, 2013 at 1:27 PM, Vladimir '=CF=86-coder/phcoder' Serbi=
nenko
>> <phcoder@gmail.com> wrote:
>>> On 17.09.2013 19:24, Javier Vasquez wrote:
>>>> # stty -F /dev/ttyUSB0 9600 -echo
>>>> # cat /dev/ttyUSB0 > ttyUSB0.txt
>>> It's 115200 not 9600
>>
>> My mistake, the adapter is not a null modem.
>>
>> It'll take me more time then, :-(
>=20
> OK, null modem working now, :-)
>=20
> Is there a limit of how much dump can be sent?
>=20
> In the file where I'm redirecting what comes from ttyUSB0, at some
> point I don't get any additional dump, while the mini-pc went ahead
> way further till hanging at:
>=20
> kern/dsik.c:326:  Closing 'ata0'.
>=20
> Attached goes the file till the point nothing else got captured.  BTW,
> it's not disk space, caus ethe disk is far from full.
>=20
It's because your grub.cfg tells grub to switch to gfxterm.


------enig2VBHMMEMBIJGRGUHGNOGE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJtVTEACgkQNak7dOguQgmh2AD/WqWyFvTSmL2MfyWaLnOTFxnB
uFuZGf0lrTOwb47Ho2cA/3xW/+4X/u12CZoxzUbjhDtuk69rAwH84hk2y50YmFQ3
=Dtx0
-----END PGP SIGNATURE-----

------enig2VBHMMEMBIJGRGUHGNOGE--

