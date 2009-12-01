Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NFaqN-00085A-J9
	for mharc-grub-devel@gnu.org; Tue, 01 Dec 2009 17:05:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NFaqL-00084I-RX
	for grub-devel@gnu.org; Tue, 01 Dec 2009 17:05:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NFaqG-000810-V4
	for grub-devel@gnu.org; Tue, 01 Dec 2009 17:05:09 -0500
Received: from [199.232.76.173] (port=51063 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NFaqG-00080p-PM
	for grub-devel@gnu.org; Tue, 01 Dec 2009 17:05:04 -0500
Received: from mail-ew0-f224.google.com ([209.85.219.224]:40723)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NFaqF-0006XC-Tw
	for grub-devel@gnu.org; Tue, 01 Dec 2009 17:05:04 -0500
Received: by ewy24 with SMTP id 24so5910316ewy.26
	for <grub-devel@gnu.org>; Tue, 01 Dec 2009 14:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=kaBtjcW3y+HLk6IDQY8hKAGpQmTKCKTh57Ix90qIA9Y=;
	b=Tlq7KumWe0ZFcKneLTDi/BnSAPVCn7+a6Qen3p3VdSi78wfswsvkPKOr1goMOJzh4w
	RIN7Sz4EFVu7LpFOoPuWlmeBiUu3TL2dkuy9H5yT/QhHQ1gOsBMshiZF4Bn1wfcN1QmU
	/wP6k4z7EYeSQAxw0vEqSv+eA0jCIbGlin3J0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=LVr4pAEpvWqrRDp0TiWK4Bd5+i2TIA9EdXD9ujuD8gbBQGvasFyrdpkiDoX5RQPLLZ
	U0yuFw53s+22Bg6wfWs4h05cslwSJg8I0SbMiOlO8mULSbzxHR1iMEbHlVMnSsP1Q6If
	GOflbw8EZ8Vfmt5pOB9iPz9u890aG2vWFS4OA=
Received: by 10.213.99.134 with SMTP id u6mr6574350ebn.66.1259705101573;
	Tue, 01 Dec 2009 14:05:01 -0800 (PST)
Received: from debian.bg45.phnet (gprs01.swisscom-mobile.ch [193.247.250.1])
	by mx.google.com with ESMTPS id 15sm339489ewy.8.2009.12.01.14.04.59
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 01 Dec 2009 14:05:00 -0800 (PST)
Message-ID: <4B159308.3050503@gmail.com>
Date: Tue, 01 Dec 2009 23:04:56 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B157A71.5060402@gmail.com> <4B157B51.2060402@gmail.com>
	<4B1582CD.2020906@gmail.com>
In-Reply-To: <4B1582CD.2020906@gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigE9D710965554F8B9C340B71C"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Customization of GRUB2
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
X-List-Received-Date: Tue, 01 Dec 2009 22:05:10 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE9D710965554F8B9C340B71C
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Bruce Dubbs wrote:
> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> Bruce Dubbs wrote:
>>> I am trying to provide documentation about GRUB2 (1.97.1)
>>> customization for the Linux From Scratch book.  I am having quite a
>>> bit of trouble finding anything describing how to set up a splash
>>> screen directly in grub.cfg.
>
>> Could you help us with documenting grub better? Patches against texinf=
o
>> manual are welcome
>
> I may be able to do that, however, I need to learn it myself.
> I don't really mind reading code either, but a general idea about
> where the drawing of the menu entries is located would be helpful.
>
> I quick check shows that GRUB2 has 287 .c files, but I suspect that
> most of the menu customization is handled in the term/ directory.
>
Actually most is in normal/ and gfxmenu/. Some stuff is in term/gfxterm.c=

> Are there and specifications, design documents, examples, or other
> places that I can look at to better understand GRUB2 menu customization=
?
>
Well I'm not aware of any

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigE9D710965554F8B9C340B71C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksVkwgACgkQNak7dOguQglaTgEAvdhCBMkfPIMsPH3uZ4Rrpa2R
dTZ9upO5BcnQmWgjZ3sA/29GLG02bvGC0eZFH4ki9J009ze67mqNwQwLoUN076HJ
=sben
-----END PGP SIGNATURE-----

--------------enigE9D710965554F8B9C340B71C--


