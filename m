Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LoFKd-0007gw-8t
	for mharc-grub-devel@gnu.org; Mon, 30 Mar 2009 07:07:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LoFKZ-0007d7-Mo
	for grub-devel@gnu.org; Mon, 30 Mar 2009 07:07:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LoFKX-0007bz-US
	for grub-devel@gnu.org; Mon, 30 Mar 2009 07:07:03 -0400
Received: from [199.232.76.173] (port=41332 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LoFKX-0007bw-Qs
	for grub-devel@gnu.org; Mon, 30 Mar 2009 07:07:01 -0400
Received: from mammon.mene.za.net ([78.46.253.195]:47099 helo=mail.mene.za.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1LoFKX-0007Qg-Cu
	for grub-devel@gnu.org; Mon, 30 Mar 2009 07:07:01 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id 0904F33A5E8
	for <grub-devel@gnu.org>; Mon, 30 Mar 2009 11:06:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=XQyy+6chWE6Bd
	XxOiqMU0UUou1k=; b=qyy0wjpzBMNnLWDtODEb/Teg4tJ2vLW5UIGa/R0b0wtQX
	fz2tL/MDPy8nRoriGD98sGQbaiAmIjXgGOYJEpKhGdC61uY0Qs/NVwDsJtsY3gxY
	6b5WUSQP/xnzTgVBtZga9i1pjuCwKM0uMGyqndAj4/3A5NkTsuE0ABX8VINCWk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to:subject
	:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=cwWmUKx
	8TDWdKNrMWqm0cBu6gLEUi3GZ9H5ZV0r0ljOcUcfRsGctP1XjXFr0z1/Br1MBxol
	FhYD7Gxdr+PRAcqUdaA6en9R3IZAScU+IB9rEVBTXNo8noEyZtxzw+/iXG+u8xjQ
	NGbuY6zW3E7BijPSni66Dc8xnkDeYa/M7rdA=
Received: from molech (bengueladev.com [196.33.159.117])
	by mail.mene.za.net (Postfix) with ESMTPSA id 1892633A5AC
	for <grub-devel@gnu.org>; Mon, 30 Mar 2009 13:06:54 +0200 (CEST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 30 Mar 2009 13:06:33 +0200
User-Agent: KMail/1.9.10
References: <4b0e68160903291254u26b4dd18g4f974116e97b70c7@mail.gmail.com>
In-Reply-To: <4b0e68160903291254u26b4dd18g4f974116e97b70c7@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart47656791.yQ6cXkHDZu";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200903301306.42256.michael@gorven.za.net>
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
X-List-Received-Date: Mon, 30 Mar 2009 11:07:04 -0000

--nextPart47656791.yQ6cXkHDZu
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Sunday 29 March 2009 21:54:54 steve wrote:
> Whatever is easier for you, though a repo would be easier for me.

I've published the repo at http://michael.gorven.za.net/hg/grub/luks. I mer=
ged=20
with trunk this morning and fixed some compilation errors, but haven't=20
actually tested it yet so it might be broken ;-)

Michael

=2D-=20
http://michael.gorven.za.net
PGP Key ID 6612FE85
S/MIME Key ID AAF09E0E

--nextPart47656791.yQ6cXkHDZu
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBJ0KfCO9SWvWYS/oURAtfbAKCg3SLTzSrT6mvYyTamWafOJm8prwCfbjr/
AV1dmrB+S1ivc3kVIub4XJU=
=ChXD
-----END PGP SIGNATURE-----

--nextPart47656791.yQ6cXkHDZu--


