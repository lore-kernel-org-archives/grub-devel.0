Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OUl85-0003IP-GX
	for mharc-grub-devel@gnu.org; Fri, 02 Jul 2010 14:38:25 -0400
Received: from [140.186.70.92] (port=51915 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OU6EL-0005Ss-Hn
	for grub-devel@gnu.org; Wed, 30 Jun 2010 18:58:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <sean@seanius.net>) id 1OU6EK-0004A0-9q
	for grub-devel@gnu.org; Wed, 30 Jun 2010 18:58:09 -0400
Received: from cobija.connexer.com ([66.93.22.232]:54458)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <sean@seanius.net>) id 1OU6EK-00049j-63
	for grub-devel@gnu.org; Wed, 30 Jun 2010 18:58:08 -0400
Received: from rangda.stickybit.se (h-234-204.A189.priv.bahnhof.se
	[81.170.234.204])
	by cobija.connexer.com (Postfix) with ESMTPA id AE81930092;
	Wed, 30 Jun 2010 18:58:05 -0400 (EDT)
Received: by rangda.stickybit.se (Postfix, from userid 1000)
	id 43CC0FFF5; Thu,  1 Jul 2010 00:58:04 +0200 (CEST)
Date: Thu, 1 Jul 2010 00:58:04 +0200
From: sean finney <seanius@seanius.net>
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Message-ID: <20100630225804.GC12636@rangda.stickybit.se>
References: <20100506224911.GA3030@rangda.stickybit.se>
	<20100509214225.GA3504@rangda.stickybit.se>
	<20100602224132.GA4799@rangda.stickybit.se>
	<20100603184103.GA3108@rangda.stickybit.se>
	<4C298511.10304@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="oTHb8nViIGeoXxdp"
Content-Disposition: inline
In-Reply-To: <4C298511.10304@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Mailman-Approved-At: Fri, 02 Jul 2010 14:38:24 -0400
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	sean finney <seanius@debian.org>, 574863@bugs.debian.org
Subject: Re: [PATCH] Updated fix for Debian Bug#574863: boot failure with
 lvm2 and snapshot volumes
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 30 Jun 2010 22:58:14 -0000


--oTHb8nViIGeoXxdp
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

hi there,

On Tue, Jun 29, 2010 at 07:30:57AM +0200, Vladimir '=CF=86-coder/phcoder' S=
erbinenko wrote:
> I've cleaned up your patch using my more generic string parsing
> functions. Could you test attached patch?

i read over the patch and it looks good.  i've just tested the patch
and grub-install, grub-mkconfig, and all the underlying calls to
grub-probe work without problem, and the system happily boots with active
lvm snapshots.  so i think the patch is good from a testing perspective
too.


	sean

--oTHb8nViIGeoXxdp
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iD8DBQFMK8v8ynjLPm522B0RAgyAAJ9yunRfvdRmlPj75JFxxOLCdG43PQCeOpBv
zAVzB7R1DVjWu9Ne1F+68a4=
=09yD
-----END PGP SIGNATURE-----

--oTHb8nViIGeoXxdp--

