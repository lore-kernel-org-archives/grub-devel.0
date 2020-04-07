Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLqfV-0002PR-5a
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2020 12:01:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45931)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1jLqfS-0002Jo-JV
 for grub-devel@gnu.org; Tue, 07 Apr 2020 12:01:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1jLqfQ-0007La-IE
 for grub-devel@gnu.org; Tue, 07 Apr 2020 12:01:38 -0400
Received: from wout2-smtp.messagingengine.com ([64.147.123.25]:53071)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1jLqfQ-00072y-0V
 for grub-devel@gnu.org; Tue, 07 Apr 2020 12:01:36 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id 912C1625
 for <grub-devel@gnu.org>; Tue,  7 Apr 2020 12:01:33 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Tue, 07 Apr 2020 12:01:33 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:subject:message-id:references:mime-version:content-type
 :in-reply-to; s=fm3; bh=TIcnwigq5GJPm6RiEocmps4CmEBUNh/9/Cz8okan
 mWY=; b=uHsXO/gKu23HwLQYg52HoVuRYPdAkdstxeL2aWMcRqZHqorFQkmw5g6w
 FKgoleykJs61hns2kl4QXWMNtYkon59UIx6Azdju/sVtoZJ47Y3IAIQ0/IF+Lusc
 kpMu1Pq8W3b5kI1SExUppxuap/zUO8duxcfTqrrOvh6w26RCs2NHX0JXk4Fb9gFj
 zz8mW4dYPBVcRzHZCM8bxeH/6/rW4OR8Tb+mX9/jDQ5oR9z1ceHeCyOvE03jOroV
 0POMzHsOOXNvQ3iRK565AL5XdMzq+7iJcJMekUr99qKjvFq6YUazbNe6iDK3jWLY
 yfnzUzV8d4mcX0BDcwrh5QYpw5Uimg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=TIcnwi
 gq5GJPm6RiEocmps4CmEBUNh/9/Cz8okanmWY=; b=RioNW/E/wApoa9HITlcqkF
 GssFTcxNqo2xV1LArm+ex97W0SaN+bRguqUAVDthdHkv5DQ6u6FnZSXLRtSVWunA
 tyMqb+kRgh40eulQZp6azL0ik8Qnpa54TuEW3Jno1z5rZihOLBxECB06TE8mPVsj
 ZX/LwcUjF/3s8w1CfpMz34a9AFwP1gj4TL2zbGhZd5QB5eo7S88u5QhJVuI3k6n6
 KoE9x0gwD6fNz4wnhtKPEVwxFw87719RYIaKxg/4SDon+cNjkfApX1DEJ9dkGJZ4
 JghaK4lh1LN+t9lA+uDH0DYlF2eg33OWQa8wqhLsin83J5XnnDXG9uZ7FlT+DUDQ
 ==
X-ME-Sender: <xms:3KOMXsm2EBqzwHdfmB-_HbUx4lpwmlnuaD0DC8afA2rotAxCk9ZhNw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrudehgdelhecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecunecujfgurhepfffhvffukfhfgggtuggjsehgtderre
 dttddvnecuhfhrohhmpefrrghtrhhitghkucfuthgvihhnhhgrrhguthcuoehpshesphhk
 shdrihhmqeenucfkphepjeejrdduledurddvfeekrdelvdenucevlhhushhtvghrufhiii
 gvpedtnecurfgrrhgrmhepmhgrihhlfhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:3KOMXvO9pXnnzSNBqXQpCbNczNqXfmuT-jcT1B34Jp5fm25BWd1ulg>
 <xmx:3KOMXl5FRbu4yA0SeqdtxmALSCtRGunGz9SzEaTyxMtV19MDj4jZAw>
 <xmx:3KOMXqFsNaZO2rVQ-_3Wfd2hsoJfn7_ZoahdO6N2Hjoh-c-eY9l7Ng>
 <xmx:3aOMXlb_9n3EiBi5oVk4M-yss3fzuf2MqKC-h5hWB1gp06ScHFCwrg>
