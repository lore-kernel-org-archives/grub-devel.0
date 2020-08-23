Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k9npD-00033P-Iu
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2020 07:06:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42914)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1k9npC-00033H-Gf
 for grub-devel@gnu.org; Sun, 23 Aug 2020 07:06:10 -0400
Received: from new2-smtp.messagingengine.com ([66.111.4.224]:36627)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ps@pks.im>) id 1k9nnG-0000GH-2z
 for grub-devel@gnu.org; Sun, 23 Aug 2020 07:06:10 -0400
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailnew.nyi.internal (Postfix) with ESMTP id 21827580329;
 Sun, 23 Aug 2020 07:04:08 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
 by compute3.internal (MEProxy); Sun, 23 Aug 2020 07:04:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=date
 :from:to:cc:subject:message-id:references:mime-version
 :content-type:in-reply-to; s=fm1; bh=a9IVqDj0r05SIccJojOetppHPPM
 lX05j8sV0gUUvVzk=; b=JoWnbQ9iDCbvqXQWxMkXsbMnTUuUC2FLEvt+VGPbCMK
 cLDT0hBHxUyj4Za+b0WSf1c1fPaAzx6lFbFswb/S7GQ1+C1PeybBjBqDhy50eVwb
 n0pu41zONWh6DJ7vu2ypVG1r5G5c+3M06MTH90OqxOFwSp3Zu40e7eJFKv/0NdsJ
 j2knIZs6WSf7FGw/kKyeR2gcZtX16GHMouw3Mvh0+493p9GsZHJcL77oHlGX9MHH
 DzcQJPeVbaAeN70FGpeoe2MEKOfRvnBHHmZ/a+5M2qPl1wWE3yrhIDDsErgKQoCe
 75K5FLOilPqM9ARxsyRGK3ixiRvNzcLNqIndBwBaMcA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to:x-me-proxy
 :x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; bh=a9IVqD
 j0r05SIccJojOetppHPPMlX05j8sV0gUUvVzk=; b=AcFz/GbsouN58lX5Gs82H8
 qiJ39dWeSTjsLj5ZFS+Guqk2QcT6KFW2RiGLymtbLznBVKgg9gwODjkf29yyBjBh
 pNEOu/rf41GOl8GoAq2DfOKTPlVgENosqy26dVY+iTyaLTHYGRHmRtaEDHzOIfjW
 mRA/2S2DcRa/IGsR5dwxqU73zTE/TxPGWCg5Z2QQbSxzJxRWIQr4YjgGT89mDvsw
 uZcvZCrk9iSrUx1o/3/p+jeY2qw6Zzey3XeDlB6iWIVmS1G0QANaCeDYXR8siXJS
 P+nkmguS5GWcvV+mzeopb5c2XmhT4jsnh7V0EdL/6uFEmIWdkFKRZ1w5KBwxv9MA
 ==
X-ME-Sender: <xms:Hk1CX0mrIxZP5MIrhitWiWkKQNdxD2HTW7H6zhyJH-reF-BiYMadiw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgeduiedrudduiedgfeeiucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhepfffhvffukfhfgggtuggjsehgtderredttddvnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucggtffrrghtthgvrh
 hnpeehgefhtdefueffheekgfffudelffejtdfhvdejkedthfehvdelgfetgfdvtedthfen
 ucfkphepjeejrddukeefrdehkedrudelheenucevlhhushhtvghrufhiiigvpeehnecurf
 grrhgrmhepmhgrihhlfhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:Hk1CXz2gVfbSmYdlHJsd2e_RjvARG60NMdpM8UR2YzDXPK_v0BkG6g>
 <xmx:Hk1CXypgCGaqHrvQRUzo_ReMLt-0aym4_QnTHmQLkVUjf7MUk4RDgg>
 <xmx:Hk1CXwkakk8b8vMncf9z3pGI7QlX-Ef6uMJpSdK3Sgrq6Kde5F3y_g>
 <xmx:KE1CX128FTRRnPwnvwtpRhbdOaO7vc4ES82zVZ75FWgxl2FW7cXXgw>
