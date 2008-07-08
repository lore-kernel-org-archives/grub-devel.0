Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KG6dF-0002Gt-BC
	for mharc-grub-devel@gnu.org; Tue, 08 Jul 2008 02:24:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KG6dD-0002GW-Sw
	for grub-devel@gnu.org; Tue, 08 Jul 2008 02:24:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KG6dC-0002GK-At
	for grub-devel@gnu.org; Tue, 08 Jul 2008 02:24:54 -0400
Received: from [199.232.76.173] (port=54079 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KG6dC-0002GH-4r
	for grub-devel@gnu.org; Tue, 08 Jul 2008 02:24:54 -0400
Received: from mammon.gorven.za.net ([78.46.253.195]:50999)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1KG6dB-0005AS-I7
	for grub-devel@gnu.org; Tue, 08 Jul 2008 02:24:53 -0400
Received: from mammon.gorven.za.net (localhost [127.0.0.1])
	by mammon.gorven.za.net (Postfix) with ESMTP id 50520B24D
	for <grub-devel@gnu.org>; Tue,  8 Jul 2008 08:24:47 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=zcd3OZenys0Cx
	RDrxyAsgP+m2CU=; b=y314BL5TObw1wr7PoC4mpFhdemCDvfPufPhDBxwgnKl6e
	lFDmisQWKyzT1rbyUuT47la55235Dsw7WPGvbdCAyJko0519aB3ITZ4xDRfXKMpf
	3rTMc+YpP/homSNchNErtrecu5Tds9XhwxdwbVIdhnna2ys+/Uxf02ejIyjecE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to:subject
	:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=GJZNzhI
	QxZxHiO8euwajXSDxaVaeGYFG4awszNJpUDIfVaOIHNt5526Q1U96VSdQqwiUnmY
	9xd0UQxWbHyEF0KZ+4HIUe89rhtOI2PUvG0h5t2khqLbYdrwVVYfZ2WrwGhgxMdz
	RpNh97x6oBnzR4d8v2AAELVQpl4BhSb6/yT4=
Received: from molech (dsl-244-74-214.telkomadsl.co.za [41.244.74.214])
	by mammon.gorven.za.net (Postfix) with ESMTPSA id A39BAA06E
	for <grub-devel@gnu.org>; Tue,  8 Jul 2008 08:24:46 +0200 (CEST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 8 Jul 2008 08:24:33 +0200
User-Agent: KMail/1.9.9
References: <200807080732.41009.okuji@enbug.org>
In-Reply-To: <200807080732.41009.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart15591798.M5HFjIxPAm";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200807080824.39567.michael@gorven.za.net>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 1)
Subject: Re: grub to help refund of pre-installations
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
X-List-Received-Date: Tue, 08 Jul 2008 06:24:56 -0000

--nextPart15591798.M5HFjIxPAm
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Tuesday 08 July 2008 07:32:40 Yoshinori K. Okuji wrote:
> This news, basically, says that my company will provide a solution to
> activating pre-installed software in a computer, after entering an access
> code with cryptography, using GRUB 2.

I have been working on adding support for encrypted partitions to GRUB2. It=
=20
includes a generic crypto module with numerous ciphers and hashes, which ma=
y=20
be useful to you. My patch[1] is still waiting for further review and for=20
some legal issues to be addressed.

Michael

[1] http://lists.gnu.org/archive/html/grub-devel/2008-05/msg00157.html

=2D-=20
http://michael.gorven.za.net
PGP Key ID 6612FE85
S/MIME Key ID D33AEB31

--nextPart15591798.M5HFjIxPAm
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBIcwgnO9SWvWYS/oURAoZmAJ9rLSo1/IXavvbiRKnC2MldwdgdkgCfTlMU
54ZO+Cxhh6QZNPFYEgwFvA4=
=d0Rv
-----END PGP SIGNATURE-----

--nextPart15591798.M5HFjIxPAm--


