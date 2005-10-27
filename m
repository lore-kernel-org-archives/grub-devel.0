Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EVEJW-000510-GE
	for mharc-grub-devel@gnu.org; Thu, 27 Oct 2005 16:25:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EVEJT-0004yO-T6
	for grub-devel@gnu.org; Thu, 27 Oct 2005 16:25:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EVEJS-0004wO-0k
	for grub-devel@gnu.org; Thu, 27 Oct 2005 16:25:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EVEJR-0004wA-T9
	for grub-devel@gnu.org; Thu, 27 Oct 2005 16:25:25 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EVEJR-00041C-LA
	for grub-devel@gnu.org; Thu, 27 Oct 2005 16:25:25 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j9RKPLci015101
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 27 Oct 2005 21:25:23 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EVEJL-0003cx-Ts
	for grub-devel@gnu.org; Thu, 27 Oct 2005 21:25:20 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Thu, 27 Oct 2005 21:25:19 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 27 Oct 2005 21:25:10 +0100
User-Agent: KMail/1.8.2
References: <20051027160339.80818.qmail@web53009.mail.yahoo.com>
In-Reply-To: <20051027160339.80818.qmail@web53009.mail.yahoo.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart47109996.yCUfAtsih9";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200510272125.17420.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: Re: Automatic backup with grub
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
X-List-Received-Date: Thu, 27 Oct 2005 20:25:28 -0000

--nextPart47109996.yCUfAtsih9
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Thursday 27 Oct 2005 17:03, E Leibovich wrote:
> As I'm planning to use it as a recovery console I
> prefer loading linux won't be dependable of loading
> windows, but that it'll be loaded on its on each week
> or each 10 boots. It seems to me that grub requires a
> very small patch in order to make partitionX loaded 10
> times and then to go back to default - am I correct?

No, you can use GRUB Legacy's savedefault command. See:
http://www.gnu.org/software/grub/manual/grub.html#Booting-once_002donly

That way requires 10 menu entries for booting Windows.


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart47109996.yCUfAtsih9
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD4DBQBDYTetjXSPyZ9/z+QRAnw3AJdGf+tofD65PTJWxcws96e1Dk80AJ4wgWNU
MAe8mGcyhaHKSCDJKv8Y1A==
=Vk9E
-----END PGP SIGNATURE-----

--nextPart47109996.yCUfAtsih9--


