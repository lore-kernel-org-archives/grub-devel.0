Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NinBM-000707-9f
	for mharc-grub-devel@gnu.org; Sat, 20 Feb 2010 06:07:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NinBF-0006xB-9f
	for grub-devel@gnu.org; Sat, 20 Feb 2010 06:07:25 -0500
Received: from [140.186.70.92] (port=50152 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NinAH-0006ee-Ay
	for grub-devel@gnu.org; Sat, 20 Feb 2010 06:07:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Nin93-0008LS-Da
	for grub-devel@gnu.org; Sat, 20 Feb 2010 06:05:09 -0500
Received: from mail-ew0-f228.google.com ([209.85.219.228]:60668)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Nin93-0008LM-9C
	for grub-devel@gnu.org; Sat, 20 Feb 2010 06:05:09 -0500
Received: by ewy28 with SMTP id 28so950636ewy.8
	for <grub-devel@gnu.org>; Sat, 20 Feb 2010 03:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=+mt6Y9ZxfY9IYtQwOrVhdH9riHuLSieVpu8APBNg0ZQ=;
	b=PNyRz2lJfleX2VY46TwTnUdXa199opvSULyzWoXId9+4iJ7e2fMod9K6UKR7enFEsv
	TP0ocYwb3qB1AGambMH2JutRfror+edT4QJLpJIiGKVfhamtRp++73arS7sURCtz7PV1
	dg2AeAHE0KcOipYEsqDbTWddf5a9A4OH/6sAE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=aLvLX/2Mk8L9HhK6fYjKqjZ2cPSfWrfQjORlcuV5kpTGkbUQNMaSanG2Fm88MgOyuZ
	7jSaWIIVVYN+5KMol6/zc0ACtRCXJMA7ngaouKQEhVJPx9J14KHOJNr7shaYBKCflKSA
	S5uP6C2lc+1A/iKpwfmGEHoyqxLQLZBFDMXBY=
Received: by 10.213.53.71 with SMTP id l7mr1906732ebg.10.1266663908498;
	Sat, 20 Feb 2010 03:05:08 -0800 (PST)
Received: from debian.bg45.phnet ([81.62.151.15])
	by mx.google.com with ESMTPS id 28sm3874220eye.47.2010.02.20.03.05.06
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 20 Feb 2010 03:05:06 -0800 (PST)
Message-ID: <4B7FC1E1.9040703@gmail.com>
Date: Sat, 20 Feb 2010 12:05:05 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <28516313.21266477214420.JavaMail.root@wombat>
In-Reply-To: <28516313.21266477214420.JavaMail.root@wombat>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF7B0575A8C1931332097FFFD"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [patch] search for partition using GPT GUID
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
X-List-Received-Date: Sat, 20 Feb 2010 11:07:26 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF7B0575A8C1931332097FFFD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

gburanov@gmail.com wrote:
> What about this patch? It is possible to integrate it, at least in the =
experimental branch?
>
>  =20
I asked you for at least a usecase when it makes a difference but till
now I've read only about theoretical advantages.
> --
> This message was sent on behalf of gburanov@gmail.com at openSubscriber=
=2Ecom
> http://www.opensubscriber.com/message/grub-devel@gnu.org/13421616.html
>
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



--------------enigF7B0575A8C1931332097FFFD
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkt/weEACgkQNak7dOguQgkYGQD/YS9OKHz7youKoLlqevPSYUJ+
E3AE1l/zIMpEoZbCvaoA/3liRtEV6Eo74MEycT6ymt3gmwcKDY1PfVoNjLoa+SQ7
=R3bp
-----END PGP SIGNATURE-----

--------------enigF7B0575A8C1931332097FFFD--


