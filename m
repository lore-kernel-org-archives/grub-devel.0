Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OrY1n-0002kS-RH
	for mharc-grub-devel@gnu.org; Fri, 03 Sep 2010 11:18:07 -0400
Received: from [140.186.70.92] (port=59777 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OrY1k-0002kJ-Dg
	for grub-devel@gnu.org; Fri, 03 Sep 2010 11:18:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OrY1j-0003aC-1c
	for grub-devel@gnu.org; Fri, 03 Sep 2010 11:18:04 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:52126)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OrY1i-0003Zy-SI
	for grub-devel@gnu.org; Fri, 03 Sep 2010 11:18:02 -0400
Received: by fxm3 with SMTP id 3so1370131fxm.0
	for <grub-devel@gnu.org>; Fri, 03 Sep 2010 08:18:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=cAgsf4OqY7IqxuPbbUKAB0pKr8j6hx1qbk4cveMxXFo=;
	b=UWyfCx+YyS1cV/6OtQW8GZuDxrwdpUR9w2dImKFz5Gi3prXVbBM8WERSXMZ3khxVpq
	uPr/eYRz3qNiPFtZ6oX6G455rW3uy03/U/854EicNYkPlwsWV98kJsT/k48V30KisaVR
	KDJdzZnQqsqpcf0tP7XHUBvBFUXRorLreHXWM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=dsIPh/97XZT82EOdkFFxjQ8zCtWpHmDW6J1bnn1Ni/ph7xmFDTNTt+1QVambBswWia
	lqO5VHkYb2QHvwEi3wIQchA1+FQGQ6/KzlEUm39ZfdSbyzYtQkbPSKq4uZBXLIAqGvSy
	rgdLE6WLb+AFR3mWzzMVmIITwxWxlnddocih8=
Received: by 10.223.121.7 with SMTP id f7mr839682far.102.1283527081648;
	Fri, 03 Sep 2010 08:18:01 -0700 (PDT)
Received: from debian.bg45.phnet (100.71.63.81.cust.bluewin.ch [81.63.71.100])
	by mx.google.com with ESMTPS id r10sm900342faq.5.2010.09.03.08.17.59
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 03 Sep 2010 08:18:00 -0700 (PDT)
Message-ID: <4C8111A6.5010702@gmail.com>
Date: Fri, 03 Sep 2010 17:17:58 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <alpine.DEB.2.00.1008101054280.2956@brickies>
In-Reply-To: <alpine.DEB.2.00.1008101054280.2956@brickies>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigE3155386D50D29768EC1AC59"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] add grub-mbchk utility to grub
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
X-List-Received-Date: Fri, 03 Sep 2010 15:18:05 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE3155386D50D29768EC1AC59
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 08/10/2010 05:56 PM, Scott Moser wrote:
> Hi all,
>    I've been playing around with multiboot images, and found grub 0.97'=
s
> 'mbchk' to be very useful.  Its really nice from a shell script or othe=
r
> to easily answer "is this file a multiboot image?".
>
>  =20
I remerged mbchk into multiboot using the files from legacy (not using
your patch)
>    The attached patch basically copies mbchk.c from grub-0.97 to curren=
t
> bzr with minimal changes.
>    Is that something that could be carried in grub2 ?
>
>    Thanks,
>    Scott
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



--------------enigE3155386D50D29768EC1AC59
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkyBEaYACgkQNak7dOguQgknggEAgtbezVV5PCJYDmE+yQUeagzg
mSsLLnLwDeOh0BYUySUA/2ePJOLrqirFGBLEJ2BeuH2HsLDFlP8OBxrEBFlpVLZ6
=s3ec
-----END PGP SIGNATURE-----

--------------enigE3155386D50D29768EC1AC59--

