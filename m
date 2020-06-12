Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jjfli-0007kf-KV
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2020 05:14:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59586)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1jjflg-0007kP-6q
 for grub-devel@gnu.org; Fri, 12 Jun 2020 05:14:32 -0400
Received: from cyberdimension.org ([80.67.179.20]:47926
 helo=gnutoo.cyberdimension.org)
 by eggs.gnu.org with esmtps (TLS1.3:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1jjfle-000227-7E
 for grub-devel@gnu.org; Fri, 12 Jun 2020 05:14:31 -0400
Received: from gnutoo.cyberdimension.org (localhost [127.0.0.1])
 by cyberdimension.org (OpenSMTPD) with ESMTP id 02d3a1a2;
 Fri, 12 Jun 2020 09:09:36 +0000 (UTC)
Received: from primarylaptop.localdomain (localhost.localdomain [::1])
 by gnutoo.cyberdimension.org (OpenSMTPD) with ESMTP id 8965ba05;
 Fri, 12 Jun 2020 09:09:36 +0000 (UTC)
Date: Fri, 12 Jun 2020 11:11:43 +0200
From: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
To: Patrick Steinhardt <ps@pks.im>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, The development of GNU GRUB
 <grub-devel@gnu.org>
Subject: Re: [PATCH] forgotten in Subject, Was:  v5 for detached headers and
 key files
Message-ID: <20200612111143.0e44833e@primarylaptop.localdomain>
In-Reply-To: <20200612083345.GA834@ncase.pks.intern>
References: <20200611161807.4802-1-GNUtoo@cyberdimension.org>
 <20200612073000.77ca1ae5@primarylaptop.localdomain>
 <20200612083345.GA834@ncase.pks.intern>
X-Mailer: Claws Mail 3.17.5 (GTK+ 2.24.32; i686-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/M6WkRmKps4O6J2/c92JCBGn";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Received-SPF: pass client-ip=80.67.179.20;
 envelope-from=GNUtoo@cyberdimension.org; helo=gnutoo.cyberdimension.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/12 05:14:28
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 12 Jun 2020 09:14:32 -0000

--Sig_/M6WkRmKps4O6J2/c92JCBGn
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Fri, 12 Jun 2020 10:33:45 +0200
Patrick Steinhardt <ps@pks.im> wrote:

> On Fri, Jun 12, 2020 at 07:30:00AM +0200, Denis 'GNUtoo' Carikli
> wrote:
> > On Thu, 11 Jun 2020 18:18:01 +0200
> > Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org> wrote:
> >=20
> > Hi,
> >=20
> > The patches Subject ends up like that because I forgot the PATCH in
> > git format-patch --subject-prefix:
> > > Subject: [v5][ 1/6] cryptodisk: luks: unify grub_cryptodisk_dev
> > > function names
> >=20
> > Do I have to do something about it? Or should I instead leave it
> > like that and hope that people don't filter it out because they
> > don't contain [PATCH].
>=20
> Instead of manually adjusting the prefix, you can just say `git
> format-patch -v5` to set the patch set's version. I noticed that
> earlier but forgot to point this out to you.
Thanks a lot. I'll try it next time as something like that is way more
convenient.=20

It also makes it look always the same instead of having many variations
between things like [PATCH v1][1/3], [Patch v1][1/3], [Patch][v1 1/3],
etc and gets rid of the many half-messed up subject prefixes.

Denis.

--Sig_/M6WkRmKps4O6J2/c92JCBGn
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEEeC+d2+Nrp/PU3kkGX138wUF34mMFAl7jRs8ACgkQX138wUF3
4mPs0g//WGzyMdcwq9g21HAM+zcCw+H1cBAfW7iQu+mkksvaHi30r9gzzDHw1rig
ZA0AQ5GgUwkuAl7QtsSvzn0xHzzr9w0xMPyusH6hxXQSakEvE5B1N1yEeaO/XezG
1sd19jTXqd+tH4SpyOjIU0JqrCTkrTLRg34KWf+NyibEbdtZe+1kR7EiqBpUxyij
WhkKoxIRggKeDCas1hql8LZW+CTGTP53kjRWzvO/+iJyXM2t1febFpBNyX4Dp0k/
MUD3IiR2Hc8gPXG1EjaGTawl4fwMej5ggbiH3GnqgNbkjjIUB98DntRmE9XGxweF
weZEqXApOY/WX0GI1PEGwDNSZGGNFKu2Qp23owh2XlVqXBqISbQUt0DNPBfVICmy
VHxvF7gYGmTbdtQ2LPp05+3Zife5pQ49zzfT572nbYUEPmSFahv/BNj893ymGP68
nPBXL873429NHYF5tsAJB7fRMsCMczS6dW10Q7GngiTkzhVUVf0LQiYi46i6Fo1Z
+74blWGDzO7CEoR1uoiOIkGyR/yZgc0sE1ItPSSW+5SB8bl/Atf0nLAIB/rnrCqq
1EWKiiGiOTtJsmqX2KZ6fLs82kFZdxpXYDWdnztqCArgkonpD1gTr1EoXWy11FSv
Wmgrx5WmFJirU0gRPDxt7v4QCCAOZ0E0MIrnpcC/QLkljvwbzYA=
=ePql
-----END PGP SIGNATURE-----

--Sig_/M6WkRmKps4O6J2/c92JCBGn--

