Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Me2GL-0006yj-OK
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 03:40:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Me2GK-0006xU-5Y
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:40:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Me2GJ-0006xE-Nh
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:40:43 -0400
Received: from [199.232.76.173] (port=54399 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Me2GJ-0006xB-Kw
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:40:43 -0400
Received: from mx20.gnu.org ([199.232.41.8]:31590)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <michael@gorven.za.net>)
	id 1Me2GJ-0001YN-78
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:40:43 -0400
Received: from mammon.mene.za.net ([78.46.253.195] helo=mail.mene.za.net)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1Me2GI-00024E-CW
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:40:42 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id 41DF57E2F6
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 09:40:41 +0200 (SAST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=oCB5z7GAtSQl0
	o+AZsDO3tHl110=; b=c+h0dYPvrm/F0r1NMO+aw5ABf67DNSvTFNx1+NrTOf/UZ
	OQ1WIVkfnl7kvcZ9xJDqJwZGn3rCxyE2glNzX+GK1u7CJn8zsVv0bDzMZDWWcg2Y
	h1Y/SwfYQGMqFV6z+I4xIv4PQal4vEjGYeGSJe/ioQo2yDE1tM2OAvL7M9k62M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=Tu2ANQM
	lLCNY2napCDdVRki65Eq6s5V4S1KkqhfX6IAgEH8415qcmtn5RwADiA841n+Zcks
	olyAeFCllyd8sTnvpE4IvGnVSmwN+1N0gWDzNtzAQwSsUGD4OUn5rs88RgCZOiE7
	LmixH1yf2u5vfhWjl8BiKp7nvCKYniDBafjc=
Received: from molech (dsl-241-125-225.telkomadsl.co.za [41.241.125.225])
	by mail.mene.za.net (Postfix) with ESMTPSA id C8A8B7E2EE
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 09:40:40 +0200 (SAST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 20 Aug 2009 09:40:34 +0200
User-Agent: KMail/1.9.10
References: <4A8BDB5B.5000407@labri.fr> <4A8C6293.7030102@duboucher.eu>
	<d7ead6de0908191344y2b9e59cfk26a69da6817c37dd@mail.gmail.com>
In-Reply-To: <d7ead6de0908191344y2b9e59cfk26a69da6817c37dd@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1265357.csMmct8Eoo";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200908200940.34656.michael@gorven.za.net>
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Thu, 20 Aug 2009 07:40:44 -0000

--nextPart1265357.csMmct8Eoo
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Wednesday 19 August 2009 22:44:18 Vladimir 'phcoder' Serbinenko wrote:
> But why can't I generate my keys on first use? Or why do I need
> manufacturer's signature?

You don't.

=2D-=20
http://michael.gorven.za.net
PGP Key ID 1E016BE8
S/MIME Key ID AAF09E0E

--nextPart1265357.csMmct8Eoo
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASoz98oOxIz1l+OmhAQrzjw/9HXg7zYNmVKvvPjFxlSm14ZcKZmHQxSeg
F7bouAm9eY7M2uKgCU9qP/dVcPISXpQaj5rTLVckvDK6dERhcZBN8KQYccgZl2sn
/QzRi+2YHJ2lNPJbSCAZXgC0uw0EVEyu9VE4OipOjWiSMlKxMFNAS0VFJIi0lqb3
2tzcRrqZ5Zd1srCYzye7xU7+VMchqsRI4Ut10wlWcEotdgu6tuKTJ8AL3RTtW3MH
Us3LamFFlWKBqtTHzuvy2Hy/fWz1CqtLb2P8oU+AD178FbeMCzYjJR+3xy3uRnWW
7AqQw88RPZ50GqSiWibd/7Egrdo/LnHMPH/Cjr8Zc6WDp07bsdS6o2Kr1VZb+9QS
hUEFEITpct8lLWa7tq3LRCUzLY+dxXxjoFw/7f/wA1usEDybdCmwFdUDBGJcAAAO
UAMRktio3zol74gerZ866WBmcfEGdi/AWhkCLyNeSGp4XeYZEg1PEZROE+RutKwf
lWND+7UQb4Aid0aHQn7rjc8s0ECIRcNgGfhVyo45QL8VgmM6Ey2Rpl7/2IHB3nc6
MApHW9Gmm8DSWJ0ZSXEhfQ1U2shwaLDNmv9CB7/Vbvya0jmMwtApN5tMX8HMVDmb
SVjua6vTvjXuYo6FPUNFstMMCBZzsGtjwDh882fvlREXTT+lL2ipEFSWjCGUgwM2
tytYyZpsmQg=
=Syeh
-----END PGP SIGNATURE-----

--nextPart1265357.csMmct8Eoo--


