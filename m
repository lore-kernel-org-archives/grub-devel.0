Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pb9aU-0007xa-1j
	for mharc-grub-devel@gnu.org; Fri, 07 Jan 2011 05:30:26 -0500
Received: from [140.186.70.92] (port=58800 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pb9aR-0007xQ-N0
	for grub-devel@gnu.org; Fri, 07 Jan 2011 05:30:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pb9aQ-0000Qc-Ib
	for grub-devel@gnu.org; Fri, 07 Jan 2011 05:30:23 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:43507)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Pb9aQ-0000QX-Bp
	for grub-devel@gnu.org; Fri, 07 Jan 2011 05:30:22 -0500
Received: by wwb17 with SMTP id 17so17807492wwb.30
	for <grub-devel@gnu.org>; Fri, 07 Jan 2011 02:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=fQde6k7uZ3RG8QlLbKuZbnwMrrkEMNn1zdhIF2YUmEw=;
	b=adbJ2JcA7DdcuabOABhLE5ZmGtcqx+m574roE2K3gdHNBG0tzi1BwMbMqpHZY2fsyZ
	sS3IPXdGOfGZDEAqxXSj/ktZAQ6As17VIRAwwpEPyG0MNuvgGE31jC0cBa27F1bn9A+x
	4L1lRjy8u4MCKUmhM5pKanZlJaeigAhFE5Blo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=gys7y+DxuwA+ybTucsSGRQNjlNkOKl6hulGHVMufEjCE/hQCdFEapZFdebpbylDGqY
	aHVXW1sh316dU60a6bdnuXY1i1yxE7f7QojdpS7afwHS7YNHSmCGRdydWlN49K5d2AjW
	weqEWHyNXGHHOBli6LjFXhhouqawl00xC2zgg=
Received: by 10.216.59.193 with SMTP id s43mr1372290wec.42.1294396221360;
	Fri, 07 Jan 2011 02:30:21 -0800 (PST)
Received: from debian.bg45.phnet (95-19.2-85.cust.bluewin.ch [85.2.19.95])
	by mx.google.com with ESMTPS id c54sm7278907wer.6.2011.01.07.02.30.18
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 07 Jan 2011 02:30:20 -0800 (PST)
Message-ID: <4D26EB2E.5030106@gmail.com>
Date: Fri, 07 Jan 2011 11:30:06 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4D26DE69.5080106@gmail.com>
In-Reply-To: <4D26DE69.5080106@gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig205E0C23BB99E65B863E03C4"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Reserved first sector for UFS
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
X-List-Received-Date: Fri, 07 Jan 2011 10:30:24 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig205E0C23BB99E65B863E03C4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/07/2011 10:35 AM, Gr=C3=A9goire Sutre wrote:
> Isn't the first sector reserved for the boot block in UFS?
>
Depends on OS:

/* The blocks on which the superblock can be found.  */
static int sblocklist[] =3D { 128, 16, 0, 512, -1 };


> Gr=C3=A9goire
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig205E0C23BB99E65B863E03C4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0m6y4ACgkQNak7dOguQgmQNAEAhDAkkxZxO9wTBrbA0m4aAqvg
mw/ERN8GCmEw6fETX3wA/j87vm3VwEJoMG/USRhv1l3kL/v0sLp0CmTfkdCM0zM3
=YCsg
-----END PGP SIGNATURE-----

--------------enig205E0C23BB99E65B863E03C4--

