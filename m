Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP861-0002Bq-5V
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 13:14:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35914)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1jP85y-00028r-6w
 for grub-devel@gnu.org; Thu, 16 Apr 2020 13:14:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1jP85w-0001JY-7u
 for grub-devel@gnu.org; Thu, 16 Apr 2020 13:14:34 -0400
Received: from out3-smtp.messagingengine.com ([66.111.4.27]:35403)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1jP85w-0001JJ-3P
 for grub-devel@gnu.org; Thu, 16 Apr 2020 13:14:32 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id E58955C0312;
 Thu, 16 Apr 2020 13:14:31 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Thu, 16 Apr 2020 13:14:31 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm3; bh=W2Xul5gNV1fl9esq6l791/Z4ZIm
 OI7oJho93YLPOzQQ=; b=IxbR4VA5dx9x4dREWnmz5OL8bd9K59ypai/NWncOksE
 XzCAU0vH3UCI6W4wGHBeO+QFttgcS2eVuE5mSGxTS0LdwhVPX3ldgMK2g+4F5JcB
 XZmhMCSg+ABoUL7sUoj+W8MIoY+EMh3vxE0ahCz+atViOTpHe4+VN57Lm7Q+GFYI
 XmTSYy//kU9FLxZJIyFu+lg/mhimoCp4hBbp0wlSwjM/msi0n8N+ZTZne3Ftx878
 nPc2K0aMJRRcPUSiDAZab44TJcKENCZ0hpiS1jxYuMT6NnYD0Kyr7GhvjF6gNhQs
 acDFahEdQ0qbCwWqRNcx80xBlmzs9o67mCkJitEAVNg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=W2Xul5
 gNV1fl9esq6l791/Z4ZImOI7oJho93YLPOzQQ=; b=GcgVVo8uC8Bjxa10VnbSDX
 58glqKAmLJcujnpMvduocbqpkFNYiVmJ6ylwGFjM3iPut0QTIsvfN0ZT4pBQaE2/
 FOgzPnhg7/n7X0LH0w5tYGwoMfSsweHCFubaCBJ078tsSFP9dhIVGXfN7ZGVSopX
 EOAWYPlOkxy8k6zUyXRrWYRx9FdCUW8+HJEMBf7nvzLOHkkK4mhDtx1kDScUdoSD
 hnYa0LPkqBhXu5bEaOJvSGfSP5dbHBL6kczYvIjZ0cWORvsPXzH/QH3gkvz7m0nF
 R71+81oO5pbTMEuA+Gx0VHxgXvl8sqvhm7DuFC/oHOYAdFG1Ou1NHhqo8Bc+e3XA
 ==
X-ME-Sender: <xms:d5KYXta4nzxy7YX36EldicOt4DmZ9HF1ZAOdsALAUkeIDQQv3sta-w>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrfeehgdduuddtucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeekrdehhe
 drudekfedrjeeinecuvehluhhsthgvrhfuihiivgepudenucfrrghrrghmpehmrghilhhf
 rhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:d5KYXk2t-1qrNb5PWeUiKVUHnzPBW5ZeBnHq7RwOAn0qDGomNChr7Q>
 <xmx:d5KYXgr03iyZvW8O2IrrSpY9PPPg-Nb-LuUlUvGuy4duCvtBfpUiMA>
 <xmx:d5KYXjPLMof1R3D4JlE_lsr-GbSWLdAg3O41J0HULZdFtQXDqP8ZyA>
 <xmx:d5KYXjvIAEhG0aehySN4C3ATVvXi3ZFz_Wk-mSBDG5bNLf1hhe_ZQw>
Received: from vm-mail.pks.im (x4e37b74c.dyn.telefonica.de [78.55.183.76])
 by mail.messagingengine.com (Postfix) with ESMTPA id 7FE6C306005E;
 Thu, 16 Apr 2020 13:14:31 -0400 (EDT)
