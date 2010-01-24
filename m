Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZ9eb-0007uq-AM
	for mharc-grub-devel@gnu.org; Sun, 24 Jan 2010 16:05:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZ9eZ-0007uV-PW
	for grub-devel@gnu.org; Sun, 24 Jan 2010 16:05:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZ9eV-0007u3-9V
	for grub-devel@gnu.org; Sun, 24 Jan 2010 16:05:51 -0500
Received: from [199.232.76.173] (port=53578 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZ9eV-0007u0-6T
	for grub-devel@gnu.org; Sun, 24 Jan 2010 16:05:47 -0500
Received: from mail-bw0-f219.google.com ([209.85.218.219]:44648)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NZ9eU-0001cZ-Mk
	for grub-devel@gnu.org; Sun, 24 Jan 2010 16:05:47 -0500
Received: by bwz19 with SMTP id 19so2283412bwz.8
	for <grub-devel@gnu.org>; Sun, 24 Jan 2010 13:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=vg1enp0wyXyFVbhc408FRB013GceVoYTjOH+IbkatAc=;
	b=nwYPK/l6LzLMIFOqIbN0lDDu3NeJcIsfENdQEJUtDIIxxjU5TyQsn4MPW5yVuqqjpJ
	avGAgeU2NuQ69WqlebFmcM4XSiyQSZsgo1ekH+AzkI3gcSLJh046o4pmski/GnkfIz4f
	8VMuvFtZxALADCtdlaXQnKqMXLahtPykmFcsE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=LihtCDgoGk1hxinIckMJxZNwqzlsHpA6cZ4ZpseyOoWEV8PJQANrIR89fOPdxen8cS
	jStTxbSZgY0PINqjD8Tc/OXrc4DWT0+utppdhshURIvxlzaOBX7G4CbbsUBXX5CM9YeE
	bAoLlYVI/vqXj457//kLXM88k1e0nrWQT0Ic0=
Received: by 10.204.25.132 with SMTP id z4mr118936bkb.131.1264367144856;
	Sun, 24 Jan 2010 13:05:44 -0800 (PST)
Received: from debian.bg45.phnet (gprs17.swisscom-mobile.ch [193.247.250.17])
	by mx.google.com with ESMTPS id 13sm1900134bwz.2.2010.01.24.13.05.42
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 24 Jan 2010 13:05:43 -0800 (PST)
Message-ID: <4B5CB61A.4080705@gmail.com>
Date: Sun, 24 Jan 2010 22:05:30 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B4F305D.3080200@gmail.com>	<a5d587fb1001200343h7acabd82y77aaba4cb801dc87@mail.gmail.com>
	<20100124190228.GA8204@thorin>
In-Reply-To: <20100124190228.GA8204@thorin>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig64B2BC3AC578727F279AE24E"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Multiboot video support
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
X-List-Received-Date: Sun, 24 Jan 2010 21:05:51 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig64B2BC3AC578727F279AE24E
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Robert Millan wrote:
> On Wed, Jan 20, 2010 at 12:43:38PM +0100, Michal Suchanek wrote:
>  =20
>> Shouldn't the structure also include the framebuffer orientation?
>>
>> If framebuffer transform support is included in grub it would be good
>> to pass the orientation the user specified for grub graphics output to=

>> the OS so that the OS console output is displayed the same way
>> automatically.
>>    =20
>
> Makes sense.  Can you draft a proposal?
>
>  =20
There is a big difference between orientation and the rest of fields:
orientation is configuration variable whereas other fields are a
hardware information. We need to draw aline of what we want and what we
don't want to pass, otherwise, we may end up passing font, background
images and even logos.


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig64B2BC3AC578727F279AE24E
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAktctiEACgkQNak7dOguQglVvwD/QeR7B2X3d6Y7vn54norXnumT
5TxO/f8jixqVGQd+Wi8A/0OHg0fgPFPKhDvGl9gTu9FIvgzfdeJxhWRCV3f261vS
=0XKy
-----END PGP SIGNATURE-----

--------------enig64B2BC3AC578727F279AE24E--


