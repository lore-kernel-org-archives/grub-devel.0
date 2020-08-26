Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kAqXB-0006uW-44
	for mharc-grub-devel@gnu.org; Wed, 26 Aug 2020 04:11:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60992)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kAqX9-0006t2-Ne
 for grub-devel@gnu.org; Wed, 26 Aug 2020 04:11:51 -0400
Received: from wout1-smtp.messagingengine.com ([64.147.123.24]:55721)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1kAqX7-0005Oq-9S
 for grub-devel@gnu.org; Wed, 26 Aug 2020 04:11:51 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id DF66810AE;
 Wed, 26 Aug 2020 04:11:47 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Wed, 26 Aug 2020 04:11:48 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=tqeOBis1jkBIX2nbGrfVbxE7nHp
 9phaSPA1DAptedz0=; b=Mw9ae1il74dAzKP5nJ8qsK3kZ+IGwXnqa8Mks7EuM9S
 7IBMCYkWFFA8WmySz1hFT5NQXmodeJtRiAqb7POz0X/O2CZ7AKevuIaWCAFtMBpA
 0bg3bKBVh6q5iYHNLvqgqFqCgKi4ErYlhTHu8nUU9RCVdrCJC5Zzds43QdS2BokA
 Q5n25/k/AU5dWPgvjD+uI6eNMKZc5AXBs95xWH7FRq2o61DcvFkcSENRkCKTHBST
 upqHPgbUqlwrb2mu69pJw+LQBUPpeUEzt5m1Hnr/wJN01PlQxODOpOtm6ADPluTn
 yTQncH6LBQXTLjFYskkOUQr1knuwYHSV+bVPx0YcTUQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=tqeOBi
 s1jkBIX2nbGrfVbxE7nHp9phaSPA1DAptedz0=; b=Bj0QZIRok5VViFyisBDH6R
 C539MVOP1fkT6fdNo28DwPwE0uwJO4Kppw+YDFAbxLyAEMOYnRaq3N77aRJTzVzs
 YV7Z0+rWXMz0Uygc8116p7V8pK3RMoINmaK0dn7spnnBg+iyJluDTJA1xvNH0mb/
 1q89XmqfRq7oHODiNvpykKHz6Z6DqYmfSCussRdV8kOsSKK+OlRXDsDeW8ud/wad
 IMVI1os+m2JgVTrYR67gtxrlX7LxnB1KdyxsT2iUfVj7zmQbJMx4GaL97IR+eZwi
 Jsheik8ekJGsGvQlmV3uKFffU4CXq0+TaszN3ZVKkYOsYHTxVJZ36483IINv7z1A
 ==
X-ME-Sender: <xms:QxlGX22OGnFe2HlLE_8AdJ0jumSb6kslQHWyxUW53HQNMSqOmH0iYw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduiedruddvvddgtdduucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeehgefhtdefueffheekgfffudelffejtdfhvdejkedthfehvdelgfetgfdvtedthfen
 ucfkphepkeelrdduvddrfeekrddvfeeinecuvehluhhsthgvrhfuihiivgepheenucfrrg
 hrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:QxlGX5Guth4Q7DuPIsJwUYxlXAv2Qe_irWBIS4pS8-CmdlbNwo8HSg>
 <xmx:QxlGX-7xqtd8L2PzcLEzz9UG8gJVtOI68sD0I67w0jCLHh7MutdS0Q>
 <xmx:QxlGX31CcBkh22LpDhy2-Qcfv86NHBcapTyRnVPeLkDDKLN4thiMKA>
 <xmx:QxlGX8Me_-q7UjJoNcccP_PhnkQ-jQhCH-rFKzi9DCB48lp1yURIfw>
Received: from vm-mail.pks.im (x590c26ec.dyn.telefonica.de [89.12.38.236])
 by mail.messagingengine.com (Postfix) with ESMTPA id BAD6B328005E;
 Wed, 26 Aug 2020 04:11:46 -0400 (EDT)
Received: from localhost (xps [10.192.0.12])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id a3dbc906
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Wed, 26 Aug 2020 08:11:45 +0000 (UTC)
Date: Wed, 26 Aug 2020 10:13:44 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Denis GNUtoo Carikli <GNUtoo@cyberdimension.org>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v2 5/9] luks2: Improve error reporting when
 decrypting/verifying key
Message-ID: <7dbfad5683f1486044f477c5a5442af463251aa6.1598429170.git.ps@pks.im>
References: <cover.1598179677.git.ps@pks.im> <cover.1598429170.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="2fHTh5uZTiUOsy+g"
Content-Disposition: inline
In-Reply-To: <cover.1598429170.git.ps@pks.im>
Received-SPF: pass client-ip=64.147.123.24; envelope-from=ps@pks.im;
 helo=wout1-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/26 03:16:08
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 26 Aug 2020 08:11:52 -0000


--2fHTh5uZTiUOsy+g
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

While we already set up error messages in both `luks2_verify_key()` and
`luks2_decrypt_key()`, we do not ever print them. This makes it really
hard to discover why a given key actually failed to decrypt a disk.

Improve this by including the error message in the user-visible output.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/disk/luks2.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 5f15a4d2c..26e1126b1 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -612,14 +612,16 @@ luks2_recover_key (grub_disk_t disk,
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
2.28.0


--2fHTh5uZTiUOsy+g
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl9GGbcACgkQVbJhu7ck
PpTZoA//XnMxZ5pCcKnztszWet+07PbV/eE8OZCWVj4pzSEIwzJWt6UpMBcw+9LV
Ys8bct2DoGKRjSmhyJCUIPWA4GmIgyqPhgbFw7anszbHmQ0d9GSmUawImiq1PsMe
4OYIfFcPHkgRrRUKybbWpsNC5KjDI9heEjowopnqfjwkXbvrRP9jCr6/9UhXzJ9k
5guqm3yuNKccjFZA+jyIh5jXdNglrULJMNT/AlfCX3ycCGrHz5KvENuCvT7v56ar
fQR7DIqC1S7wFC5S1zAxrn4bIkWTDJYyyz9P/ejLdDrdG207PAT6NriOfEH4xYI+
O+hAODoY38j6Xh5yCC2ZRsGXLpP+wBaKvh3Dg9x64y1w4tYcBeS8U3sW66w3AQIJ
MS6UTyWAjK+oqsa5ezKDNa1WS3UY61vYzn+FsO9QPuA0TJ1jCya2AtLT6uZoSPIP
WGEJQYX1wW4fYolH/2ZUcekWzcFdaSyxxu/kNQOhX6kw39hHjwKFXAgoGp0k743M
kNOK9GfIviZfZH6UCxZ45ZoZbXVnGFo4sts3yDpq+ATl4gVL0qI31GYsQZwrl1Hw
/C8+wssFzNmf0WnQGPWLrIgzaApmn3IRMvYs1MKuXS7I66sgrpKhQM3XuGdJnwvR
JZ98G8v++PB994WQy88IRvFl6vlXqdD6r8to3isVZjcivxUmmbk=
=OfWm
-----END PGP SIGNATURE-----

--2fHTh5uZTiUOsy+g--

