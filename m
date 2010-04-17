Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O3FVG-0000nm-Pp
	for mharc-grub-devel@gnu.org; Sat, 17 Apr 2010 17:24:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O3FVF-0000nQ-6B
	for grub-devel@gnu.org; Sat, 17 Apr 2010 17:24:37 -0400
Received: from [140.186.70.92] (port=58753 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O3FVC-0000my-HL
	for grub-devel@gnu.org; Sat, 17 Apr 2010 17:24:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O3FVA-0006pF-74
	for grub-devel@gnu.org; Sat, 17 Apr 2010 17:24:33 -0400
Received: from fg-out-1718.google.com ([72.14.220.154]:63590)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O3FV9-0006p5-VO
	for grub-devel@gnu.org; Sat, 17 Apr 2010 17:24:32 -0400
Received: by fg-out-1718.google.com with SMTP id e12so1000528fga.12
	for <grub-devel@gnu.org>; Sat, 17 Apr 2010 14:24:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=hBzKZQyjL7X0fYofZATV0h3iRHNDnio7uwKqruOsay8=;
	b=W3BsT1DKky3n71OHuVIKEe+wNMzZDjyP3nzuVTWvvE0LUCnoJP6bC9I6LE7mqTDwLM
	5Sz3pzZcP5SFjJpV8spn2n5gnInAeS4QhTq04Hii1b8ZZsAe/CnuuQMQwOv59ulP1FM8
	zs9dok4dSFU2eP3c7aAdjwb5Fnb/C1HcbQWDc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=MTu+1wZXGZYBSKa6t9sG0A2sSk72pwcylCNtnWNM7fjWmx3IZ8d1MTNDk08yL/TGyc
	Gg1cBGhOTDcqc2hz39kZNjZ/mwSfdTeHsqca5D6v8riivCycJo8J2zxd408BUkUVHU3J
	9LbaG8HSdJBOSc1WwKjn23CxVhr8OYVn3DLx8=
Received: by 10.87.1.7 with SMTP id d7mr2573226fgi.75.1271539467533;
	Sat, 17 Apr 2010 14:24:27 -0700 (PDT)
Received: from debian.bg45.phnet (52.115.63.81.cust.bluewin.ch [81.63.115.52])
	by mx.google.com with ESMTPS id 12sm2412032fgg.4.2010.04.17.14.24.26
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 17 Apr 2010 14:24:26 -0700 (PDT)
Message-ID: <4BCA2701.5050703@gmail.com>
Date: Sat, 17 Apr 2010 23:24:17 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1271482788.16191.4.camel@simon-laptop>	<4BC9D645.7000008@gmail.com>
	<1271539223.16191.60.camel@simon-laptop>
In-Reply-To: <1271539223.16191.60.camel@simon-laptop>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD2BFEE59B83A294C415A883B"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub overview/tutorial available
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
X-List-Received-Date: Sat, 17 Apr 2010 21:24:37 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD2BFEE59B83A294C415A883B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


>
> I wrote this because in the command list documentation
> (http://grub.enbug.org/CommandList), there is reference to a "loopback"=

> command as a replacement for grub legacy 'device' command, and I can't
> see what use that would have in a real grub boot enviroment.
>
>  =20
Retrieving files from fs image or tar(.gz) archives.
> Grub-emu doesn't work for me, and I eventually got tired of rebooting m=
y
> (only) PC to test things. Should have tried harder though :-(.
>
>  =20
qemu
> Thanks for your comments. Thanks also to Seth...
>
> Regards,
> Simon
>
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



--------------enigD2BFEE59B83A294C415A883B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvKJwcACgkQNak7dOguQglQCgD8CLblT72tCZtuH6JIX6UfEau+
M3EJhpCHPnkrRxDmyxgA/jBFGjBovbcvXWN5vjrioMwsHlL94cIbl6qv5yrHw4b1
=INDW
-----END PGP SIGNATURE-----

--------------enigD2BFEE59B83A294C415A883B--