Received: from vm-mail.pks.im (x4db73ac3.dyn.telefonica.de [77.183.58.195])
 by mail.messagingengine.com (Postfix) with ESMTPA id 55D8F30600A6;
 Sun, 23 Aug 2020 07:03:57 -0400 (EDT)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail.pks.im (OpenSMTPD) with ESMTPSA id 8eae9360
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sun, 23 Aug 2020 11:03:55 +0000 (UTC)
Date: Sun, 23 Aug 2020 13:03:58 +0200
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 6/9] cryptodisk: Unregister cryptomount command when removing
 module
Message-ID: <f7176a87e9ea10d532efb0f03565d2505c500c25.1598179677.git.ps@pks.im>
References: <cover.1598179677.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="fUYQa+Pmc3FrFX/N"
Content-Disposition: inline
In-Reply-To: <cover.1598179677.git.ps@pks.im>
Received-SPF: pass client-ip=66.111.4.224; envelope-from=ps@pks.im;
 helo=new2-smtp.messagingengine.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/23 06:59:58
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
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
X-List-Received-Date: Sun, 23 Aug 2020 11:06:10 -0000


--fUYQa+Pmc3FrFX/N
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

=46rom: Glenn Washburn <development@efficientek.com>

Signed-off-by: Glenn Washburn <development@efficientek.com>
Reviewed-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/disk/cryptodisk.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 1897acc4b..b2c6e9a7d 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1311,5 +1311,6 @@ GRUB_MOD_FINI (cryptodisk)
 {
   grub_disk_dev_unregister (&grub_cryptodisk_dev);
   cryptodisk_cleanup ();
+  grub_unregister_extcmd (cmd);
   grub_procfs_unregister (&luks_script);
 }
--=20
2.28.0


--fUYQa+Pmc3FrFX/N
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEF9hrgiFbCdvenl/rVbJhu7ckPpQFAl9CTR0ACgkQVbJhu7ck
PpSpaw/8CUt0Vgzw/3wBoUR4iuZtJ1ZZMy1i3Dlrmnc6tyygqQDOvqYrbDnvW4+6
z8vccyhcqSpauoYhDN9/D8sLeCKG0cmBXrTwCBeHohqKOxt6NL8kldF0aO9J8El7
38eGUaY+NIlFbcpKIoPay1hoBrHEzwAu+6YR+EJHsWqIEqiZ26lNw75V5gbzH4Z7
I8Cw5zJNapOA9vV1ZcWvGnBI7V/Bv3SiSayZL717hURiQSUAYxXIdEltVKBDzAlL
NWXAeFqOJrm5rbBKMyG+JzsHfQnooTq5Tzo0P3nZhc1uxrfFCs1+yUG/KN4aJcv+
7H8EZt1lX5oL/tE10FZF3uvU0cq5v9nCn3AgjA33L9uMILHGXNdGTPCtQSbdxp4K
DRTQjLg4FQ8hSPsqdOsttF+J6f8f6qiFifb7m4HlNHAHhknnyZwfqkWkAlkrycxN
+GonXnuO0GoXnJEcgR9c5/ojsdoHtqkWC+93u6BWybA/T+XWuVOxpZcpCKTnpy3/
G/yzj0OO90ziUyOFOR3hFVAOFSVuCxOAd1ivtCiE0x+ZTjX2PFbeYKZyolp/a4IA
Va4Tmb8E2Vxtyf1UX1xSYnDvUA3bLZs4z3UwzhOD/Bo1X8aXeiPfnWqNQiiAiK7s
1V5r27cnWJHFlJnql8CoXuBd/dKTQQR+RPeh66A/5HtAEo1+JLE=
=T7fQ
-----END PGP SIGNATURE-----

--fUYQa+Pmc3FrFX/N--

