Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LobaS-0002R8-Ps
	for mharc-grub-devel@gnu.org; Tue, 31 Mar 2009 06:52:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LobaR-0002Qx-2H
	for grub-devel@gnu.org; Tue, 31 Mar 2009 06:52:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LobaP-0002Qj-GB
	for grub-devel@gnu.org; Tue, 31 Mar 2009 06:52:54 -0400
Received: from [199.232.76.173] (port=54877 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LobaP-0002Qg-DU
	for grub-devel@gnu.org; Tue, 31 Mar 2009 06:52:53 -0400
Received: from mammon.mene.za.net ([78.46.253.195]:47847 helo=mail.mene.za.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1LobaP-00052q-0b
	for grub-devel@gnu.org; Tue, 31 Mar 2009 06:52:53 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id 80FC933A5E4
	for <grub-devel@gnu.org>; Tue, 31 Mar 2009 10:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=+CYP4x66l2Oe1
	kv/GRKeGkXvh54=; b=wMMt2EJgfgwLVEZqltw7R7TPwYta1Pd2EZPcKahtwsRP4
	04iKYGl4o2/3GxJ0fonyVffhgr+yG5tIlVeiShbY7Ldn0YhFkaqCkXY0ziqYGbLS
	ZshXJvLbxVLHJ5ltGYwv3iDVCHkJqo21mFW5Kf8QENlGzocic1OTK6g0qT181g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to:subject
	:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=cjVqjeg
	iojwumo6IX+eqzRUVEpoOQ435ulxa8a9O2+DMuli9ur3SBlMXw95pxNdJXa+GnqK
	8ifJzzzjA5tiv+S1o+1a9TrLW7aIm2DjTEUE6Aq2cT1Bc+KDTjhaeQqRhphBQlp1
	wEK3k05b0LmOEKE+/Vh9MKG/FOy9KPlXQW8k=
Received: from molech (bengueladev.com [196.33.159.117])
	by mail.mene.za.net (Postfix) with ESMTPSA id 71DEC33A5AE
	for <grub-devel@gnu.org>; Tue, 31 Mar 2009 12:52:48 +0200 (CEST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 31 Mar 2009 12:52:38 +0200
User-Agent: KMail/1.9.10
References: <4b0e68160903291254u26b4dd18g4f974116e97b70c7@mail.gmail.com>
	<200903311015.52766.michael@gorven.za.net>
	<49D1D971.6020706@gmail.com>
In-Reply-To: <49D1D971.6020706@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1484365.tClOZegU26";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200903311252.45612.michael@gorven.za.net>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: Current state of grub2 encryption support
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
X-List-Received-Date: Tue, 31 Mar 2009 10:52:55 -0000

--nextPart1484365.tClOZegU26
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Tuesday 31 March 2009 10:50:57 phcoder wrote:
> How big is your core.img?

With the following modules (untested), 61K.
configfile sha1 biosdisk pc linux ext2 minicmd crypto aes luks sha256

=2D-=20
http://michael.gorven.za.net
PGP Key ID 6612FE85
S/MIME Key ID AAF09E0E

--nextPart1484365.tClOZegU26
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBJ0fX9O9SWvWYS/oURAtLSAJ9WMjilFGHIhLhugzYWCHv1zxAIvACeInXl
qY4wDahwy5wdkX0d+zbv7V0=
=eeoK
-----END PGP SIGNATURE-----

--nextPart1484365.tClOZegU26--


