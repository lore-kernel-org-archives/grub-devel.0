Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FoVGv-0001iW-4p
	for mharc-grub-devel@gnu.org; Thu, 08 Jun 2006 20:54:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FoVGt-0001iJ-Ri
	for grub-devel@gnu.org; Thu, 08 Jun 2006 20:54:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FoVGr-0001hw-LU
	for grub-devel@gnu.org; Thu, 08 Jun 2006 20:54:43 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FoVGr-0001ho-Fi
	for grub-devel@gnu.org; Thu, 08 Jun 2006 20:54:41 -0400
Received: from [85.25.136.128] (helo=delta357.server4you.de)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1FoVOn-00061s-Bh
	for grub-devel@gnu.org; Thu, 08 Jun 2006 21:02:53 -0400
Received: from pd9e902fc.dip0.t-ipconnect.de ([217.233.2.252]
	helo=[192.168.178.170]) by delta357.server4you.de with esmtpsa
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.62)
	(envelope-from <mario@emmenlauer.de>) id 1FoVGn-0006Of-68
	for grub-devel@gnu.org; Fri, 09 Jun 2006 00:54:37 +0000
Message-ID: <4488C6CB.4080303@emmenlauer.de>
Date: Fri, 09 Jun 2006 00:54:35 +0000
From: Mario Emmenlauer <mario@emmenlauer.de>
User-Agent: Thunderbird 1.5.0.2 (X11/20060516)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4486048D.30405@emmenlauer.de>	<87k67txs3j.wl%jeroen@vrijschrift.org>	<4486FA90.6020604@emmenlauer.de>
	<873bef8g0g.wl%jeroen@vrijschrift.org>
In-Reply-To: <873bef8g0g.wl%jeroen@vrijschrift.org>
X-Enigmail-Version: 0.94.0.0
OpenPGP: url=http://data.marssoft.de/PublicKeySignature-new.txt
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-SA-Exim-Connect-IP: 217.233.2.252
X-SA-Exim-Mail-From: mario@emmenlauer.de
X-SA-Exim-Version: 4.2.1 (built Mon, 27 Mar 2006 13:42:28 +0200)
X-SA-Exim-Scanned: Yes (on delta357.server4you.de)
Subject: Re: making grub completely silent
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
X-List-Received-Date: Fri, 09 Jun 2006 00:54:44 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1


Hello,

this is a continued thread from bug-grub@gnu.org. I have taken
it here (thanks Jerome) where it seems to suit better.

A short abstract:
I'd like to have an option to make grub be less verbose.
I was thinking about an numeric verbosity level that would
control how 'severe' a message needs to be to be shown.

I spent an hour thinking how to convince you that this will
prove useful, and wrote a long and boring passage :-)

The short essence is: why not? I'm creating an embedded device,
and the message just bugs me. Other users might agree. Maybe
not. But I would implement it myself, and unless you mind the
ten to fifteen lines of extra code I hope you will think about
taking it into grub? It would supersede the 'silent'-function,
so it might even make some code redundant.

I'm hoping for a discussion and for some guidance on how you
would want it implemented.

Cheers,
  Mario Emmenlauer
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.3 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iD8DBQFEiMbLzxGsM4+WvrURAiLtAJwLAhCdCT8NMX2eGoQSgOToBGIKSwCfXLsj
9Euwpt9o6u5o6Ddh7DVtwz0=
=Ia7B
-----END PGP SIGNATURE-----


