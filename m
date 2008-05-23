Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JzdTx-0000FS-R2
	for mharc-grub-devel@gnu.org; Fri, 23 May 2008 16:03:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JzdTw-0000FN-PV
	for grub-devel@gnu.org; Fri, 23 May 2008 16:03:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JzdTv-0000FA-CK
	for grub-devel@gnu.org; Fri, 23 May 2008 16:03:16 -0400
Received: from [199.232.76.173] (port=55414 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JzdTv-0000F7-7v
	for grub-devel@gnu.org; Fri, 23 May 2008 16:03:15 -0400
Received: from py-out-1112.google.com ([64.233.166.180]:34636)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1JzdTu-0000VY-TS
	for grub-devel@gnu.org; Fri, 23 May 2008 16:03:15 -0400
Received: by py-out-1112.google.com with SMTP id p76so442754pyb.1
	for <grub-devel@gnu.org>; Fri, 23 May 2008 13:03:12 -0700 (PDT)
Received: by 10.65.81.9 with SMTP id i9mr3414274qbl.8.1211572991992;
	Fri, 23 May 2008 13:03:11 -0700 (PDT)
Received: from molech ( [41.241.52.170])
	by mx.google.com with ESMTPS id e10sm5418476qbe.24.2008.05.23.13.03.10
	(version=SSLv3 cipher=RC4-MD5); Fri, 23 May 2008 13:03:11 -0700 (PDT)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 23 May 2008 22:02:53 +0200
User-Agent: KMail/1.9.9
References: <ed88bdf20805230650j6540449h34a7d53eb9e33a7e@mail.gmail.com>
In-Reply-To: <ed88bdf20805230650j6540449h34a7d53eb9e33a7e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1306208.Ve9iYU0j8s";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200805232203.00323.michael@gorven.za.net>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [RFC] Grub2 lock and password implementation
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
X-List-Received-Date: Fri, 23 May 2008 20:03:16 -0000

--nextPart1306208.Ve9iYU0j8s
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Friday 23 May 2008 15:50:53 Julien Ranc wrote:
> method handler that registered with this name. It could be, for
> example "plain" for plain texts, "md5", "sha256", etc.

I am currently implementing support for LUKS encrypted partitions in GRUB a=
nd=20
have working SHA1, SHA256 and SHA512 modules. It would make sense to use=20
those instead of reimplementing them. I can add an MD5 module fairly easily=
,=20
and restore SHA224 and SHA384 functions if necessary.

Michael

=2D-=20
http://michael.gorven.za.net
PGP Key ID 6612FE85
S/MIME Key ID D33AEB31

--nextPart1306208.Ve9iYU0j8s
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBINyL0O9SWvWYS/oURAtcjAKCRR9QDV6Abh+tBqqeanT5PmDfJOgCgrxn1
2StJP96QoxHvFRp3iPe9a2Q=
=egwV
-----END PGP SIGNATURE-----

--nextPart1306208.Ve9iYU0j8s--


