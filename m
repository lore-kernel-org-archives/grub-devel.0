Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g5b8N-0004CM-Vy
	for mharc-grub-devel@gnu.org; Thu, 27 Sep 2018 14:35:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41083)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@libero.it>) id 1g5b8L-00049U-BS
	for grub-devel@gnu.org; Thu, 27 Sep 2018 14:35:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@libero.it>) id 1g5b8J-0002It-86
	for grub-devel@gnu.org; Thu, 27 Sep 2018 14:35:29 -0400
Received: from smtp-34-i6.italiaonline.it ([213.209.14.34]:39775
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@libero.it>) id 1g5b8H-00028t-9U
	for grub-devel@gnu.org; Thu, 27 Sep 2018 14:35:27 -0400
Received: from venice.bhome ([84.223.214.84]) by smtp-34.iol.local with ESMTPA
	id 5b7zg9O8gq9Au5b87gnnn3; Thu, 27 Sep 2018 20:35:15 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=libero.it; s=s2014;
	t=1538073315; bh=FC70Ohc1AbMC5cIr0xbtcjxhs1/XHdul+SAZ6Z/uJjQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fHkOrz4FHldVf+uaomEKJJ2G8E2ilLlmQTX5tCuPEcPZ/yyVVkRpuSDSnSDQcAYrG
	Sol+elVHHRpMAzNy9Ud6qW2v/4c5dkjbofe7bqXp+H7n4kjyoBnumNlK4Iu+B0jxAR
	c513xt5hL4itmowRUVOZxfcDEovOiakxxZctjI6wp42h8ftJFRsRd0+nopEmIlbRac
	xyA6EIKnxCMu5ni8mUexPjxE5Pe9hay7whnn4KTyJigWPvX+W4VlBpWT37LdmHrOMV
	tT7jU1S29U7D5WOSN8EirIXwup8qVMX2nPNqPl6YPVbaznPn30yTCHnLzrGnUg0ltR
	oO8m4zAXlilpw==
X-CNFS-Analysis: v=2.3 cv=OoWeNB3t c=1 sm=1 tr=0
	a=8ZjQKV1YVqnHfcWpVNE1cw==:117 a=8ZjQKV1YVqnHfcWpVNE1cw==:17
	a=yPCof4ZbAAAA:8 a=fGidO4j3AiKtNeS3nH0A:9
From: Goffredo Baroncelli <kreijack@libero.it>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, linux-btrfs@vger.kernel.org,
	Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 3/9] btrfs: Move the error logging from find_device() to its
	caller.
Date: Thu, 27 Sep 2018 20:34:58 +0200
Message-Id: <20180927183504.18078-4-kreijack@libero.it>
X-Mailer: git-send-email 2.19.0
In-Reply-To: <20180927183504.18078-1-kreijack@libero.it>
References: <20180927183504.18078-1-kreijack@libero.it>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4wfGy/KcnOcL0sLmqIW14sch+/wM3CAntTFnnS1dn+AFQ+j96w3TLUaeeP1+nAWEfGVEKKoN7oGDO1nPDNWgU6sHjnvuDZ1oK6ocjyKX9WarEFx42Vv/KG
	qjsnyt6r4kyMCgsmkPmzsur6JW4WRxG4R9TG9jUDLf7XHN7z6y76dFOVX1YrLwNsHxIEiSODLWzcl2TWdRJeignIXQlmo+PVN2oqc31GSiKh70fSUg1589qW
	RxyMg9OVbHyBUUZPsQ5xSqGEEal9cMNoeGsM7Cui3dk=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 213.209.14.34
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
X-List-Received-Date: Thu, 27 Sep 2018 18:35:30 -0000

From: Goffredo Baroncelli <kreijack@inwind.it>

The caller knows better if this error is fatal or not, i.e. another disk is
available or not.

This is a preparatory patch.

Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/btrfs.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index bf0dbce21..2b1dd7dd4 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -603,12 +603,7 @@ find_device (struct grub_btrfs_data *data, grub_uint64_t id, int do_rescan)
   if (do_rescan)
     grub_device_iterate (find_device_iter, &ctx);
   if (!ctx.dev_found)
-    {
-      grub_error (GRUB_ERR_BAD_FS,
-		  N_("couldn't find a necessary member device "
-		     "of multi-device filesystem"));
-      return NULL;
-    }
+    return NULL;
   data->n_devices_attached++;
   if (data->n_devices_attached > data->n_devices_allocated)
     {
@@ -906,6 +901,9 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 		dev = find_device (data, stripe->device_id, j);
 		if (!dev)
 		  {
+		    grub_dprintf ("btrfs",
+				  "couldn't find a necessary member device "
+				  "of multi-device filesystem\n");
 		    err = grub_errno;
 		    grub_errno = GRUB_ERR_NONE;
 		    continue;
-- 
2.19.0


