Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jf0Xt-0004jO-33
	for mharc-grub-devel@gnu.org; Sat, 30 May 2020 08:25:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44674)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jf0Xn-0004iS-Ta
 for grub-devel@gnu.org; Sat, 30 May 2020 08:24:58 -0400
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:49903)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1jf0Xm-0001Pg-0Q
 for grub-devel@gnu.org; Sat, 30 May 2020 08:24:54 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.nyi.internal (Postfix) with ESMTP id 8B6005C0099
 for <grub-devel@gnu.org>; Sat, 30 May 2020 08:24:52 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Sat, 30 May 2020 08:24:52 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:subject:message-id:references:mime-version:content-type
 :in-reply-to; s=fm1; bh=g5psbP+eqrBzJ7O1sd6s9T4K51kLNKgvIBYH0XGe
 qMk=; b=Syq2cVvdoecwlK0fj2dnZjFju+oK3ioUGx7zxqE1wUuRHrKXg8+LMgYl
 UXVs5byHx13GoxgHA/7EUc8A5YYnDW2iFqHlb28avWtyNEfN2d/tH5aw+5+xB8gB
 1vPNind95Fj5Y0g8lgA1p200mAwX4XWAa+ggfFQGmHa8uxlfkTG0N3JFnipuZljv
 t6d3AzrhE2Ey2dYk7wqDC83aHgJvnfq0FmM/8wIsrqvLoRQILGtymphibWmjAxNB
 aDVf1G0dYtQVXKPJt+stK3kom34eC+Bk85xQkwZZAY1PWMtToyGt8WJclkM+LGh8
 uQE6wXg8KdEf4oG/jywBRh15zR338Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=g5psbP
 +eqrBzJ7O1sd6s9T4K51kLNKgvIBYH0XGeqMk=; b=EBCIfj3dYS0zTuBUUkkz+m
 BKfJHrp05wGxulKBqwftJikPlN1FUljPmcBgplzRUEnsO/QYBh5k1IKBBBXMsfay
 WBTBuMLzOojqVg4oGkqc7afWmOsxCSijTB83xi3bgHd8iCIMDj2ZPsxpt62LqjRH
 08ftm2Bkmzf4AU24hrMh6SKi7nRNrabihSXAmPY15wGFC7kwZSaB0b0wXo76cH4e
 wRzvnLzuvXs0NYVauUkFIFtAK48NfF5+RfsmzaYEkXEWfd8vV5D5dI5zwgmGg6zo
 kwcRCEaomz2X587vEzXN/kLyDHk7MWXDAHpW/c3o+PjEt2J7Ggw2ue0nBnRvFWzQ
 ==
X-ME-Sender: <xms:lFDSXuomdInQFr012tCvvvwCcxm1P63p1PQoe-kdRj7JN15TqMxPbA>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduhedrudeftddgheduucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucenucfjughrpeffhffvuffkfhggtggujgesghdtre
 ertddtvdenucfhrhhomheprfgrthhrihgtkhcuufhtvghinhhhrghrughtuceophhssehp
 khhsrdhimheqnecuggftrfgrthhtvghrnhepheeghfdtfeeuffehkefgffduleffjedthf
 dvjeektdfhhedvlefgtefgvdettdfhnecukfhppeejjedrudeluddrgeehrddugeeknecu
 vehluhhsthgvrhfuihiivgepudenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkh
 hsrdhimh
X-ME-Proxy: <xmx:lFDSXsrpGPUCia1OHoh8Cm0lHXuhxZhvBwCClinX2GnTn23XsHua1Q>
 <xmx:lFDSXjNfP2f7VdA7hAxodCfn9By5nL3j7DpQyNLmrR_c6xEa6oWg6A>
 <xmx:lFDSXt7Gaiftld7hvkKBN7OsPTIQFeHfnpFlImjkW5Irip5ROgC5ig>
 <xmx:lFDSXoJBOKnskv6_BcIU_LBzD6DpoEk38tEFZk60bmVVey-D_j0m7Q>
