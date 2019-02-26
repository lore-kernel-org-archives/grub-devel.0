Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gyheg-0000gl-R7
	for mharc-grub-devel@gnu.org; Tue, 26 Feb 2019 13:40:38 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35401)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jrtc27@jrtc27.com>) id 1gyhee-0000eW-5k
	for grub-devel@gnu.org; Tue, 26 Feb 2019 13:40:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jrtc27@jrtc27.com>) id 1gyheN-0004pq-Sk
	for grub-devel@gnu.org; Tue, 26 Feb 2019 13:40:29 -0500
Received: from a-painless.mh.aa.net.uk ([81.187.30.51]:51377)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <jrtc27@jrtc27.com>) id 1gyheN-0004mW-HW
	for grub-devel@gnu.org; Tue, 26 Feb 2019 13:40:19 -0500
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by a-painless.mh.aa.net.uk with esmtps
	(TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.89)
	(envelope-from <jrtc27@jrtc27.com>) id 1gyheJ-0001Hi-47
	for grub-devel@gnu.org; Tue, 26 Feb 2019 18:40:15 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <jrtc27@jrtc27.com>) id 1gyheI-0007n2-EP
	for grub-devel@gnu.org; Tue, 26 Feb 2019 18:40:14 +0000
Date: Tue, 26 Feb 2019 18:40:14 +0000
From: James Clarke <jrtc27@jrtc27.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 1/1] osdep/freebsd: Fix partition calculation for EBR
	entries
Message-ID: <20190226184014.ntj6u6wekiybecxc@riva.ucam.org>
References: <20190226183946.zifu3bsnjsnruql5@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190226183946.zifu3bsnjsnruql5@riva.ucam.org>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 81.187.30.51
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 26 Feb 2019 18:40:37 -0000

For EBR partitions, "start" is the relative starting sector of the EBR
header itself, whereas "offset" is the relative starting byte of the
partition's contents, excluding the EBR header and any padding. Thus we
must use "offset", and divide by the sector size to convert to sectors.

Signed-off-by: James Clarke <jrtc27@jrtc27.com>
Reviewed-by: Colin Watson <cjwatson@ubuntu.com>
---
 grub-core/osdep/freebsd/getroot.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/grub-core/osdep/freebsd/getroot.c b/grub-core/osdep/freebsd/getroot.c
index ccc1d7028..4f1720451 100644
--- a/grub-core/osdep/freebsd/getroot.c
+++ b/grub-core/osdep/freebsd/getroot.c
@@ -338,8 +338,9 @@ grub_util_follow_gpart_up (const char *name, grub_disk_addr_t *off_out, char **n
 	    grub_util_follow_gpart_up (name_tmp, &off, name_out);
 	    free (name_tmp);
 	    LIST_FOREACH (config, &provider->lg_config, lg_config)
-	      if (strcasecmp (config->lg_name, "start") == 0)
-		off += strtoull (config->lg_val, 0, 10);
+	      if (strcasecmp (config->lg_name, "offset") == 0)
+		off += strtoull (config->lg_val, 0, 10)
+		       / provider->lg_sectorsize;
 	    if (off_out)
 	      *off_out = off;
 	    return;
-- 
2.20.1

