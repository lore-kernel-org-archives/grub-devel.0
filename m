Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QjrXl-0006lE-Be
	for mharc-grub-devel@gnu.org; Thu, 21 Jul 2011 07:35:53 -0400
Received: from eggs.gnu.org ([140.186.70.92]:40588)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QjrXf-0006kZ-HP
	for grub-devel@gnu.org; Thu, 21 Jul 2011 07:35:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QjrXY-0001Il-Ct
	for grub-devel@gnu.org; Thu, 21 Jul 2011 07:35:47 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:38053)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QjrXY-0001IY-7q
	for grub-devel@gnu.org; Thu, 21 Jul 2011 07:35:40 -0400
Received: by wwf22 with SMTP id 22so905817wwf.30
	for <grub-devel@gnu.org>; Thu, 21 Jul 2011 04:35:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=WJh6KrpDCHQDhOX/A/uWSWPcLB+dYYlwAy7ZuHgdVAg=;
	b=DPPXUFP26h/FJDzhCVWDlSx9w3zIGLzxDCxPY+n4ShRRP9BIqh3dLy76TiHvpQ5ogh
	ih7cwTcyuJemPidPehtBChmPjUwV6CJ6k89D9ikMZfF6XTCyB5WctpP67zSP5qkaSprY
	J9LRGD6DofrD+GjVxYeREBt9zui8eLDOT2nEw=
Received: by 10.216.229.210 with SMTP id h60mr731455weq.29.1311248139502;
	Thu, 21 Jul 2011 04:35:39 -0700 (PDT)
Received: from debian.x201.phnet (137.113.63.81.cust.bluewin.ch
	[81.63.113.137])
	by mx.google.com with ESMTPS id ff6sm981865wbb.15.2011.07.21.04.35.35
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 21 Jul 2011 04:35:37 -0700 (PDT)
Message-ID: <4E280F02.2030806@gmail.com>
Date: Thu, 21 Jul 2011 13:35:30 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.18) Gecko/20110626 Iceowl/1.0b2 Icedove/3.1.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: How to UEFI PXE boot with Grub2 ?
References: <330565.20832.qm@web120015.mail.ne1.yahoo.com>
In-Reply-To: <330565.20832.qm@web120015.mail.ne1.yahoo.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC2A84FD55A0238821CDE7AA9"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Thu, 21 Jul 2011 11:35:51 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC2A84FD55A0238821CDE7AA9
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
Please test latest trunk or "net" branch. I've tested with my ia64 and
it worked fine.
>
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



--------------enigC2A84FD55A0238821CDE7AA9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4oDwIACgkQNak7dOguQgmPwQEAtwLguvuKBmoc0Ksxn1vWhQPL
7BsRWF4gmoh9NCGvlGUBAKpyjt4tOop3rz/7skAzvQiAic0Ku9w0ezqOuEQrTMIu
=Pt5B
-----END PGP SIGNATURE-----

--------------enigC2A84FD55A0238821CDE7AA9--