Received: from localhost (xps [10.192.0.12])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 2c1a827a
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Thu, 16 Apr 2020 17:14:31 +0000 (UTC)
Date: Thu, 16 Apr 2020 19:15:17 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH v2 2/2] luks2: Improve error reporting when recovering keys
Message-ID: <bb91bf5a4d9936a474526dbbaa22134a6a6b705d.1587057064.git.ps@pks.im>
References: <af9432230fb85ee7c3b12b6115f860eaa1b16485.1587032245.git.ps@pks.im>
 <cover.1587057064.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="r5Pyd7+fXNt84Ff3"
Content-Disposition: inline
In-Reply-To: <cover.1587057064.git.ps@pks.im>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 66.111.4.27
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
X-List-Received-Date: Thu, 16 Apr 2020 17:14:35 -0000


--r5Pyd7+fXNt84Ff3
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

While we already set up error messages in both `luks2_verify_key()` and
`luks2_decrypt_key()`, we do not ever print them in the calling function
`luks2_recover_key()`. This makes it really hard to discover why a given
key actually failed to decrypt a disk.

Improve this by including the error message in the user-visible output.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/disk/luks2.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index e3ff7c83d..a48bddf5d 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -610,14 +610,16 @@ luks2_recover_key (grub_disk_t disk,
 			       (const grub_uint8_t *) passphrase, grub_strlen (passphrase));
       if (ret)
 	{
-	  grub_dprintf ("luks2", "Decryption with keyslot %"PRIuGRUB_SIZE" failed=
\n", i);
+	  grub_dprintf ("luks2", "Decryption with keyslot %"PRIuGRUB_SIZE" failed=
: %s\n",
+			i, grub_errmsg);
 	  continue;
 	}
=20
       ret =3D luks2_verify_key (&digest, candidate_key, keyslot.key_size);
       if (ret)
 	{
-	  grub_dprintf ("luks2", "Could not open keyslot %"PRIuGRUB_SIZE"\n", i);
+	  grub_dprintf ("luks2", "Could not open keyslot %"PRIuGRUB_SIZE": %s\n",
+			i, grub_errmsg);
 	  continue;
 	}
=20
--=20
2.26.1


--r5Pyd7+fXNt84Ff3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl6YkqQACgkQVbJhu7ck
PpSAFg/+IDDFipI+nSdsQb9RqdK8SgXhKUA8xCB85VG+BJ2+93ER7tiVnnGZ2aEo
5SjbBSBkQLF62++qwbUFeDIgvRQKv05LeqkNj29r3SfHlgT831E2ZusThfIpc/6s
g2Py1WlL6tX8lH5pwj9Ji9MqosrPe8S7hb5SHXkpHuEOzq0cCeRSspuMMRjD14Iv
YXJqlkeWJiLoEyiX6ogdd+SdeeS0a4IKodvpj/ruKn3JZs7AdAsy9UifZWgY71Zm
xu1l2geuu5VyIa8F2rLxTI4Ko+iwLdht84auhP8EFxuKCo1pMPWlZDzXE+Tvfl3p
gP448iYr6C4EhxJODx5KZFyIztUAPApIhL9pig5wAuiqQTZM9KzIB7lj936hZgUj
HlVDGQ6NA9IfKeHHAW/1pI1CGddS4qUoyiT1oLWTH/Cme8/rfQ3IG6uWPTCIsvdO
6z1cJb2s3R9Vo29a0Qlg4VAbYfi8ZeKbG+rUsC3mZNrxIXiiyIFMb7v1lo/vaISf
2PwzlYRvkQq2y4aEwmQRKr3B03OjQZoNkMYoFhdCvb5Sd2wfZ0SnMP/7hbT7FZ8P
//vCvC2ZaCryGx8aKdzRQyuuMWE3MmrrLMaWslG0IIwuryqqBNhwZwXMHYrpkgKl
9HTwQcMRz/+LpzkYK93VCeOw+bOKCMIteJeDUdMbiqeUDaLrz0M=
=6kC9
-----END PGP SIGNATURE-----

--r5Pyd7+fXNt84Ff3--