Received: from vm-mail.pks.im (x4dbfee5c.dyn.telefonica.de [77.191.238.92])
 by mail.messagingengine.com (Postfix) with ESMTPA id A86B93280059
 for <grub-devel@gnu.org>; Tue,  7 Apr 2020 12:01:32 -0400 (EDT)
Received: from localhost (xps [10.192.0.12])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 1801126c
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO) for <grub-devel@gnu.org>;
 Tue, 7 Apr 2020 16:01:32 +0000 (UTC)
Date: Tue, 7 Apr 2020 18:02:23 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Subject: [PATCH 1/2] luks2: Improve error reporting when decrypting/verifying
 key
Message-ID: <fdee16fa3fb46032772c5cf0a454b9e175dc4c62.1586274919.git.ps@pks.im>
References: <cover.1586274919.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="82I3+IH0IqGh5yIs"
Content-Disposition: inline
In-Reply-To: <cover.1586274919.git.ps@pks.im>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.25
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
X-List-Received-Date: Tue, 07 Apr 2020 16:01:40 -0000


--82I3+IH0IqGh5yIs
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

While we already set up error messages in both `luks2_verify_key()` and
`luks2_decrypt_key()`, we do not ever print them. This makes it really
hard to discover why a given key actually failed to decrypt a disk.

Improve this by including the error message in the user-visible output.
---
 grub-core/disk/luks2.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 65c4f0aac..58ac7bae1 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -487,7 +487,7 @@ luks2_decrypt_key (grub_uint8_t *out_key,
   ret =3D grub_disk_read (disk, 0, k->area.offset, k->area.size, split_key=
);
   if (ret)
     {
-      grub_dprintf ("luks2", "Read error: %s\n", grub_errmsg);
+      grub_error (GRUB_ERR_IO, "luks2", "Read error: %s\n", grub_errmsg);
       goto err;
     }
=20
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
2.26.0


--82I3+IH0IqGh5yIs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl6MpA8ACgkQVbJhu7ck
PpQeOw//SGv5kxn2NyrB3L9OoID1fO6+9Iw6J5iiWT18cbyBLHA5BISS9ZfzUn89
mBXEUtGEvkZ88UCdkQJr9QIuscX5vBhLcgPAghcjrX5/wv7AMeL7HaaTU6UJx2iv
gxM+esrkGZfZYzeZ5z4/WednYDGHXQw7bAW3q//lVGSOaW/6XTHP/BtVHeZCpjVg
Lg/rCdYNdd5pahb12nZLhsCn2mYlTSgq0oG0s3Knmde+5on++pNl5Ffzj5hOr8tJ
4RJAAbluDQVFn5Y2MSEvTpxxzGVUioflKRhtxDpy7jcAqzQmntQ4rSOGGWZxrMHs
ziQPvKkWpGnY/AntGfsDOqeZMspZ6eoWT9bLzuIs/F8m40al4TGFtR2PNDki2neT
SnbaNerCdE99MVgJ8gsH9pAFzmTW/gEItvEaHAPjjaiNEWeTzUnSF9k5iOWlWS3a
5VfJYq2UBf3AZQh4rBfADpNAWD4BIU4HCbGvWHV7K4RwfVt5ggoRxBR4XV9Z+fGV
TlWqBNkm/maYP8BiBmslsKFkvVomB/DmavMKNBtjPPt1Cl9UZnjDV3DDwmw196w2
n6zh6A4/M0UgWNvfBL29WZOevFSgie6uOR8MA7fNnVAs9uzC09qw5GK2MUbfnbFS
WkqUTpDZnBh7YtZOi32lp3rkGpoeoq/6ZFQZ1luPw9638/slGnM=
=BHnD
-----END PGP SIGNATURE-----

--82I3+IH0IqGh5yIs--

