Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQpUO-00037M-Ou
	for mharc-grub-devel@gnu.org; Wed, 06 Aug 2008 16:20:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQpUN-00034n-6P
	for grub-devel@gnu.org; Wed, 06 Aug 2008 16:20:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQpUL-000301-L9
	for grub-devel@gnu.org; Wed, 06 Aug 2008 16:20:05 -0400
Received: from [199.232.76.173] (port=32822 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQpUK-0002zu-DW
	for grub-devel@gnu.org; Wed, 06 Aug 2008 16:20:04 -0400
Received: from mammon.gorven.za.net ([78.46.253.195]:48707
	helo=mail.gorven.za.net) by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1KQpUK-0004YG-4E
	for grub-devel@gnu.org; Wed, 06 Aug 2008 16:20:04 -0400
Received: from mail.gorven.za.net (localhost [127.0.0.1])
	by mail.gorven.za.net (Postfix) with ESMTP id E20F9A78D
	for <grub-devel@gnu.org>; Wed,  6 Aug 2008 22:19:59 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=Itjt9x2dEzoNE
	OHYSP2YqmfjORg=; b=Ab4Ltw/B5ckaSW/SJT/lnlWd0MbrtUhiz8F1yuaA2p6hf
	PUzSWul/3z9m6nq2/5KkcZYbRbgcoBxNyRFIK+61NkPNk/MkvnlU7MRl/7lOgXNI
	doYq8+BQGw2GsM6AtH6qeuRVLgJuVKzi+oDvkZrN7bFvmjh6PCNlM7ZFHCEVms=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to:subject
	:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=wag1yZL
	HY4mHaRsYQz3Q5p/Bqn8eavZVzT+V2BoZGs4t/Bqj4Riiv5GY03ctjKm09I8rWtb
	srV9rR+xlvIZFkJBg3h62uw5AHonYuch4ooljrhdSufDKEUUC5jDb4kNKzDfl0i9
	t94Betq23VXXRUJ3CAKC+CWxxa38BwasVD/w=
Received: from molech (dsl-241-102-83.telkomadsl.co.za [41.241.102.83])
	by mail.gorven.za.net (Postfix) with ESMTPSA id 62D41A19B
	for <grub-devel@gnu.org>; Wed,  6 Aug 2008 22:19:59 +0200 (CEST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 6 Aug 2008 22:19:48 +0200
User-Agent: KMail/1.9.9
References: <e34e015f6dd4b2d4798cef96b3b96755.squirrel@mail.voxel.net>
In-Reply-To: <e34e015f6dd4b2d4798cef96b3b96755.squirrel@mail.voxel.net>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1598682.umU3Ijcrus";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200808062219.53772.michael@gorven.za.net>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 1)
Subject: Re: Encryption Support for GRUB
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
X-List-Received-Date: Wed, 06 Aug 2008 20:20:07 -0000

--nextPart1598682.umU3Ijcrus
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Wednesday 06 August 2008 18:04:16 W. Michael Petullo wrote:
> I am interested in seeing support for encrypted partitions added to GRUB.
> On the GRUB Wiki, encryption support is listed as a suggested project for
> Google's Summer of Code 2008. Did anyone pick up this project? If not, I
> would like to take a stab at it. Before I start looking closely at this, I
> have two questions:

http://lists.gnu.org/archive/html/grub-devel/2008-07/msg00403.html
http://lists.gnu.org/archive/html/grub-devel/2008-05/msg00127.html
http://lists.gnu.org/archive/html/grub-devel/2008-05/msg00157.html

Michael

=2D-=20
http://michael.gorven.za.net
PGP Key ID 6612FE85
S/MIME Key ID D33AEB31

--nextPart1598682.umU3Ijcrus
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBImgdpO9SWvWYS/oURAuYrAKCuX4yx30FshzsMd0wmTnXupusmlgCeMq1w
RYsnTzZ41ckgYwvdUxl25zQ=
=iBP9
-----END PGP SIGNATURE-----

--nextPart1598682.umU3Ijcrus--


