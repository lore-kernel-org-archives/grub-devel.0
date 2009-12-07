Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHbPP-0008AX-NH
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 06:05:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHbPM-00088U-Oe
	for grub-devel@gnu.org; Mon, 07 Dec 2009 06:05:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHbPL-00087d-HM
	for grub-devel@gnu.org; Mon, 07 Dec 2009 06:05:35 -0500
Received: from [199.232.76.173] (port=38097 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHbPL-00087Q-AY
	for grub-devel@gnu.org; Mon, 07 Dec 2009 06:05:35 -0500
Received: from fg-out-1718.google.com ([72.14.220.152]:3305)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NHbPK-0008UN-KX
	for grub-devel@gnu.org; Mon, 07 Dec 2009 06:05:34 -0500
Received: by fg-out-1718.google.com with SMTP id 19so569446fgg.12
	for <grub-devel@gnu.org>; Mon, 07 Dec 2009 03:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=xLc+n/w0s/3ZQIoxL6pWs5+Eu0vWZyRVSdvaESNxOTI=;
	b=cI+ROkvGFWgrEyQyETjp0R4iMdvZc3kRY2ENsWQul2bbFJcfgcNhlQYk885/SERLWj
	JzmzRZD/JRk1DtoYP/oexf1IHOMHb3SwhTsDNDSgoGwyAvkP0yV43ndCvvAbMhKXjp0T
	TmgVCldLQApxWMbxc2LdgTMFZwCYCd1g4ySGY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=vfRjmR417ia8A/HaA2KX2tSqsgCX75b/8Q+UVeabnp9mYoX5HilpZwZa35vghAiLez
	jAuNlnEC8gObEZ7EpkQ8FJArk6pweauHmCXksp4ZUtxGmEOAZRj1YtAcyxtY2bChWH9U
	SlWzT1BX5MmBLOmO4juFSb1r8SGJkzuDr/+Ag=
Received: by 10.86.104.36 with SMTP id b36mr5605456fgc.42.1260183933580;
	Mon, 07 Dec 2009 03:05:33 -0800 (PST)
Received: from debian.bg45.phnet (94-12.0-85.cust.bluewin.ch [85.0.12.94])
	by mx.google.com with ESMTPS id l12sm17158662fgb.5.2009.12.07.03.05.32
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 07 Dec 2009 03:05:32 -0800 (PST)
Message-ID: <4B1CE174.30006@gmail.com>
Date: Mon, 07 Dec 2009 12:05:24 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20091206.224847.24234540.davem@davemloft.net>
In-Reply-To: <20091206.224847.24234540.davem@davemloft.net>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig6823D48C3CDD668A19347585"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH]: Fix CDROM skipping in ieee1275 ofdisk iterator.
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
X-List-Received-Date: Mon, 07 Dec 2009 11:05:37 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig6823D48C3CDD668A19347585
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Committed.
David Miller wrote:
> I tried to surmise other ways to do this more cleanly, such as
> resolving the path and looking for some device property inside of the
> resulting node, but there simply isn't anything we can check for.
>
>  =20
If you find a cleaner way we can commit it later. I was thinking of
resolving path to hardware one and then querying hardware directly but
it may conflict with OF. What do you think?
How much work would be needed to make ata.mod work on sparc64?
Which other drivers we would need to reasonably replace ofdisk (which
would still be available as fallback)? In dumps in addition to ide I see
protocols FP, ESP, SCSI, FAS, ISP, ULSA, SAS, SoC. ESP looks like
SBUS-only so it can be fallbacked to OF considering number of users. I
have no idea what FP,FAS, ISP, ULSA, SAS, SoC stand for and even if they
are real protocols or just some weird pathnames. As for SCSI we
definitely want it and already have scsi.mod but not the encapsulator of
SCSI commands

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig6823D48C3CDD668A19347585
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksc4XsACgkQNak7dOguQgnUOAD/dM1dVj/OOjUJG+JImbzd3Ml0
PDd9AAuCEVb6qvcAN3gA/3x/A8CMmIPrOMMIAPhcJOgaacqkJ4eAjMj8XaOWK+sC
=EMpk
-----END PGP SIGNATURE-----

--------------enig6823D48C3CDD668A19347585--


