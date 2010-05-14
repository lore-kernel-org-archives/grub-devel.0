Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OCqdv-0008GU-4q
	for mharc-grub-devel@gnu.org; Fri, 14 May 2010 04:53:15 -0400
Received: from [140.186.70.92] (port=37530 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OCqdq-0008EJ-92
	for grub-devel@gnu.org; Fri, 14 May 2010 04:53:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OCqdk-0006Qt-0l
	for grub-devel@gnu.org; Fri, 14 May 2010 04:53:09 -0400
Received: from fg-out-1718.google.com ([72.14.220.155]:21492)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OCqdh-0006QM-Pi
	for grub-devel@gnu.org; Fri, 14 May 2010 04:53:03 -0400
Received: by fg-out-1718.google.com with SMTP id e12so1229192fga.12
	for <grub-devel@gnu.org>; Fri, 14 May 2010 01:53:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=pEzafslldU2fgAwByER9ronaZzYtE3nUrbSrLTfvxWE=;
	b=vybV2Eyc0RBLOphc9t1qO3GWNtK39ylbv8brXyR3Sokw4QSieBXrvMOxjNTfjKYzMN
	M8I00DsBMX/HnSMmFYve1R+D3ZUkoPsiqiVSyA70mi0CDpJ++qBnAA0itLiWN2dojyxh
	mShQZi6N2XILZyL+Aq6zmGLT/FCXAPY007aMs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=KTcCm7ZVvxa+uNuynoq5Dv0+Jnp1uScuksMb/QjE+baq/tLff4vUU68ti2fkc80MfH
	b2IyQMYaWtcXtHKFWQ3KwkaEfLokIQRZEHp4Rh1PSVlFwLK1Tz4jg+shVtIJxMxNVLVD
	SggarDi8NqSsiHmEj08dgnrr4mELK95mDrBq8=
Received: by 10.86.126.33 with SMTP id y33mr2258375fgc.51.1273827180249;
	Fri, 14 May 2010 01:53:00 -0700 (PDT)
Received: from debian.bg45.phnet (nw-public-dock-84-dhcp.ethz.ch
	[82.130.78.84])
	by mx.google.com with ESMTPS id 12sm3015178fks.20.2010.05.14.01.52.58
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 14 May 2010 01:52:59 -0700 (PDT)
Message-ID: <4BED0F63.6030307@gmail.com>
Date: Fri, 14 May 2010 10:52:51 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTim5RckpAPdymRh9PzvIeETpJv_-Xs2JoNAv9KYt@mail.gmail.com>
	<4BEC9A20.7030501@gmail.com>
	<AANLkTinP8l363y8zESL8otSu3vdEb5xFfeih0SpWgvvf@mail.gmail.com>
In-Reply-To: <AANLkTinP8l363y8zESL8otSu3vdEb5xFfeih0SpWgvvf@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig360CE0BACBF1346C41BAB862"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: RTL Languages support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 14 May 2010 08:53:11 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig360CE0BACBF1346C41BAB862
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Yaron Shahrabani wrote:
>
>     Be sure to use gfxterm (insmod vbe; loadfont /unifont.pf2) because =
VGA
>     doesn't support any non-ASCII characters.
>
This should have been insmod vbe; loadfont /unifont.pf2; terminal_output
gfxterm
> I got into some building problems
> I installed flex and bison becuase I didn't have them and tried to
> build using "make"
> I got the following error:
> make: *** No rule to make target `grub_script.tab.h', needed by
> `all-local'.  Stop.
I've just successfully compiled it. Procedure is:
Cleaning:
bzr clean-tree --ignored
bzr clean-tree
Building:
=2E/autogen.sh
=2E/configure
make

Installing:
sudo make install
sudo grub-install /dev/sda

Be sure to have a LiveCD under the hand when booting experimental grub.
If it still fails can you tell your autotools versions and post complete
build log?
> There were some warning before but I guess they weren't so critical
> Do you have any idea what I should do next?
> I branched the 1603 revision from savannah
> =20
>
>     http://lists.gnu.org/archive/html/grub-devel/2010-01/msg00092.html
>
>     >
>     > If nobody is familiar with that issue I will need some help with
>     > checking this out myself, what should I do?
>     >
>
>     > Kind regards,
>     > Yaron Shahrabani
>     >
>     -------------------------------------------------------------------=
-----
>     >
>     > _______________________________________________
>     > Grub-devel mailing list
>     > Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     > http://lists.gnu.org/mailman/listinfo/grub-devel
>     >
>
>
>     --
>     Regards
>     Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
>     _______________________________________________
>     Grub-devel mailing list
>     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig360CE0BACBF1346C41BAB862
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvtD2kACgkQNak7dOguQgl33wD9ECtXsDfM3Po5zTTvBbv+x28I
Y8t6RslyCdwnOEfHUl8A/339nBQu3CADOsYuN/YCaURy5onzyc7LHrHRc25XxrBp
=48Zf
-----END PGP SIGNATURE-----

--------------enig360CE0BACBF1346C41BAB862--

