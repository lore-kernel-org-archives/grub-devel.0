Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pd29j-0005jS-2r
	for mharc-grub-devel@gnu.org; Wed, 12 Jan 2011 09:58:35 -0500
Received: from [140.186.70.92] (port=51717 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pd29g-0005iQ-Q1
	for grub-devel@gnu.org; Wed, 12 Jan 2011 09:58:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pd29f-0000G9-Qj
	for grub-devel@gnu.org; Wed, 12 Jan 2011 09:58:32 -0500
Received: from mail-bw0-f41.google.com ([209.85.214.41]:59460)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pd29f-0000Ff-IW
	for grub-devel@gnu.org; Wed, 12 Jan 2011 09:58:31 -0500
Received: by bwz16 with SMTP id 16so631975bwz.0
	for <grub-devel@gnu.org>; Wed, 12 Jan 2011 06:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=XwqbYmYcDauG2cimJJUy+q6bY17z/dOwQ54J9+F6PNU=;
	b=jdPX0AjtfSfg0V1+nIA7sp3FZuPr4HxrZjd/IAjPWVCsfR8QqFxoLnnhunVkUuj0c8
	WN5DzyH8e1hrj0zniBsegnErEsbai5ZDQ0mQC+euH9mdODm0jydIVlJJRlBQKgKLYANU
	TRG/m8KsTRn2gO89HZmatUqowCPQT6g8HOcWo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=c/w0Ise5T+nPFo0V7Sk1d9lwutx5/hUmU3h8E9PWy8yZkssXDuhJBtk4mb2mqUeQcs
	MwB5Gv47sPm1HGx2hiKAu+H5ZhmdvX/YnKrENiN8p4j1/V0fFXkwG+hQpZH+ci3Gcftl
	m9qgZQTyZxswYu5Ax1So5Ev3ydfpow/sv9VCg=
Received: by 10.204.114.72 with SMTP id d8mr828242bkq.68.1294844309677;
	Wed, 12 Jan 2011 06:58:29 -0800 (PST)
Received: from debian.x201.phnet (gprs31.swisscom-mobile.ch [193.247.250.31])
	by mx.google.com with ESMTPS id a17sm62473bku.23.2011.01.12.06.58.26
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 12 Jan 2011 06:58:28 -0800 (PST)
Message-ID: <4D2DC168.3040707@gmail.com>
Date: Wed, 12 Jan 2011 15:57:44 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <691276.5747.qm@web120307.mail.ne1.yahoo.com>
In-Reply-To: <691276.5747.qm@web120307.mail.ne1.yahoo.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD0484D226C849CBBFE72DCC5"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Is grub2 capable of displaying truetype fonts?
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
X-List-Received-Date: Wed, 12 Jan 2011 14:58:33 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD0484D226C849CBBFE72DCC5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/12/2011 03:49 PM, crocket wrote:
> I wonder if it is possible now.
>  =20
You need to convert them to pf2 using grub-mkfont first.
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



--------------enigD0484D226C849CBBFE72DCC5
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0twWgACgkQNak7dOguQglNNAEAr788PtF+eY9hbsMb9S4xJ+4/
DPd0v9E9RBhq3ny+3z4A/RZ5lgpe4qI/KKQaBFUBhR049J+oJRNhKNApZvFjyPxD
=CgxH
-----END PGP SIGNATURE-----

--------------enigD0484D226C849CBBFE72DCC5--

