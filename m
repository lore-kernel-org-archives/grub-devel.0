Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OEqNP-0003lM-IO
	for mharc-grub-devel@gnu.org; Wed, 19 May 2010 17:00:27 -0400
Received: from [140.186.70.92] (port=49950 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OEqNN-0003jU-1W
	for grub-devel@gnu.org; Wed, 19 May 2010 17:00:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OEqNL-0005TE-F1
	for grub-devel@gnu.org; Wed, 19 May 2010 17:00:24 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:40257)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OEqNK-0005T4-TK
	for grub-devel@gnu.org; Wed, 19 May 2010 17:00:23 -0400
Received: by wyb33 with SMTP id 33so86019wyb.0
	for <grub-devel@gnu.org>; Wed, 19 May 2010 14:00:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=MPjAjWQW4m8xEaibl2ubAsd2gs47QiwTzL/lBPV6g3k=;
	b=JdSSeSrUQ47iIkdzRr2mEGHcLv0k5iQfOHBtI+lZWl9F7OEtCwv/b0jwGAw7P18PmY
	j32jSFbvYlfM9x8eUEHxi8XbhXYPGrRYDohITGvIPrPz2KcpEOyvasOO2TbPeYgKHytX
	iw18w+seH8H9tUuK5p/FS0j7WSdMnDGKhWT8o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=CL45aaJwVM5dYZHmViuAJY2i1DpcPOLwo/4owCq4wRjvo7el8v69VvQ3u02himnRrW
	TFFP0fPfzIhQeXeUBXGOFu9zeKA3ZaFqpwwX/l9twjP5XmM1BZjr1k04a3//1NOzhX0P
	kuqatAwzMPqqUWAfKcyO9RmYuNtNnZg5HeamU=
Received: by 10.216.87.142 with SMTP id y14mr51821wee.163.1274302821767;
	Wed, 19 May 2010 14:00:21 -0700 (PDT)
Received: from debian.bg45.phnet (gprs35.swisscom-mobile.ch [193.247.250.35])
	by mx.google.com with ESMTPS id
	t12sm21203335gvd.21.2010.05.19.14.00.19
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 19 May 2010 14:00:21 -0700 (PDT)
Message-ID: <4BF45158.4090102@gmail.com>
Date: Wed, 19 May 2010 23:00:08 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20100519120150.287390@gmx.net>
In-Reply-To: <20100519120150.287390@gmx.net>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig8F2F75B43326BCA787C10973"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Migrations to xorriso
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
X-List-Received-Date: Wed, 19 May 2010 21:00:26 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig8F2F75B43326BCA787C10973
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Thomas Schmitt wrote:
> Hi,
>
> would the following changes be acceptable for
> grub-mkrescue ?
>
> - Option  --xorriso=3DPROGFILE  allows to use a
>   particular binary as xorriso program.
>   This will avoid the need to install xorriso.
>   One can just unpack and build it in some
>   directory and use .../xorriso/xorriso
>   as binary.
>
>  =20
This can go in. I'll commit it when I have time.

I'm thinking to allow passing arbitrary options to xorriso by just
putting it on command line.
Do you recommend to switching to native xorriso interface? It would
allow to burn disk from grub-mkisofs by passing recording options to
xorriso.
> - Option --diet saves about 400 kB of image
>   size without losing much benefit.
>
> I attach an untested patch to illustrate the
> intended changes.
> If ok in principle, then i would do
> beautifications and make some tests.
>
> Nevertheless, a GRUB expert should make own
> tests afterwards. So maybe Vladimir wants=20
> to take it just as proposal for an own=20
> more qualified change.
>
>  =20
This size saving matters only for floppies. Perhaps we should add an
option --pcfloppy which will additionally disable all other platforms.
Also I find the way of configuring with "| cat >" quite ugly. Is there a
reason not to have an option for this behaviour?
> Have a nice day :)
>
> Thomas
>
>  =20
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig8F2F75B43326BCA787C10973
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkv0UV4ACgkQNak7dOguQgm9SwEAwDFGwziWx/7fcSpuxT/NQ0Mp
z14AbxtHU9bHXtlo84EA/0hbJVe9OegSxyqSe4nDDHYWPRxRiFLl3ihsbDvWEwjE
=Mw0n
-----END PGP SIGNATURE-----

--------------enig8F2F75B43326BCA787C10973--

