Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdUNn-0001tF-V7
	for mharc-grub-devel@gnu.org; Tue, 18 Aug 2009 15:30:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdUNl-0001qA-Dd
	for grub-devel@gnu.org; Tue, 18 Aug 2009 15:30:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdUNj-0001pJ-S1
	for grub-devel@gnu.org; Tue, 18 Aug 2009 15:30:08 -0400
Received: from [199.232.76.173] (port=46553 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdUNj-0001pG-Nq
	for grub-devel@gnu.org; Tue, 18 Aug 2009 15:30:07 -0400
Received: from mammon.mene.za.net ([78.46.253.195]:59136 helo=mail.mene.za.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1MdUNj-0005UK-3c
	for grub-devel@gnu.org; Tue, 18 Aug 2009 15:30:07 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id D36357E68E
	for <grub-devel@gnu.org>; Tue, 18 Aug 2009 21:30:02 +0200 (SAST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=YM5vN+R7T5DZW
	1EJ1xu/tDSL1aU=; b=Sgy6PlzMVkUvY//xvny9ab0tdGVw3tuSPDxgftXFDGrgC
	FYX8fZdoWEzvPc6ch8TUtuKODnNqY9x0/Fgg990y6SoX16EjogkKCCovkS6sJTVI
	QO/4wbaXv8FCRUAgIfudxpW48JifHgEFOW8VD8kQoF+mtxTTcjJYWeJGJxuIVM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=J63C09I
	Rm01dyWjgkDadFBqqYHUQYfsNbpGlXfQsXvsZBbK5/fG9lTWkqg1f7sDA1AaSMbY
	UMWJvfWuCfwfQfML1eHM410F5l7fbpW3ALp/etzZMbygb8PI2mSe1FlMBizfdclV
	gHhiEOHc9N3JqKakXLI/Z5VgYWKY4TdIH+ek=
Received: from molech (dsl-241-125-225.telkomadsl.co.za [41.241.125.225])
	by mail.mene.za.net (Postfix) with ESMTPSA id 2C9B97E4B1
	for <grub-devel@gnu.org>; Tue, 18 Aug 2009 21:30:02 +0200 (SAST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 18 Aug 2009 21:29:50 +0200
User-Agent: KMail/1.9.10
References: <200908171751.57668.michael@gorven.za.net>
	<200908180914.53591.michael@gorven.za.net>
	<4A8AD457.50702@duboucher.eu>
In-Reply-To: <4A8AD457.50702@duboucher.eu>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart12391993.EmL2niQhUU";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200908182129.51528.michael@gorven.za.net>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Crypto Review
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
X-List-Received-Date: Tue, 18 Aug 2009 19:30:10 -0000

--nextPart12391993.EmL2niQhUU
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Tuesday 18 August 2009 18:18:31 Duboucher Thomas wrote:
> Actually, I wanted to know if the code in the mercurial repository was
> the same as the one in the Bazaar repository. The reason is I made
> previously a patch from hg and I do not have what I need to diff the two
> repositories. :|

The Mercurial code is not up to date with the GRUB2 trunk, but is only miss=
ing=20
a minor addition to the new crypto code. I've created a tarball[1] of the=20
latest code if that helps.

Michael

[1] http://michael.gorven.za.net/files/grub2-luks-bzr1636.tar.bz2

=2D-=20
http://michael.gorven.za.net
PGP Key ID 1E016BE8
S/MIME Key ID AAF09E0E

--nextPart12391993.EmL2niQhUU
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASosBL4OxIz1l+OmhAQoQ5Q/9F47rfKSLN7QNiQRWtJue785m2po6CEHf
3Um+OTfHwjURQlw/DsgGi/t4mtnmIF3CiSpFqpiS2xzt8h4hrcDJ2/AvoGLXh6zY
X9DAbuqqo4cQj1J+u9wDGYb4WUpc3a0kJ8yMHa2u7cPK6aM520WcPYF6v1WvFgGK
BzflRBW9f6YYsBIjj1363CkNuMr95vz6f7bPs1DITb7eMZpoU/HpGeVt+NJkL9aG
DR0t6t9ljcpCWZDEOrhf58c+59df4KuXieFI77iyr4cI2oC8yMJ2sq9y5h/hQS2W
8OtUbLY4ZNRmnZAd4dezbKR0x0FRj7G5wJG10/s6TgmQIfyoAz1ukaDMZhsiPhBB
sClxgSh+Bv3n6Ly0vTWJelhWekm4q950qi5ZBrooxTnhXSx2DvGDih28CaHR83bw
YhRdJSnha9bJ2r/a6yTdXPT5uSRGn2NmR0w0WhXBJtP8HpZxizlVxzhp6WkB3pYX
9utj8V1MvbKDCAEhP/V1EQHlY0JNr7cFI5FGeRdcecF7/CtGDeGcfztc2M+rrjKK
5GzTuQMGN815356u+/l7CDU9uLpEl/FxdbYUTUoNR18TEzVIn7S9gVVbxkWphYiv
OTySg1lhXI81wXgDfX/kriN7hqxIhK/xGP7Pst+LRplmEas1yI/tOkP5iml1S2lZ
ydzMfKbLYtE=
=g+QD
-----END PGP SIGNATURE-----

--nextPart12391993.EmL2niQhUU--


