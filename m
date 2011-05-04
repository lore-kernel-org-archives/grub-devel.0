Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QHkX9-0003F2-FM
	for mharc-grub-devel@gnu.org; Wed, 04 May 2011 18:27:03 -0400
Received: from eggs.gnu.org ([140.186.70.92]:52504)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QHkX7-0003Ew-Ef
	for grub-devel@gnu.org; Wed, 04 May 2011 18:27:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QHkX6-0003h0-BQ
	for grub-devel@gnu.org; Wed, 04 May 2011 18:27:01 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:56403)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QHkX6-0003gs-6S
	for grub-devel@gnu.org; Wed, 04 May 2011 18:27:00 -0400
Received: by wyf19 with SMTP id 19so1497476wyf.0
	for <grub-devel@gnu.org>; Wed, 04 May 2011 15:26:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=2sbNIHGQqH4MUKLtentegUz7BKtfdYl6dUGHgkhGUis=;
	b=mTwsZta90FowXqlpTV4SDmkK9msUEUPmkNoM1p3YD5VylM9YW9DT//N3x8zw/cPllR
	cPv8enQCAuy/uVLs7q+T5fDm2AtI2W6qHLdZHsmrf2Btjzcx/5jivhNlnOnTtnw7Y7N1
	6fqdgHrHQk8Vm3SzDmZ5L7WY7vCuuMRtNCq7A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=IMvWV4YyOQji52lDdKaTUuLrTv67o2uG2hDxZXTBUD5MH8Wfi0h/8vXvJRHVABd93S
	WolHmK9F5Nl9bPSBQ6By8CdajbrwkmQazizbyrjww8W1u11OE/al9gxJ1gZBUoIkw4kw
	+W521WppZsoiu+tRleTC/FL21aFMN35kpqIfw=
Received: by 10.216.144.166 with SMTP id n38mr5477128wej.75.1304548019008;
	Wed, 04 May 2011 15:26:59 -0700 (PDT)
Received: from debian.x201.phnet (gprs47.swisscom-mobile.ch [193.247.250.47])
	by mx.google.com with ESMTPS id t58sm807745weq.16.2011.05.04.15.26.57
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 04 May 2011 15:26:58 -0700 (PDT)
Message-ID: <4DC1D2AF.8080109@gmail.com>
Date: Thu, 05 May 2011 00:26:55 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: How to UEFI PXE boot with Grub2 ?
References: <330565.20832.qm@web120015.mail.ne1.yahoo.com>
In-Reply-To: <330565.20832.qm@web120015.mail.ne1.yahoo.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7D933249B36F214D05B20738"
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
X-List-Received-Date: Wed, 04 May 2011 22:27:02 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7D933249B36F214D05B20738
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 05.05.2011 00:09, Aravind Srinivasan wrote:
> Hi,
>
> I am trying to boot using UEFI PXE. Grub2 is built as an EFI image.
> UEFI PXE stack is able to download Grub2 image from the tftp server,
> but the Grub2 itself doesnt seem to be able to find the config file
> (which is on the tftp server in the same directory). I couldnt find
> any documentation related to this. Appreciate any pointers on this.
>
a) Don't use HTML mail
b) Not implemented yet.
> Thanks,
> Aravind
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig7D933249B36F214D05B20738
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk3B0q8ACgkQNak7dOguQgmmJAEAmbqJbJbxumyHIoSBhjC1AUnv
cTGLzhgR3dyaVMi3E6gBAJ1tlwLIMBxr/hgrupCIMCiP/RsTIVZTmrJ8rSMj5HgR
=ojSe
-----END PGP SIGNATURE-----

--------------enig7D933249B36F214D05B20738--

