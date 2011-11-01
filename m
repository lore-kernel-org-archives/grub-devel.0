Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RLKFW-00070W-8W
	for mharc-grub-devel@gnu.org; Tue, 01 Nov 2011 15:43:54 -0400
Received: from eggs.gnu.org ([140.186.70.92]:48827)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RLKFT-0006zd-FU
	for grub-devel@gnu.org; Tue, 01 Nov 2011 15:43:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RLKFQ-0004un-Sz
	for grub-devel@gnu.org; Tue, 01 Nov 2011 15:43:51 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:34995)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RLKFQ-0004tS-Mn
	for grub-devel@gnu.org; Tue, 01 Nov 2011 15:43:48 -0400
Received: by wyg24 with SMTP id 24so2649175wyg.0
	for <grub-devel@gnu.org>; Tue, 01 Nov 2011 12:43:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=zxyVSNq+AQWwp9NRRVfBZc+lwgKRg1fkWPfVqUq7yWI=;
	b=EkSrJ2o4nLqLYMotpOZ0xx4ZXVr4keZ7txqBqCj5QZ2rY6+tpxfOm2vRbH0ml2SyPX
	qaIEblLpxdC01WGUDX8VfffxLubbpRnvODl+xLC2+2GOU00bpaIWh+oSxlPCR2HI780n
	aGE80iw97YjyuR20RZvY605WtGK3Duhlo32Lw=
Received: by 10.227.209.69 with SMTP id gf5mr1244310wbb.13.1320176626738;
	Tue, 01 Nov 2011 12:43:46 -0700 (PDT)
Received: from debian.x201.phnet (gprs37.swisscom-mobile.ch. [193.247.250.37])
	by mx.google.com with ESMTPS id fi11sm31907wbb.9.2011.11.01.12.43.44
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 01 Nov 2011 12:43:45 -0700 (PDT)
Message-ID: <4EB04BEE.8080500@gmail.com>
Date: Tue, 01 Nov 2011 20:43:42 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111005 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: porting info
References: <15425.439.683-28710-676871465-1319806058@seznam.cz>
In-Reply-To: <15425.439.683-28710-676871465-1319806058@seznam.cz>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig0EE0109C26C9784EAC56700D"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Tue, 01 Nov 2011 19:43:52 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig0EE0109C26C9784EAC56700D
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 28.10.2011 14:47, Dominik T=C3=A1borsk=C3=BD wrote:
> Hi,
>
> I am considering porting Grub2 to HelenOS system, which does not prefer=
 any standard API and instead has its own.
>
> On the IRC channel a guy told me I need to port just grub-probe and gru=
b-setup (please correct me if wrong). I am looking for some information, =
overview or something that would help me understand how things work insid=
e GRUB2.
>
> Primarily I'd like to know what should be ported (files and stuff) and =
a bit of guidance (like "don't try to fix that [...]").
>
> Any help would be much appreciated.
>
BTW I've just checked. GRUB2 is able to load HelenOS just fine (I used
legacy_configfile). So porting is limited to compiling it under HelenOS.
bdsh is obviously not enough to hold our build system or scripts. For
the required dependencies see INSTALL. In case of more questions you can
ask here.
> Thanks in advance
>
> Dominik
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig0EE0109C26C9784EAC56700D
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk6wS+4ACgkQNak7dOguQgnQ/wD+LYNuTcDiCuuvXM/MNESvXC0i
M3IgWgIIRulG2WIhRlYA/jR4+ZJW18XZAPuQL2bYwnCu8pa09n9Oh1qgvGYey0b4
=k2Zy
-----END PGP SIGNATURE-----

--------------enig0EE0109C26C9784EAC56700D--

