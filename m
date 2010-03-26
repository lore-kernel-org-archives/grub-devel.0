Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NvBId-0001Yj-4A
	for mharc-grub-devel@gnu.org; Fri, 26 Mar 2010 11:18:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NvBIZ-0001UX-Rf
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:18:11 -0400
Received: from [140.186.70.92] (port=40582 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NvBIU-0001Oc-Js
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:18:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NvBIT-0007xF-Gx
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:18:06 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:37662)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NvBIT-0007xB-BB
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:18:05 -0400
Received: by bwz19 with SMTP id 19so284025bwz.26
	for <grub-devel@gnu.org>; Fri, 26 Mar 2010 08:18:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=EFB7vxWeb8O+3V06wFJeLEZFJje2k22K/Ei5y/5uK4Y=;
	b=JkeCqm4zK69cG+tqYejOXjup33uukMxNf/NwVMnT/PbO0XPbOcyWOq/Z+e+Wa5RhZL
	FBglVLhHIDnC6WAKKibRzhpRaGyrAiAjyO0h76VQnQl/NgbM4XScQ28tLwx4FizM/iFL
	8WmLJUeEQZHX0QlUyclUtHyM4xS3Kj2fHUczM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=C2tK16+ZPrnLPktbBSWtN4JKgE4Cx5ty1CxuO9/r7Wo796cDYVhg9zxRM03xO9WTGa
	97PyMWT5oJOHvQ1dhJzRk5xi+ZmGmTjaF3Unw1JnY2hFEfgHnNl+BcynTMVk0vJvNQLs
	iz7l03iK+0xx1E85t/JbKl87FA4ye9XxQQhAc=
Received: by 10.204.81.80 with SMTP id w16mr1797370bkk.84.1269616684206;
	Fri, 26 Mar 2010 08:18:04 -0700 (PDT)
Received: from debian.bg45.phnet (gprs29.swisscom-mobile.ch [193.247.250.29])
	by mx.google.com with ESMTPS id 16sm577678bwz.13.2010.03.26.08.18.02
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 26 Mar 2010 08:18:03 -0700 (PDT)
Message-ID: <4BACD01A.1060304@gmail.com>
Date: Fri, 26 Mar 2010 16:17:46 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <d019d53c1003220512o4bf8b4bdhfb3d56b0364f14bf@mail.gmail.com>
In-Reply-To: <d019d53c1003220512o4bf8b4bdhfb3d56b0364f14bf@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigDF4C4CD5E342202E68650EA1"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] A testcase for blank lines in grub script (debian bug
 #572302)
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
X-List-Received-Date: Fri, 26 Mar 2010 15:18:12 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigDF4C4CD5E342202E68650EA1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

BVK Chaitanya wrote:
> Hi,
>
>
> Attached is a test case for the bug #572302, blank lines being not
> accepted by grub-script.   It is also pushed into
> branches/blanklines-test branch.
>
>  =20
Please commit.
In general the bugfixes which are small, clear, clean and unlikely to
create other problems can go into trunk directly. The same goes for the
corresponding testcases if they should succeed on any sane platform
>  =20
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigDF4C4CD5E342202E68650EA1
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkus0CUACgkQNak7dOguQgn65AD+OuDwMkrBat2KtH0/Mil4ZZXZ
l/p8iJLDNUF2CgKXz2QA/j0qKPor2fv8ujDbKeBPpiH8GALPhRImx8PDt9DgtIyK
=rRgk
-----END PGP SIGNATURE-----

--------------enigDF4C4CD5E342202E68650EA1--


