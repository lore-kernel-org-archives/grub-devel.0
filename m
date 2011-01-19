Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PfaJE-0007h3-5S
	for mharc-grub-devel@gnu.org; Wed, 19 Jan 2011 10:50:56 -0500
Received: from [140.186.70.92] (port=47337 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PfaJB-0007fW-4g
	for grub-devel@gnu.org; Wed, 19 Jan 2011 10:50:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PfaJ9-0003B7-GE
	for grub-devel@gnu.org; Wed, 19 Jan 2011 10:50:52 -0500
Received: from mail-bw0-f41.google.com ([209.85.214.41]:36726)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PfaJ9-0003Ad-35
	for grub-devel@gnu.org; Wed, 19 Jan 2011 10:50:51 -0500
Received: by bwz16 with SMTP id 16so888490bwz.0
	for <grub-devel@gnu.org>; Wed, 19 Jan 2011 07:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=I9qwt2XtQAm4nS1lznjcbzm3qes8Klfdmr4qFvxcfVQ=;
	b=MjCUB/XBmMy+PYXd/m55qbSGnMMHqZjsxHg+sru+qKkAVWU6nHugvOxE7HeS6xAiC7
	6VpMoltr5iT9/xp0h7ctqgXza59qT0x/EY3bmGbkUcOYOeE1quiEsX9sboWanM40W2Mo
	PKZNwGNPeuLRYbsSmmwEeuMosayX+0F4uvq9I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=awPc4NlxTDZJ2rDlhMp7ZRwTa82c8RdikvC4tDzm7jUL0JNRFS1DqMc9iS45+M2VWq
	7D9UT17k047pz4rfzLPTRmXSGCNu/nvU+jhnQ+pszZT1aYxVAW5R06Gfn569kHrNsmE1
	mYN8smm2ilelh8uV/LPOsCXVXRDkcr+YEuwsM=
Received: by 10.204.113.75 with SMTP id z11mr774314bkp.90.1295452249316;
	Wed, 19 Jan 2011 07:50:49 -0800 (PST)
Received: from debian.x201.phnet (gprs11.swisscom-mobile.ch [193.247.250.11])
	by mx.google.com with ESMTPS id
	rc9sm1951462bkb.14.2011.01.19.07.50.46
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 19 Jan 2011 07:50:47 -0800 (PST)
Message-ID: <4D370858.4010302@gmail.com>
Date: Wed, 19 Jan 2011 16:50:48 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTikJOZkGDSpVy79FyM+RCHoi0didfYBCm75tZTy_@mail.gmail.com>
In-Reply-To: <AANLkTikJOZkGDSpVy79FyM+RCHoi0didfYBCm75tZTy_@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig4A64ED93D35395726C89A602"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: LUKS support in grub2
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
X-List-Received-Date: Wed, 19 Jan 2011 15:50:54 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig4A64ED93D35395726C89A602
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/17/2011 03:40 PM, Miguel Landaeta wrote:
> Hi,
>
> Is there any plan to add support for LUKS to grub2 in order to boot
> from a full encrypted disk?
>
> I ask because in 2009 I found a patch from Michael Gorven
> (actually I even found a HOWTO[1] describing that feature)
> for grub2 1.97 with that feature already implemented but it was
> never merged, so I was wondering what happened with that.
>
>  =20
There are several chunks of code which need merging together, some
cleanup and important design fixes. It's somewhere in TODO.
> Cheers,
>
> 1. http://xercestech.com/full-system-encryption-for-linux.geek
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig4A64ED93D35395726C89A602
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk03CFgACgkQNak7dOguQgmKCAEAj9kmMa476pOx5I9p3HZZPTH9
BWqE/ZLy7hCWGobgckYBALf1Y1jDmDcDU4eH5MuMj5MlrMbEvdaaGwx0tvpwktqS
=9GaY
-----END PGP SIGNATURE-----

--------------enig4A64ED93D35395726C89A602--

