Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kw5LG-0003WM-Ng
	for mharc-grub-devel@gnu.org; Sun, 03 Jan 2021 10:30:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:56748)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gyc@apvc.uk>) id 1kw5LA-0003W5-8P
 for grub-devel@gnu.org; Sun, 03 Jan 2021 10:30:44 -0500
Received: from relay1-d.mail.gandi.net ([217.70.183.193]:15415)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gyc@apvc.uk>) id 1kw5L8-0000fV-3d
 for grub-devel@gnu.org; Sun, 03 Jan 2021 10:30:43 -0500
X-Originating-IP: 223.101.228.230
Received: from yc-eb820g3 (unknown [223.101.228.230])
 (Authenticated sender: gyc@apvc.uk)
 by relay1-d.mail.gandi.net (Postfix) with ESMTPSA id D1551240003
 for <grub-devel@gnu.org>; Sun,  3 Jan 2021 15:30:35 +0000 (UTC)
Date: Sun, 3 Jan 2021 23:30:21 +0800
From: gyc@apvc.uk
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Fix missing root pool in 10_linux: remove duplicate word
 'export'
Message-ID: <X/HjDdmGeIlou/AV@yc-eb820g3>
References: <X/Fu38XSZgFSUYNj@yc-eb820g3>
 <X/HYdPcvoniexvfw@yc-eb820g3>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <X/HYdPcvoniexvfw@yc-eb820g3>
Received-SPF: pass client-ip=217.70.183.193; envelope-from=gyc@apvc.uk;
 helo=relay1-d.mail.gandi.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sun, 03 Jan 2021 15:30:44 -0000

This patch removes duplicate word 'export' in 'Re: [PATCH] Fix missing root pool in 10_linux: better wording; add intru'
---
 util/grub-mkconfig.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
index 2c3958ae1..fd021d52c 100644
--- a/util/grub-mkconfig.in
+++ b/util/grub-mkconfig.in
@@ -305,7 +305,7 @@ with blkid
     if
         blkid -s LABEL -o value %s
     returns root pool name, then try set
-        export export GRUB_ZFS_ALT_RPOOL='blkid -s LABEL -o value \${GRUB_DEVICE}'" "${GRUB_DEVICE}" "${GRUB_DEVICE}" >&2
+        export GRUB_ZFS_ALT_RPOOL='blkid -s LABEL -o value \${GRUB_DEVICE}'" "${GRUB_DEVICE}" "${GRUB_DEVICE}" >&2
        echo >&2
        exit 1
     fi
-- 
2.30.0

