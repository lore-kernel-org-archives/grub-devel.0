Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MB8qK-0005Wm-UW
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2009 10:50:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MB8qH-0005Sf-VF
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:50:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MB8qG-0005Qu-Nt
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:50:25 -0400
Received: from [199.232.76.173] (port=48780 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MB8qG-0005QU-Em
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:50:24 -0400
Received: from mammon.mene.za.net ([78.46.253.195]:55417 helo=mail.mene.za.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1MB8qF-000106-7u
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:50:24 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id 6380A7EA6C
	for <grub-devel@gnu.org>; Mon,  1 Jun 2009 16:50:18 +0200 (SAST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=8SOzTp/KDDJ+o
	vghRJYPR9QX/Pk=; b=SEPQT28N9TbKxGSUNiQlu+QjmMSbwXkAsS5X1qWf0Kxc0
	T+asUfq0hBZ3UTBjP5gZiUSRnvuwsxPB3E3lP7qIalnIJMfETc8B58grHmB8NTiF
	HfSa4W4qJBJ949jQQYw0mvDJqwOAvseiGOi6cHRgvr3uHut0HcXjd/7cQwqT3I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=aGDRamK
	zwTLQEaQbXGFBw06vGNs8TIJTH+EtBPq6A+nerULw+2uX9aqgfqy9LDvDN2hrQ59
	QBtFSlIN4Epj0KVm5VGaRlgNIn0OISaSOn5CR96gUzPvSQyZJdP4X4QwHuvPtehm
	oNje8sa3zrkcd/IA4UhFfvM7yLcVnqF/sJ9g=
Received: from molech (dsl-241-97-48.telkomadsl.co.za [41.241.97.48])
	by mail.mene.za.net (Postfix) with ESMTPSA id BDE887EA69
	for <grub-devel@gnu.org>; Mon,  1 Jun 2009 16:50:16 +0200 (SAST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 1 Jun 2009 16:50:33 +0200
User-Agent: KMail/1.9.10
References: <1243863443.11160.10.camel@mj>
	<d7ead6de0906010722r77ccc56fw9931ccc6e234fbba@mail.gmail.com>
In-Reply-To: <d7ead6de0906010722r77ccc56fw9931ccc6e234fbba@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart2342402.hV6A0Bml1s";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200906011650.42413.michael@gorven.za.net>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Data loss at savannah.gnu.org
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
X-List-Received-Date: Mon, 01 Jun 2009 14:50:26 -0000

--nextPart2342402.hV6A0Bml1s
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Monday 01 June 2009 16:22:12 Vladimir 'phcoder' Serbinenko wrote:
> I say we should go for git. It would safeguard us from possible future
> problems with savannah as we can easily switch between different git
> mirrors. Additionally the main argument not to switch to git was that
> it doesn't give much benefit considering the effort. Now when it's
> more effort to have a complete svn rather than git I think git is
> better solution

I've found Bazaar the nicest to work with out of the major DVCSs. I also th=
ink=20
that it has the lowest learning curve from Subversion (e.g. bound branches=
=20
basically behave like SVN checkouts).

Michael

=2D-=20
http://michael.gorven.za.net
PGP Key ID 6612FE85
S/MIME Key ID AAF09E0E

--nextPart2342402.hV6A0Bml1s
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBKI+rCO9SWvWYS/oURAlheAJ9YaGjn1hcRbCPSI8JH5q6T6oI3VACggoJY
6ClDBnqIPw2ESBREhUb7hvU=
=Od8Y
-----END PGP SIGNATURE-----

--nextPart2342402.hV6A0Bml1s--


