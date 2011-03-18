Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q0jFB-0007np-RW
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2011 19:38:09 -0400
Received: from [140.186.70.92] (port=57528 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q0jFA-0007nO-1v
	for grub-devel@gnu.org; Fri, 18 Mar 2011 19:38:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q0jF8-0006b6-PN
	for grub-devel@gnu.org; Fri, 18 Mar 2011 19:38:07 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:40151)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q0jF8-0006aK-KD
	for grub-devel@gnu.org; Fri, 18 Mar 2011 19:38:06 -0400
Received: by wwc33 with SMTP id 33so4990539wwc.30
	for <grub-devel@gnu.org>; Fri, 18 Mar 2011 16:38:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=r7+71O3S+WWks1Mpzz7a7gOhgBAks0vn4SSSLukRg6s=;
	b=j00Oe+H6hQYmNrg5gsUJ3TKIgiZP46UO0tAcyyN/EhRNgwJjuMekq2+aFPWCpYvfFg
	oRupZovRE5z/C1yuDxSoTb6VeRScfJE7iP3xHEmtu50awnzERrp3mRMKjvvu/pWCQv+J
	njm2M4FD6PFbq+QIVZL81L6K2SbOM3aQhehAI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=pkcTK4FSaVeJECQtZC2xeBGRpY8PuaImf+REDL5/sxtEdN6FXKUC9a9KqcZ4aoyWw5
	oyih/drjp+y8WtLrxDQ+pWjPb6ZxbDyT2syxY6B+q40+9cDXr7SyO5AqISRQ5ygx41sj
	UWJxaC5yDpOslGoen15m2wLviw/WEryabPMkE=
Received: by 10.216.142.13 with SMTP id h13mr2852527wej.7.1300491485062;
	Fri, 18 Mar 2011 16:38:05 -0700 (PDT)
Received: from debian.x201.phnet (166.96.202.62.cust.bluewin.ch
	[62.202.96.166])
	by mx.google.com with ESMTPS id z50sm1760618weq.23.2011.03.18.16.38.02
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 18 Mar 2011 16:38:03 -0700 (PDT)
Message-ID: <4D83ECCE.5010800@gmail.com>
Date: Sat, 19 Mar 2011 00:37:50 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20110303 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <561212.58477.qm@web63505.mail.re1.yahoo.com>
In-Reply-To: <561212.58477.qm@web63505.mail.re1.yahoo.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig11B4E6F3C0798E9E5CF7EBEA"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
Subject: Re: GRUB2 Out of Memory Error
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
X-List-Received-Date: Fri, 18 Mar 2011 23:38:09 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig11B4E6F3C0798E9E5CF7EBEA
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 18.03.2011 23:54, Gus Zernial wrote:
> I'd like to add a couple things to my post a couple days ago.=20
>
> First, I tried downloading latest GRUB2 using "bzr branch http://bzr.sa=
vannah.gnu.org/r/grub/trunk/grub", and compiling/installing per instructi=
ons therein, and the error has changed to "Out of Disk" error.
>
> Second, the error occurs only if I issue "halt" or otherwise completely=
 shut down, and subsequently re-start. If I do a reboot the error does no=
t occur.
>
> As I said in my previous post, I can correct the error by using the Kub=
untu install disk, going into rescue mode and doing update-grub, but if I=
 do a halt and subsequently re-start, the problem always re-occurs.
>
>  =20
update-grub doesn't do anything beyond regenerating grub.cfg. You need
to use grub-install.
> Gus
>
>
>      =20
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig11B4E6F3C0798E9E5CF7EBEA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2D7M4ACgkQNak7dOguQgkSqAD+MjlKZbjzvHW9umimfnqdg7rf
3antY+bQjVOgTCasDU4BAJ7Zi+RqXjM3IOVzbkpSjYcexsmAbosg8QQG9GOqIWI8
=cNyY
-----END PGP SIGNATURE-----

--------------enig11B4E6F3C0798E9E5CF7EBEA--

