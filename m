Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdIuc-0006C0-IJ
	for mharc-grub-devel@gnu.org; Tue, 18 Aug 2009 03:15:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdIua-0006BK-6d
	for grub-devel@gnu.org; Tue, 18 Aug 2009 03:15:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdIuW-0006A4-RM
	for grub-devel@gnu.org; Tue, 18 Aug 2009 03:15:15 -0400
Received: from [199.232.76.173] (port=52016 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdIuW-0006A0-Mr
	for grub-devel@gnu.org; Tue, 18 Aug 2009 03:15:12 -0400
Received: from mx20.gnu.org ([199.232.41.8]:35990)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <michael@gorven.za.net>)
	id 1MdIuW-0005st-5j
	for grub-devel@gnu.org; Tue, 18 Aug 2009 03:15:12 -0400
Received: from mammon.mene.za.net ([78.46.253.195] helo=mail.mene.za.net)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1MdIuU-0002rH-VA
	for grub-devel@gnu.org; Tue, 18 Aug 2009 03:15:11 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id 301937E68E
	for <grub-devel@gnu.org>; Tue, 18 Aug 2009 09:15:02 +0200 (SAST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=LCZkKljkUmHTR
	uHbRF3pnRiNiHI=; b=VfyqwkC94tSutfAlCrj1CpoWD4Xmt2iJnI++vaCFIr2P8
	i4IS4BvCUJIeVLRQMZqBNV6Bh+gAcGJVFI4QO31Xea2AOPbRcgEMxzFUssjYxoh+
	OykfGNUTlcqTsQs8Hv1DKxhR7ZTuiGh19K/4klx5ScvFWjzWGSYZtt9EjS4GME=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=QIM1J8q
	cEPufuJk+S5X6HKmxlw49cwy+0Qkn7edW0KXSaF+R+gWTeugh+9jIx++Vsnh34VM
	WCfMOJl+lWYZxMNBc+tXCyTGzFEdWa5ZcOpqqYW2A5qioXd35wTFK5LLcSarUmd9
	EakjTtUspzZ9ifNPKZW1pqbJSwZmfr86FsTM=
Received: from molech (dsl-241-125-225.telkomadsl.co.za [41.241.125.225])
	by mail.mene.za.net (Postfix) with ESMTPSA id 8C4C17E4B1
	for <grub-devel@gnu.org>; Tue, 18 Aug 2009 09:15:01 +0200 (SAST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 18 Aug 2009 09:14:46 +0200
User-Agent: KMail/1.9.10
References: <200908171751.57668.michael@gorven.za.net>
	<4A89902B.10406@duboucher.eu>
In-Reply-To: <4A89902B.10406@duboucher.eu>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1551601.ybGXqARNJZ";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200908180914.53591.michael@gorven.za.net>
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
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
X-List-Received-Date: Tue, 18 Aug 2009 07:15:16 -0000

--nextPart1551601.ybGXqARNJZ
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Monday 17 August 2009 19:15:23 Duboucher Thomas wrote:
> I have a stupid question .... what's the difference between the tip in
> your Mercurial repository[1] and the head in your Bazaar repository[2]?

The Mercurial repo is deprecated. I'll actually remove it.

=2D-=20
http://michael.gorven.za.net
PGP Key ID 1E016BE8
S/MIME Key ID AAF09E0E

--nextPart1551601.ybGXqARNJZ
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASopU7YOxIz1l+OmhAQqlug/6AlRhPoVqAIb/SIQW51Jk9RMDort5fMXW
Pf2tfsr+Ct9iifMWRE6tZWIiLWYUiTcdsEPA21PMCGdrH2lUX6xyDg7xvO0B45Og
0dXZ8EeKZuVmJecL5MCbFjyBdA7iGHnn+une50E/4G66l2wxsBEZzTguPXp/cntt
Q5Em6m4tDJh/Tj23ZGJxe7Y5XtdmoA164KPSlcEglXOqxGKHu7xxkhQV9GwLEymD
1Ab82hyCOxXT11YKbk847oJJtnYw5GUFKlOC/Roq4rSlst4dI472IZ+VB26lt7kM
92irYLyPDLODnB3OnzQi7+mtYM1JaniFDi4Reu48rPbU/1q1J6p/Xz2zjGJBmjZm
7fQJZj+43Q2zLbZLrgYL3+obxGJQ1dXyWuqHnpXo8EJWD0gt213o6DqDCFPbt4Ts
bK+6qOLbKcp43JxTi3BgyZOJ87V80gy8PFhkeAstwC4nRofr9bjvc+rvOkIkzqNM
EAR9W/jE3FrfY1wZ+PidwHV/owytH19AhzfxQSJQWJPFbjuiaHvGxiYyq63QIzzs
Uq4Is/AsbHRosItOOZr3HdscK7QF6AGyF5aPVffXK1ij39ZWI31UCvDjo9WYquH0
Oh+gH51DijRAkeGmSSG4f6lY35C8b8HM4IsG6AbQ6v9RGAlNziHji9wtgN3S0A70
TxzWCqwjvhI=
=uGWK
-----END PGP SIGNATURE-----

--nextPart1551601.ybGXqARNJZ--


