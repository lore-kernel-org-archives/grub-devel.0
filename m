Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jjPCW-0007OU-Hg
	for mharc-grub-devel@gnu.org; Thu, 11 Jun 2020 11:33:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59962)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1jjPCT-0007Mm-AU
 for grub-devel@gnu.org; Thu, 11 Jun 2020 11:33:05 -0400
Received: from cyberdimension.org ([80.67.179.20]:47178
 helo=gnutoo.cyberdimension.org)
 by eggs.gnu.org with esmtps (TLS1.3:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1jjPCP-0008RO-BN
 for grub-devel@gnu.org; Thu, 11 Jun 2020 11:33:04 -0400
Received: from gnutoo.cyberdimension.org (localhost [127.0.0.1])
 by cyberdimension.org (OpenSMTPD) with ESMTP id 1012910d;
 Thu, 11 Jun 2020 15:28:13 +0000 (UTC)
Received: from primarylaptop.localdomain (localhost.localdomain [::1])
 by gnutoo.cyberdimension.org (OpenSMTPD) with ESMTP id b71e1c0a;
 Thu, 11 Jun 2020 15:28:13 +0000 (UTC)
Date: Thu, 11 Jun 2020 17:28:42 +0200
From: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
To: Patrick Steinhardt <ps@pks.im>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, The development of GNU GRUB
 <grub-devel@gnu.org>, John Lane <john@lane.uk.net>
Subject: Re: [PATCH v4][ 5/6] cryptodisk: enable the backends to implement
 key files
Message-ID: <20200611172842.52a3fbeb@primarylaptop.localdomain>
In-Reply-To: <20200608184959.GA896@xps.pks.im>
References: <20200604034324.4565-1-GNUtoo@cyberdimension.org>
 <20200604034324.4565-6-GNUtoo@cyberdimension.org>
 <20200608184959.GA896@xps.pks.im>
X-Mailer: Claws Mail 3.17.5 (GTK+ 2.24.32; i686-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/tR4r89zPZGPyd46s5giK6=H";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Received-SPF: pass client-ip=80.67.179.20;
 envelope-from=GNUtoo@cyberdimension.org; helo=gnutoo.cyberdimension.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/11 11:32:57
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
X-List-Received-Date: Thu, 11 Jun 2020 15:33:05 -0000

--Sig_/tR4r89zPZGPyd46s5giK6=H
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Mon, 8 Jun 2020 20:50:15 +0200
Patrick Steinhardt <ps@pks.im> wrote:

> > +      if (requested_keyfile_size)
> > +	{
> > +	  if (requested_keyfile_size > (keyfile->size -
> > keyfile_offset))
> > +	    return grub_error (GRUB_ERR_FILE_READ_ERROR,
> > +			       N_("Keyfile is too small: "
> > 	  \
> > +				  "requested %" PRIuGRUB_SIZE "
> > bytes, "  \
> > +				  "but the file only has %"
> > PRIuGRUB_SIZE \
> > +				  " bytes.\n"),
>=20
> These trailing backslashes aren't required. C handles strings split
> over multiple lines without any need for escaping.
Thanks, I wasn't sure what to do with them and I assumed they were
there because of the (GNU?) code style, which I'm not familiar with.

Denis.

--Sig_/tR4r89zPZGPyd46s5giK6=H
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEEeC+d2+Nrp/PU3kkGX138wUF34mMFAl7iTaoACgkQX138wUF3
4mNNwQ//Ub9YS4FtxyxBTAimBe2jGvV7YCHt8F5xkcABWs4cGGxxCrLdOpQnGA6z
D19+EtaxXlj20r7o5PXZXwPTLOZkNIAtAm48XJ0OuHi2llvEnXZLabY93vuSiVcs
eiEiBTmgE14A5rJ5Rn8LOLlni5gqLGQO7j6Tt1psRJSY5NcgQTf5I2OTqANXnzDH
tvgXfknzemOA+iRzJP4wmn7eZ3U7oEUjKkUQeV8GecUREmjrOrjwJHlWP4A7vHPQ
xBLn6/1qUqey9dY/LgLecZMFutETuqs1VNKrH6RMi5QRsDHYx+CDHFVgN625srn+
FSCvGsPLPF/4vqL0GCats6rMx4X34pfi4/VeEDq4c+PLBbh7lb5EY85pNMrDFtjK
+VlNSjb78trrpdf7R1fbKcQkRj4J3+xT7YKS8/TZNHGGltoOj6qXbcQbL5Dk5vVM
am6g+cKAxk04g1bMbCcU/aKfAy8a/NcL+YFp3IE5PTpVNJz9Gk8HXlNBUzX/z6hu
0/f40SBuiUPZsQkm+jrOJh2hjW1tlCUJOZBJEAziMqgr8sGzjjLxe6evg924Yu9e
2zZ9rU6AuUI2lDsPaHflihWcyxGGTy9NiTY4CfcW733MzuYAz9h71DqYe3yGDLlm
X3bS6BDCr602ScRquWsNI+zpA1cZrV9jwOQweRNiPGx1oyZTVUc=
=8wOB
-----END PGP SIGNATURE-----

--Sig_/tR4r89zPZGPyd46s5giK6=H--

