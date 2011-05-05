Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QHmbi-000243-9k
	for mharc-grub-devel@gnu.org; Wed, 04 May 2011 20:39:54 -0400
Received: from eggs.gnu.org ([140.186.70.92]:40605)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QHmbf-00023w-S0
	for grub-devel@gnu.org; Wed, 04 May 2011 20:39:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QHmbe-00007P-U3
	for grub-devel@gnu.org; Wed, 04 May 2011 20:39:51 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:60062)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QHmbe-00007I-Ma
	for grub-devel@gnu.org; Wed, 04 May 2011 20:39:50 -0400
Received: by wyf19 with SMTP id 19so1557090wyf.0
	for <grub-devel@gnu.org>; Wed, 04 May 2011 17:39:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=YgIXRcVvHo9eFzBQtAVEeJszasVOf34A+QsM2bRU0fU=;
	b=xX+8gP3zQxA92XbbXNlBKUbsQhHuFR3Rv+U319yQOxmvOwAtzyf/OhWv7hi708MwJw
	QnZiBilyEdcggoMDIJNgda6hctIF5x46poeOnz943po2Uw1mcqMpPIMEX8vZDLyrO34w
	mVhpTUIjXyTs+SM2hhu3UoXemsfNO8yrXDyTI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=LjiXRf7gyysphVwjhu8XHn75YHfBd1VUNl5cfFcrqpWNr0yoiKWs1uqLwmiVmU3nS5
	JEPG3KRRJxyoq+9wWCOnlqcA0Eu5O/AZGdUifBtyV4PRJrmcgiH+BSx25ISy89/jeU2E
	0hfIrSf+7maNzi5bquMo0ZSmJXLxHV3upPLpw=
Received: by 10.227.180.79 with SMTP id bt15mr532394wbb.38.1304555989746;
	Wed, 04 May 2011 17:39:49 -0700 (PDT)
Received: from debian.x201.phnet (gprs31.swisscom-mobile.ch [193.247.250.31])
	by mx.google.com with ESMTPS id w12sm1030194wby.7.2011.05.04.17.39.48
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 04 May 2011 17:39:49 -0700 (PDT)
Message-ID: <4DC1F1D2.7060706@gmail.com>
Date: Thu, 05 May 2011 02:39:46 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: How to UEFI PXE boot with Grub2 ?
References: <330565.20832.qm@web120015.mail.ne1.yahoo.com>	<4DC1D2AF.8080109@gmail.com>
	<437556.26437.qm@web120003.mail.ne1.yahoo.com>
In-Reply-To: <437556.26437.qm@web120003.mail.ne1.yahoo.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig50A50ABCEE0271AC40C2F239"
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
X-List-Received-Date: Thu, 05 May 2011 00:39:52 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig50A50ABCEE0271AC40C2F239
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 05.05.2011 02:33, Aravind Srinivasan wrote:
>
>> a) Don't use HTML mail
> Ok..Dint realize yahoo! used HTML.
>
>> b) Not implemented yet.
> Thanks for the info. Something that might happen in near future ?
>
Yes, some code in this direction was submitted but not reviewed yet
> -Aravind

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig50A50ABCEE0271AC40C2F239
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk3B8dIACgkQNak7dOguQgkmZQD9Ex1Up/t9dILJXE1jnKm3yKin
QPDQ6bdP0BKEKUnlg2MBAMGC74AbbF4jekJjt9/L1+rZu9p8thBPd/svF9PtylrK
=80fO
-----END PGP SIGNATURE-----

--------------enig50A50ABCEE0271AC40C2F239--

