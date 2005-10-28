Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EVTnA-0002y6-R6
	for mharc-grub-devel@gnu.org; Fri, 28 Oct 2005 08:57:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EVTn8-0002xo-Ub
	for grub-devel@gnu.org; Fri, 28 Oct 2005 08:57:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EVTn5-0002xK-Vv
	for grub-devel@gnu.org; Fri, 28 Oct 2005 08:57:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EVTn5-0002x9-ER
	for grub-devel@gnu.org; Fri, 28 Oct 2005 08:57:03 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EVTn5-0003O7-IB
	for grub-devel@gnu.org; Fri, 28 Oct 2005 08:57:03 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j9SCv0ci017512
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 28 Oct 2005 13:57:01 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EVTn0-0002TK-3J
	for grub-devel@gnu.org; Fri, 28 Oct 2005 13:56:58 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Fri, 28 Oct 2005 13:56:58 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 28 Oct 2005 13:56:54 +0100
User-Agent: KMail/1.8.2
References: <20051027120427.19262.qmail@web53006.mail.yahoo.com>
	<87k6fyopyr.fsf@student.han.nl> <43610FFA.3010407@gmail.com>
In-Reply-To: <43610FFA.3010407@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart2250926.2o3Aklls8L";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200510281356.55959.T.E.Baldwin99@members.leeds.ac.uk>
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
X-List-Received-Date: Fri, 28 Oct 2005 12:57:07 -0000

--nextPart2250926.2o3Aklls8L
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Thursday 27 Oct 2005 18:35, Vladimir Serbinenko wrote:
> >So what needs to be done is place an image back once in a while.  It
> >should be possible to create a GRUB command for that, I guess. :-)
>
> Why a command? A better way, IMO, is using some variables stored in file.
> It could be presented as array SAVED_INTEGER of integers and SAVED_FLAGS
> of flags.

An even better way would be to store environment variables in a file. That =
way=20
you could for example store a cache of drive names, or any set of strings.


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart2250926.2o3Aklls8L
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDYiAXjXSPyZ9/z+QRAgyrAKDgUY6085/TAZDFz4a2Rqwvzt0BlQCfQVXY
Ve/J0Vq3b8ugg+QNMQ8b8/I=
=7BKB
-----END PGP SIGNATURE-----

--nextPart2250926.2o3Aklls8L--


