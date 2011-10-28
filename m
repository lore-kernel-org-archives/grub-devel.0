Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RJmmp-0004rA-BT
	for mharc-grub-devel@gnu.org; Fri, 28 Oct 2011 09:47:55 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33836)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RJmmn-0004r4-Dn
	for grub-devel@gnu.org; Fri, 28 Oct 2011 09:47:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RJmmm-0000ID-1w
	for grub-devel@gnu.org; Fri, 28 Oct 2011 09:47:53 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:47144)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RJmml-0000Hp-Tl
	for grub-devel@gnu.org; Fri, 28 Oct 2011 09:47:52 -0400
Received: by wwf27 with SMTP id 27so4468361wwf.30
	for <grub-devel@gnu.org>; Fri, 28 Oct 2011 06:47:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=VLh958pwYmK8INeztTHxEHAncuJ9dho4xheJvcYvtlg=;
	b=m0zgxARC2gWEUfaWYr8WnSPITL9qQLJpqwMO3cH5P7jnA3JRHXPCBYB3HG2QScoDS2
	+pjLQi60Pls4ZR6BpEMZMvG6OCD4rFmYXrWQGRoWYD6adcod0WJl8Ji4jWKdO2evitph
	v5QO00uIP5DtGyx0GCXoBa/XkcKpgqsfQ6hUQ=
Received: by 10.227.206.146 with SMTP id fu18mr3972007wbb.7.1319809670070;
	Fri, 28 Oct 2011 06:47:50 -0700 (PDT)
Received: from debian.x201.phnet (gprs09.swisscom-mobile.ch. [193.247.250.9])
	by mx.google.com with ESMTPS id
	b6sm15627214wbo.20.2011.10.28.06.47.47
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 28 Oct 2011 06:47:48 -0700 (PDT)
Message-ID: <4EAAB281.3030703@gmail.com>
Date: Fri, 28 Oct 2011 15:47:45 +0200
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
	boundary="------------enig1EEFB6350DEA4ECC0E826747"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Fri, 28 Oct 2011 13:47:54 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig1EEFB6350DEA4ECC0E826747
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 28.10.2011 14:47, Dominik T=C3=A1borsk=C3=BD wrote:
> Hi,
>
> I am considering porting Grub2 to HelenOS system, which does not prefer=
 any standard API and instead has its own.
>
If it has a minimum of POSIX compatibility (mainly ability to run shell)
then probably the needed changes are limited to getroot.c and
hostdisk.c. Some additional features may need more changes.
> On the IRC channel a guy told me I need to port just grub-probe and gru=
b-setup (please correct me if wrong). I am looking for some information, =
overview or something that would help me understand how things work insid=
e GRUB2.

> Primarily I'd like to know what should be ported (files and stuff) and =
a bit of guidance (like "don't try to fix that [...]").
>
Basically just try to compile it and see how it fails.
> Any help would be much appreciated.
>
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



--------------enig1EEFB6350DEA4ECC0E826747
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk6qsoIACgkQNak7dOguQgn+GQEAsFO1WTJ+3MD6vxX6wBctcTR0
Vo5qWvGEf869gZhHTnIA/jqjqxWXbEQ09kQwZcSIwdgVmbD71JhIMFXKncKradCs
=d++g
-----END PGP SIGNATURE-----

--------------enig1EEFB6350DEA4ECC0E826747--

