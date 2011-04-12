Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Q9Y71-0006ft-IH
	for mharc-grub-devel@gnu.org; Tue, 12 Apr 2011 03:34:11 -0400
Received: from eggs.gnu.org ([140.186.70.92]:46079)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q9Y6z-0006eS-8b
	for grub-devel@gnu.org; Tue, 12 Apr 2011 03:34:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q9Y6y-00055r-Ev
	for grub-devel@gnu.org; Tue, 12 Apr 2011 03:34:09 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:34350)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q9Y6y-00055g-81
	for grub-devel@gnu.org; Tue, 12 Apr 2011 03:34:08 -0400
Received: by wyf19 with SMTP id 19so6450765wyf.0
	for <grub-devel@gnu.org>; Tue, 12 Apr 2011 00:34:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=Qh1aMEqWsxoWXrA3yCgQwPeR+4O5rFKDahFd8cFdNZc=;
	b=GyLX1GW2FPMtE6bSNRyaHr0vmNQKz9xXQtc2JbdyfgcAGaRp3HQf8olcQeW2Q8VpxC
	mi2katdfZcLIQxAOTk+aWiQoBNABVkGepemp16n+ulI8zuoGBbwt9LDKof1pyLxINa50
	eMi1Ln0+TdBJQgla65CnRXi5EpJCU883iRIdk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=ViT7LzjX0soc+2TtU3bmWEHh0Vue+8Yy1sFhOJ8cvK+69KwPZgdwEPO0x/BY10POGn
	vdfOkBCBfmjZ/nbHDZeqn5aHjcpN6HIuzOuTe6s0aBGyw7ZScIh5QOmUE+aDpuXXoVZ7
	f9YhmqCMadeAQX8g9Vpx1qb/3iHjv9fm3pGaE=
Received: by 10.216.230.153 with SMTP id j25mr3731967weq.22.1302593606262;
	Tue, 12 Apr 2011 00:33:26 -0700 (PDT)
Received: from debian.x201.phnet (public-docking-hg-4-192.ethz.ch
	[129.132.244.192])
	by mx.google.com with ESMTPS id d6sm3018750wer.26.2011.04.12.00.33.24
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 12 Apr 2011 00:33:25 -0700 (PDT)
Message-ID: <4DA4003A.2050600@gmail.com>
Date: Tue, 12 Apr 2011 09:33:14 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Issues with grub.cfg
References: <BANLkTikRZbvY6BNWGj=gT=qPQUP9ywu+dw@mail.gmail.com>	<4DA3FB00.7040706@gmail.com>
	<BANLkTikotuu6zU_ebxSg-4TWeZn0gzD4kA@mail.gmail.com>
In-Reply-To: <BANLkTikotuu6zU_ebxSg-4TWeZn0gzD4kA@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig2A13361FBE3A397846D6069A"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Tue, 12 Apr 2011 07:34:10 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig2A13361FBE3A397846D6069A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12.04.2011 09:29, Harshit Jain wrote:
> /dev/sdb1:/dev/sdb1:GNU/Linux, with Linux
> 2.6.35-22-generic:/boot/vmlinuz-2.6.35-22-generic:/boot/initrd.img-2.6.=
35-22-generic:root=3DUUID=3D9170712c-b76f-4363-b993-76c90d50b997
> ro
> /dev/sdb1:/dev/sdb1:GNU/Linux, with Linux 2.6.35-22-generic (recovery
> mode):/boot/vmlinuz-2.6.35-22-generic:/boot/initrd.img-2.6.35-22-generi=
c:root=3DUUID=3D9170712c-b76f-4363-b993-76c90d50b997
> ro single
This output is obviously wrong. linux-boot-prober isn't maintained by us
but by debian-boot team.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig2A13361FBE3A397846D6069A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2kADoACgkQNak7dOguQgmZmgEAso4jWfruQQ2Vlrw+XmtGSUqY
GAsnhKL5qUX+LaTXVoQA/RjEhcGGiz1/n6/zLayAl43StbnVH8/PWKOCXS9zjBDX
=c0Ea
-----END PGP SIGNATURE-----

--------------enig2A13361FBE3A397846D6069A--

