Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NxqF6-0006U8-LA
	for mharc-grub-devel@gnu.org; Fri, 02 Apr 2010 19:25:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NxqF4-0006Q4-9J
	for grub-devel@gnu.org; Fri, 02 Apr 2010 19:25:34 -0400
Received: from [140.186.70.92] (port=47242 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NxqF2-0006KY-04
	for grub-devel@gnu.org; Fri, 02 Apr 2010 19:25:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NxqF0-0005YG-Qs
	for grub-devel@gnu.org; Fri, 02 Apr 2010 19:25:31 -0400
Received: from mail-bw0-f217.google.com ([209.85.218.217]:35616)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NxqF0-0005Y3-7E
	for grub-devel@gnu.org; Fri, 02 Apr 2010 19:25:30 -0400
Received: by bwz9 with SMTP id 9so1743298bwz.9
	for <grub-devel@gnu.org>; Fri, 02 Apr 2010 16:25:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=OJdJ2FCyEzJn/ElLw4mfRfkODK7GoI9p+T2/eqp7yoE=;
	b=Et76wuj8Y74ZQnFNE5v62GzNvN619dN7G0Hw6u5A9p35fuB9WyPm+lCLkDwNrMjKPY
	/yTl6bCUawT336CvH/L2/G5KkezzIvrOJzOPSDOH8F1DXSxh1029GjNWze8rJaakkCiG
	s6XjDnyFJvOlQdQLr32aLSc9lxoz8FvJ16pfg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=QVNdgiqgY6HdvbDBYhNksXSSH4JiSF3YmgHNxIGeFpaqVsn8yYbR5hAVJpj4cHFKfe
	8EGVldzLe1aZotbzDExaVnJCL5IjTxGEyB+Ybzez8EeAYsXOlPPvPiTJPa8ImMdrcZ1f
	tKJiP1RME7S0Rn1OnRNVYhGmpFEM35mlEp+nk=
Received: by 10.204.7.201 with SMTP id e9mr3697031bke.122.1270250729225;
	Fri, 02 Apr 2010 16:25:29 -0700 (PDT)
Received: from debian.bg45.phnet (222-14.77-83.cust.bluewin.ch [83.77.14.222])
	by mx.google.com with ESMTPS id 16sm4706692bwz.1.2010.04.02.16.25.28
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 02 Apr 2010 16:25:28 -0700 (PDT)
Message-ID: <4BB67CE0.5070609@gmail.com>
Date: Sat, 03 Apr 2010 01:25:20 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20100322142923.GD20777@riva.ucam.org> <4BB679B0.1070402@gmail.com>
In-Reply-To: <4BB679B0.1070402@gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC9455582FC4CAC9861EC8125"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix LVM/RAID probing without device.map
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 02 Apr 2010 23:25:34 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC9455582FC4CAC9861EC8125
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> util/deviceiter.c is missing from your patch.
>  =20
Sorry, I had an impression you were adding this file. Ignore this

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigC9455582FC4CAC9861EC8125
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAku2fOcACgkQNak7dOguQgkqjAEAsXsymHedphJM87tZqrvNnFCe
WrLE6BIa6xNIPb9AIf0A/j3ZvJRg/exv4jFSaOl6SxjrD4yqT6So5q22L9rRTYZb
=GCHN
-----END PGP SIGNATURE-----

--------------enigC9455582FC4CAC9861EC8125--


