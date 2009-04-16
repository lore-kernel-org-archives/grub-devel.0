Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LuVFx-0003g1-Bf
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2009 13:20:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LuVFu-0003cC-Sq
	for grub-devel@gnu.org; Thu, 16 Apr 2009 13:20:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LuVFt-0003bS-0m
	for grub-devel@gnu.org; Thu, 16 Apr 2009 13:20:06 -0400
Received: from [199.232.76.173] (port=54352 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LuVFs-0003bP-SO
	for grub-devel@gnu.org; Thu, 16 Apr 2009 13:20:04 -0400
Received: from mammon.mene.za.net ([78.46.253.195]:49824 helo=mail.mene.za.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1LuVFs-0000kt-F7
	for grub-devel@gnu.org; Thu, 16 Apr 2009 13:20:04 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id E965233A5E7
	for <grub-devel@gnu.org>; Thu, 16 Apr 2009 17:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=jTQq2DqeqJ/ID
	ne64Kjn35aigyI=; b=UbNNatDt2kQPVLQQpu23KlPgm42iGnsSrjYdbV+cdNnyY
	tMzrw4y4c06V76br9qMpN8MdpVQd1/ITi2mGycq38t8+VgcdH0Uz7hSPqnzY/762
	o5UcgjuA/NPl1HzdrZSoXO9YqoLLVY+6wmNsijtPV8XL9twDIzlsUIgI/2F3H0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to:subject
	:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=dBSYmN3
	Dm1TukzljKlIuyNz1A0M0eRqCtsNj9aWibF4Cbdcb+ZQI7CnaxGWhchxjis+TlAN
	0ePlqwkDoYAHIOfpjelvsWhv5Y4sLDQrBHUjkgpVqFMJxFFVft15HrSdpQBHKhnW
	oO4HDUVaxCHRmGg+N1t5fU8sFROzhf3o1wfU=
Received: from molech (bengueladev.com [196.33.159.117])
	by mail.mene.za.net (Postfix) with ESMTPSA id C7C6133A5AC
	for <grub-devel@gnu.org>; Thu, 16 Apr 2009 17:19:57 +0000 (UTC)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 16 Apr 2009 19:19:47 +0200
User-Agent: KMail/1.9.10
References: <20090415185854.25415b00@debian> <20090416211205.7b715cf8@debian>
	<49E75C75.40706@gmail.com>
In-Reply-To: <49E75C75.40706@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart4635475.GGDEVyuALN";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200904161919.55035.michael@gorven.za.net>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: truecrypt support in grub ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 16 Apr 2009 17:20:07 -0000

--nextPart4635475.GGDEVyuALN
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Thursday 16 April 2009 18:27:33 phcoder wrote:
> Why don't you help us with that? Install truecrypt, dump mbr and mbr
> gap. Disassemble mbr and send an explanation of what it does in plain
> english here

There seems to be a decent specification[1] of the TrueCrypt format on thei=
r=20
website. It would probably need an additional hash (Whirlpool) and cipher=20
modes (XTS and LRW).

Michael

[1] http://www.truecrypt.org/docs/technical-details

=2D-=20
http://michael.gorven.za.net
PGP Key ID 6612FE85
S/MIME Key ID AAF09E0E

--nextPart4635475.GGDEVyuALN
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBJ52i6O9SWvWYS/oURAhKEAJ9lfB7O79XDWhxo8ReR8VcZtLM4xACgpKjH
KyP5vD67p0PJJ1dU3s+u9PA=
=ne/j
-----END PGP SIGNATURE-----

--nextPart4635475.GGDEVyuALN--


