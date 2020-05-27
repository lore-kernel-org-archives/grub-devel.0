Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1je2lY-00020N-9L
	for mharc-grub-devel@gnu.org; Wed, 27 May 2020 16:35:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34888)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fabian@greffrath.com>)
 id 1je2lW-0001xx-21
 for grub-devel@gnu.org; Wed, 27 May 2020 16:35:06 -0400
Received: from nbi-1386.nbiserv.net ([46.182.19.244]:47607)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fabian@greffrath.com>)
 id 1je2lR-0006cV-Hz
 for grub-devel@gnu.org; Wed, 27 May 2020 16:35:05 -0400
Received: from brainbug.fritz.box
 (dslb-188-109-156-128.188.109.pools.vodafone-ip.de [188.109.156.128])
 by nbi-1386.nbiserv.net (Postfix) with ESMTPSA id 4731D3C1A07;
 Wed, 27 May 2020 22:34:56 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=greffrath.com;
 s=mail; t=1590611696;
 bh=fQNaYgCWzVdqsKy8GzbYubRfo0ZXxtO+7cWTwFM8AvA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=foFRzo+pkHSPNJMIAmaFaZx5vvRjBk5dRQoHKTdjaqPSJ2liJ710LBP/ETXU/nKph
 SsuINs6pii2L/IccczswN2ONEgSlrmWV0kRsWN55YzVlfNuakXAmAzsBBBDrfdAWjG
 ujhRPGIjIsqQCvlEw+0OJrDymjJAA1qTQqOcA50Q=
From: Fabian Greffrath <fabian@greffrath.com>
To: grub-devel@gnu.org
Cc: Fabian Greffrath <fabian@greffrath.com>
Subject: [PATCH] add /u/s/fonts/truetype/dejavu to the DejaVu fonts search
 paths
Date: Wed, 27 May 2020 22:34:34 +0200
Message-Id: <20200527203434.87199-1-fabian@greffrath.com>
X-Mailer: git-send-email 2.26.2
In-Reply-To: <0ab2edcc5fefea86c2db2423b905b2efe234d5fb.camel@debian.org>
References: <0ab2edcc5fefea86c2db2423b905b2efe234d5fb.camel@debian.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.102.2 at nbi-1386
X-Virus-Status: Clean
Received-SPF: none client-ip=46.182.19.244; envelope-from=fabian@greffrath.com;
 helo=nbi-1386.nbiserv.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/27 16:34:56
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Wed, 27 May 2020 20:35:06 -0000

Add /usr/share/fonts/truetype/dejavu to the DejaVu font search paths
in configure.ac. This is the directory where the fonts-dejavu-core
package in Debian installs its font files.

Signed-off-by: Fabian Greffrath <fabian@greffrath.com>
---
 configure.ac | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configure.ac b/configure.ac
index 7c10a4d..8f0ed16 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1678,7 +1678,7 @@ fi
 
 if test x"$starfield_excuse" = x; then
    for ext in pcf pcf.gz bdf bdf.gz ttf ttf.gz; do
-     for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/truetype/ttf-dejavu /usr/share/fonts/dejavu /usr/share/fonts/truetype; do
+     for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/truetype/dejavu /usr/share/fonts/truetype/ttf-dejavu /usr/share/fonts/dejavu /usr/share/fonts/truetype; do
         if test -f "$dir/DejaVuSans.$ext"; then
           DJVU_FONT_SOURCE="$dir/DejaVuSans.$ext"
           break 2
-- 
2.26.2


