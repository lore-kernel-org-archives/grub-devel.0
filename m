Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VM0vq-0001mJ-8Q
	for mharc-grub-devel@gnu.org; Tue, 17 Sep 2013 15:27:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50445)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VM0vf-0001iv-TV
	for grub-devel@gnu.org; Tue, 17 Sep 2013 15:27:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VM0vX-00033C-Gg
	for grub-devel@gnu.org; Tue, 17 Sep 2013 15:27:19 -0400
Received: from mail-ee0-x232.google.com ([2a00:1450:4013:c00::232]:60269)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VM0vX-00030j-9q
	for grub-devel@gnu.org; Tue, 17 Sep 2013 15:27:11 -0400
Received: by mail-ee0-f50.google.com with SMTP id d51so2939170eek.23
	for <grub-devel@gnu.org>; Tue, 17 Sep 2013 12:27:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=/8GEBmQNtjkURo8nJHr5G641NX81/bFqpZArEg+QmVM=;
	b=hP6XTdCCt5luVzDd1ON6zLOGAenOmmn8AgZcSaPsrZZofvF92bq/W5v0X2B8lluDxE
	WIoxI2NC2GoQ584tAx2WH1uxc11FjDjeLGu78hNGxTXt8XeLxRIfk2ScxNenLBmxqfsd
	uOXC+SztN8/wzWQJPMBUptDgjTf9SWEtCacNr2GQ/n4wSuwfyF6omNHUTsidmmjhKx7q
	4PD7PpMnZhRyj9nd7qyhqbOvZK3poE3rn3p/UnkM/nsn9xg/BqE+2KcccstAQjuteoIi
	mWWBCsuNxDPZVocG+709RZ8vztRDd2CGHc4RI/pWNunDuDOrAlmo0kJK5meidCmduSL/
	S/7g==
X-Received: by 10.14.204.195 with SMTP id h43mr2907238eeo.111.1379446030082;
	Tue, 17 Sep 2013 12:27:10 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id b45sm53607836eef.4.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 17 Sep 2013 12:27:09 -0700 (PDT)
Message-ID: <5238AD0C.60608@gmail.com>
Date: Tue, 17 Sep 2013 21:27:08 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<1351628069.2535.33.camel@king.jenpiliny.cz>
	<CALUrRGcU=ou9DnYMcaxnHjWLGgxMHBBPZbFhwiTut8-4mFeEjQ@mail.gmail.com>
	<51E00C7F.6080700@gmail.com> <51E45E19.6080401@volny.cz>
	<51E59E32.4080608@volny.cz> <51E59EFE.6080301@volny.cz>
	<51E81366.10804@volny.cz>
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
In-Reply-To: <CALUrRGeS7zMGhz6A_SRrv0YLo5gvwoaPZngoKGn69Puu5a6kbw@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2PEMCXTNRVJQBKBTRSXDW"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::232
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
X-List-Received-Date: Tue, 17 Sep 2013 19:27:28 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2PEMCXTNRVJQBKBTRSXDW
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 17.09.2013 19:24, Javier Vasquez wrote:
> # stty -F /dev/ttyUSB0 9600 -echo
> # cat /dev/ttyUSB0 > ttyUSB0.txt
It's 115200 not 9600


------enig2PEMCXTNRVJQBKBTRSXDW
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlI4rQwACgkQNak7dOguQglK/QEAubPno9VPxlrrRu1rJe1eH8a4
VnHINYvQBHQoN++mIUoBALgxup1to4Wr1M0roOkUw+C85nvHL/1cX/uUsOwrc5jc
=AyrG
-----END PGP SIGNATURE-----

------enig2PEMCXTNRVJQBKBTRSXDW--

