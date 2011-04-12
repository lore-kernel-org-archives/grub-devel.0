Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Q9XfO-0007cD-5S
	for mharc-grub-devel@gnu.org; Tue, 12 Apr 2011 03:05:38 -0400
Received: from eggs.gnu.org ([140.186.70.92]:47547)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q9XfL-0007bk-V5
	for grub-devel@gnu.org; Tue, 12 Apr 2011 03:05:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q9XfK-0005bs-QF
	for grub-devel@gnu.org; Tue, 12 Apr 2011 03:05:35 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:46840)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q9XfK-0005an-G6
	for grub-devel@gnu.org; Tue, 12 Apr 2011 03:05:34 -0400
Received: by wwb39 with SMTP id 39so6511818wwb.30
	for <grub-devel@gnu.org>; Tue, 12 Apr 2011 00:05:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=mXXZHjlPEntjS9QKIAOzzzbXhYGu7WYFAGCDtu3LIJk=;
	b=eA4pc9wv5Dn9rHaZLk35KeqpFVfTzYBXisPpTTobSH87RZRQujsQG3iBBJl6HAsPL5
	ct/pWrOcpFENQnSsp6ovk82dbvdv//S4okXCLO/WmDoIETofMrZKHCnaVc4dogmAd9+Z
	KPn7fuq+q1g3BWWsBuDFqnggaX9PlS1Z2Rtfo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=mkyNWvlIeqsgfRIUkBq682QTPi/rnfo2msg+gqm5wOh2tA3ZSFefBN8ZJG2eG6I/Ez
	TGaSpi6drLv8IqgA+8TE4EFBAOq7hx35Z4WLp0AN6w5emA1sEm/GlnYB/gSbuYMQ+VXB
	tTsLFAi2d4AeRbuQH73NyREoT2MG6vbUlgQUk=
Received: by 10.216.182.20 with SMTP id n20mr5740848wem.113.1302591933687;
	Tue, 12 Apr 2011 00:05:33 -0700 (PDT)
Received: from debian.x201.phnet (public-docking-hg-4-192.ethz.ch
	[129.132.244.192])
	by mx.google.com with ESMTPS id z50sm3002223weq.23.2011.04.12.00.05.31
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 12 Apr 2011 00:05:32 -0700 (PDT)
Message-ID: <4DA3F9B4.8020001@gmail.com>
Date: Tue, 12 Apr 2011 09:05:24 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Issues with grub.cfg
References: <BANLkTikRZbvY6BNWGj=gT=qPQUP9ywu+dw@mail.gmail.com>
In-Reply-To: <BANLkTikRZbvY6BNWGj=gT=qPQUP9ywu+dw@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigE2A7F94119D008C465278A69"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
Cc: Seth Goldberg <seth.goldberg@oracle.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 12 Apr 2011 07:05:36 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE2A7F94119D008C465278A69
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12.04.2011 08:48, Harshit Jain wrote:
>
> 1) GRUB shell is able to detect the label 'rpool' for booting
> Openindiana. However, on selecting menuentry named 'Solaris' computer
> reboots without giving any output.
This one is because of the bug in 32-bit Opensolaris kernel. I thought
they already fixed it. Following patch will ignore bogus values in
multiboot header:

=3D=3D=3D modified file 'grub-core/loader/i386/multiboot_mbi.c'
--- grub-core/loader/i386/multiboot_mbi.c       2010-09-29 21:51:12 +0000=

+++ grub-core/loader/i386/multiboot_mbi.c       2010-12-18 13:31:58 +0000=

@@ -101,7 +101,7 @@
                         "unsupported flag: 0x%x", header->flags);
     }
=20
-  if (header->flags & MULTIBOOT_AOUT_KLUDGE)
+  if (0)//(header->flags & MULTIBOOT_AOUT_KLUDGE)
     {
       int offset =3D ((char *) header - buffer -
                    (header->header_addr - header->load_addr));



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigE2A7F94119D008C465278A69
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2j+bQACgkQNak7dOguQgl4ZwD/e4tbcG7vGCFOy6emGVeGF+CK
C6JKrQx9CNgrYdane1sA/R4UKQi1aKu94+j5HimIbxVZvwiFJq533NSYPfBroOSQ
=dqZW
-----END PGP SIGNATURE-----

--------------enigE2A7F94119D008C465278A69--