Received: from vm-mail.pks.im (x4dbf2d94.dyn.telefonica.de [77.191.45.148])
 by mail.messagingengine.com (Postfix) with ESMTPA id 30859328005D
 for <grub-devel@gnu.org>; Sat, 30 May 2020 08:24:52 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 008ef9e1
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO) for <grub-devel@gnu.org>;
 Sat, 30 May 2020 12:24:51 +0000 (UTC)
Date: Sat, 30 May 2020 14:25:17 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Subject: [PATCH 3/4] luks2: set up dummy sector size during scan
Message-ID: <c8be399e5749446b644b84cfb2929e73f190d593.1590840835.git.ps@pks.im>
References: <cover.1590840835.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="opJtzjQTFsWo+cga"
Content-Disposition: inline
In-Reply-To: <cover.1590840835.git.ps@pks.im>
Received-SPF: pass client-ip=66.111.4.25; envelope-from=ps@pks.im;
 helo=out1-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/30 08:24:37
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Sat, 30 May 2020 12:24:59 -0000


--opJtzjQTFsWo+cga
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

GRUB currently only supports disk sector sizes of at least 9 bits. While
not a problem when using decrypted LUKS2 disks, where we configure the
sector size after we have decrypted the disk, it will cause failure as
soon as we implement support for probing of LUKS2 encrypted disks: we
only cheat-mount devices there and don't perform a real decryption, and
thus the sector size will remain "0", causing errors at a later point.

The problem here is that we can only determine the sector size as soon
as we have decrypted a key slot, as key slots may refer to different
segments, where each segment in turn may have a different sector size.
As we don't really need the sector size during cheat-mounting anyway,
let's just specify the minimum value as dummy to fix such errors.

This patch is in preparation for probing support.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/disk/luks2.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index c847b4ac4..5c00d9775 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -374,6 +374,14 @@ luks2_scan (grub_disk_t disk, const char *check_uuid, =
int check_boot)
   grub_memcpy (cryptodisk->uuid, uuid, sizeof (uuid));
=20
   cryptodisk->modname =3D "luks2";
+  /*
+   * This dummy value is required when cheat-mounting and is overridden by
+   * `luks2_verify_key ()`. We can't determine it here yet, as its value
+   * depends on which disk sector we're going to open, which in turn depen=
ds on
+   * the keyslot.
+   */
+  cryptodisk->log_sector_size =3D GRUB_DISK_SECTOR_BITS;
+
   return cryptodisk;
 }
=20
--=20
2.26.2


--opJtzjQTFsWo+cga
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl7SUKwACgkQVbJhu7ck
PpTFCg/+IO0gps9fT2OBTt6cKjWvfpmE0Nn9aM+yPloa6f2fJ8b6t1UkdlwBYhjY
93mSjQ6nPgQKMwsZyIMfzQGJmPB0k6ep41sn/qohaDfjlB4Yo3Q1OMW9kNIUo9rE
i2Mh3+hxhfo8/hhorH1wZOD4TVIPDwkomjAUfTsQUIhj+TtRSCfeuB1HMr0ndR9Y
CIehNG8ltNZIdWwtbsXugQkHN2xrCTZtdlAkoCsE4Nql2qZdciZY1WWxc2/pf1gX
NPAoxgH6RLG+FdtdGOAKeaPR/gXdiAd4Qw+K1EDvtAQBcFB0SO0lGtDtYjEoK5jn
oJnDqjYoeYctGQ40UlxESHVS6DxMQCnU/I8V3xTVQYHgoHqXDt3gwGrv2m73ST0e
rBNvp1H3C/ahvXtb+pD1tor9COiFTU9+MDMRkLKoyEtX4FC1omwf1CuIrHEhC5d8
rlr+Tq8m1nu7zJuq2Uru+f1zpqXd0Q2RBxkYFjbLu7dOPUIhY3fO7yuBG6ehuKXO
sTnmQXf+bRAm/cHQputWTgvnognpvY3e9nAXhlt4wkx9QbKu+vPg9wD5fhbqilLb
zk6naGTgUh4Y4ewfhTKwpUfBLzmdGe/+zSEfOoAY+wr1t/SmSQXaDf1kiRtrTbBq
2SisOshVS/rybfZnkBpcri6P+Iy7Vl1eVKf9kT6kkWEBquUs6nI=
=u3LI
-----END PGP SIGNATURE-----

--opJtzjQTFsWo+cga--

