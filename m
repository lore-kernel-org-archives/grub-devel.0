Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MB8Er-00024I-RH
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2009 10:11:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MB8En-00021h-W1
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:11:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MB8El-0001yt-L5
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:11:41 -0400
Received: from [199.232.76.173] (port=37349 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MB8El-0001yV-8q
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:11:39 -0400
Received: from mammon.mene.za.net ([78.46.253.195]:53507 helo=mail.mene.za.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1MB8Ek-00073I-UO
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:11:39 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id 2D5447EA6C
	for <grub-devel@gnu.org>; Mon,  1 Jun 2009 16:11:35 +0200 (SAST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=1xGJrkY1GGzqh
	ND3YBLxbKvX6Sc=; b=nA5RUDF08cTfI6fzIEttZeWPDLhCRMnkhhcK2DmAxD+vz
	S+VeQKkn32Od4adIpELT22uUtfFEJUcHYzzurS4RNh1R8N9QRLyegWvpOU6UCfKA
	i3Cvr2HVfmaOpLxxJflxNW+B9BOSJog2YsQcmOetNMMxpf4hP4cFUgDFdPiAgo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=UNFnYN1
	S0uH6bYFt9YNwx870MAP2BpkWiOJri3ohwZP+Ws1q72u/cDOSzPEZp7TQWtKha+3
	eNOCowfrLrvU5aNUCDQnvSKo4Fqa7dxyWHWNyAYPCk2ex5zP0vDDZxgNF90nz7/k
	xJbQegeWmHAUMoJmCY86LAPX5YUXr1yNPFWo=
Received: from molech (dsl-241-97-48.telkomadsl.co.za [41.241.97.48])
	by mail.mene.za.net (Postfix) with ESMTPSA id A52FB7EA44
	for <grub-devel@gnu.org>; Mon,  1 Jun 2009 16:11:34 +0200 (SAST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 1 Jun 2009 16:11:55 +0200
User-Agent: KMail/1.9.10
References: <1243863443.11160.10.camel@mj>
In-Reply-To: <1243863443.11160.10.camel@mj>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart2004088.U70to2EFqK";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200906011612.03884.michael@gorven.za.net>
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
X-List-Received-Date: Mon, 01 Jun 2009 14:11:42 -0000

--nextPart2004088.U70to2EFqK
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Monday 01 June 2009 15:37:23 Pavel Roskin wrote:
> My git mirror git://repo.or.cz/grub2.git should be up-to-date, as it was
> mirrored by a cron job twice an hour.

I have a Bazaar repo up to r2240 (2009-05-28 22:08:33) and a Mercurial repo=
 up=20
to r2238 (Tue May 26 23:19:42) if it helps.

Michael

=2D-=20
http://michael.gorven.za.net
PGP Key ID 6612FE85
S/MIME Key ID AAF09E0E

--nextPart2004088.U70to2EFqK
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBKI+GzO9SWvWYS/oURAgwWAJ0anxXtAI2z5NuKvIhtvmuxgHIs8ACgm4ea
kZS9zt0mO2VqVsGsdkjrp20=
=m91R
-----END PGP SIGNATURE-----

--nextPart2004088.U70to2EFqK--


