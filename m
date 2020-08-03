Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k2hvF-0002CP-CR
	for mharc-grub-devel@gnu.org; Mon, 03 Aug 2020 17:23:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41202)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avemilia@protonmail.com>)
 id 1k2hvE-0002Bv-Hg
 for grub-devel@gnu.org; Mon, 03 Aug 2020 17:23:04 -0400
Received: from mail-40131.protonmail.ch ([185.70.40.131]:42898)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avemilia@protonmail.com>)
 id 1k2hvB-0000sp-PS
 for grub-devel@gnu.org; Mon, 03 Aug 2020 17:23:04 -0400
Date: Mon, 03 Aug 2020 21:22:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail; t=1596489777;
 bh=eCwcycLvMb8P0AN1bWWoNLbDJJIVQB8bFcjxrg6uZtg=;
 h=Date:To:From:Reply-To:Subject:From;
 b=E2B1Ck/OzQn8sT139iDJgwAzBSJHoagvXkD24ho9kffLvVq57NQRHNKOSC5UURGkq
 e256rDfhS5sUVsPRw66yYrTJWiuAjKDYS2pY/CVYnbVcftHY/PJx+zYUYbmRd7BLkX
 mAYQuqnBldZZ+un1XG3p5s8gb8ho6kIoievYW8y0=
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Ave Milia <avemilia@protonmail.com>
Reply-To: Ave Milia <avemilia@protonmail.com>
Subject: [PATCH] Fix typo
Message-ID: <Gh9YCBRBHY6Lqb-pk_Ktnni2dclrLRqoAYqGtjwXi93F0E8vd380CBZHu0C81DN59WYn4kChKtXleG3uzMa90qXCtR1RIreA88qjmmhWN0k=@protonmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.40.131;
 envelope-from=avemilia@protonmail.com; helo=mail-40131.protonmail.ch
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/03 17:22:58
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 03 Aug 2020 21:23:04 -0000

---
 grub-core/video/bochs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/video/bochs.c b/grub-core/video/bochs.c
index 3bcfa53a9..7a249eb21 100644
--- a/grub-core/video/bochs.c
+++ b/grub-core/video/bochs.c
@@ -274,7 +274,7 @@ grub_video_bochs_setup (unsigned int width, unsigned in=
t height,
 =09=09       " supported by bochs video");

   if (depth =3D=3D 4)
-    return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, "4-bpp isn't cupporte=
d");
+    return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, "4-bpp isn't supporte=
d");

   bytes_per_pixel =3D (depth + 7) / 8;
   if (depth =3D=3D 4)
--
2.27.0


