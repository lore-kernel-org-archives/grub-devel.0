Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZqpYb-0003hx-4G
	for mharc-grub-devel@gnu.org; Mon, 26 Oct 2015 17:43:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52126)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1ZqpYW-0003cB-7U
	for grub-devel@gnu.org; Mon, 26 Oct 2015 17:43:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1ZqpYR-0001fl-S7
	for grub-devel@gnu.org; Mon, 26 Oct 2015 17:43:52 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:45148)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1ZqpYR-0001fL-Kv
	for grub-devel@gnu.org; Mon, 26 Oct 2015 17:43:47 -0400
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id t9QLhlV5025805
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Mon, 26 Oct 2015 21:43:47 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.13.8/8.13.8) with ESMTP id t9QLhkgL024184
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Mon, 26 Oct 2015 21:43:46 GMT
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id t9QLhkEa000770
	for <grub-devel@gnu.org>; Mon, 26 Oct 2015 21:43:46 GMT
Received: from ca-qasparc20.us.oracle.com (/10.147.24.73)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 26 Oct 2015 14:43:46 -0700
From: Eric Snowberg <eric.snowberg@oracle.com>
To: grub-devel@gnu.org
Subject: [PATCH 3/3] ieee1275: ofdisk - don't continue to query block-size
	after we have it
Date: Mon, 26 Oct 2015 17:43:38 -0400
Message-Id: <0c372888b3d2eff761c27e1d133bd9858d0267f9.1445895272.git.eric.snowberg@oracle.com>
X-Mailer: git-send-email 1.7.1
In-Reply-To: <1671671c705298f7d6e8c7e79805564b3b662548.1445895272.git.eric.snowberg@oracle.com>
References: <1671671c705298f7d6e8c7e79805564b3b662548.1445895272.git.eric.snowberg@oracle.com>
In-Reply-To: <1671671c705298f7d6e8c7e79805564b3b662548.1445895272.git.eric.snowberg@oracle.com>
References: <1671671c705298f7d6e8c7e79805564b3b662548.1445895272.git.eric.snowberg@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
To: eric.snowberg@oracle.com
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by aserp1040.oracle.com id
	t9QLhlV5025805
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
Cc: Eric Snowberg <eric.snowberg@oracle.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 26 Oct 2015 21:43:53 -0000

Within commit: 87ec3b7fa9061f470616ed927fc140e995831c00 - "Don't continue
to query block-size if disk doesn't have it.=E2=80=9D  Disks that returne=
d 0 to the
block-size query, still get queried every time.

Fix logic in grub_ofdisk_get_block_size so the block size is not requeste=
d
upon each open since it will not change.

Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
---
 grub-core/disk/ieee1275/ofdisk.c |   30 +++++++++++++++++++++++-------
 1 files changed, 23 insertions(+), 7 deletions(-)

diff --git a/grub-core/disk/ieee1275/ofdisk.c b/grub-core/disk/ieee1275/o=
fdisk.c
index 297f058..a75ea51 100644
--- a/grub-core/disk/ieee1275/ofdisk.c
+++ b/grub-core/disk/ieee1275/ofdisk.c
@@ -35,7 +35,8 @@ struct ofdisk_hash_ent
   char *grub_devpath;
   int is_boot;
   int is_removable;
-  int block_size_fails;
+  int block_size_retries;
+  grub_uint32_t block_size;
   /* Pointer to shortest available name on nodes representing canonical =
names,
      otherwise NULL.  */
   const char *shortest;
@@ -446,7 +447,17 @@ grub_ofdisk_open (const char *name, grub_disk_t disk=
)
       disk->log_sector_size =3D 9;
   }
=20
+  if (last_ihandle)
+    grub_ieee1275_close (last_ihandle);
+
+  last_ihandle =3D 0;
+  last_devpath =3D NULL;
+  grub_ieee1275_open (devpath, &last_ihandle);
   grub_free (devpath);
+
+  if (! last_ihandle)
+    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "can't open device");
+
   return 0;
 }
=20
@@ -619,6 +630,12 @@ grub_ofdisk_get_block_size (const char *device, grub=
_uint32_t *block_size,
       grub_ieee1275_cell_t size2;
     } args_ieee1275;
=20
+  if ((op->block_size_retries >=3D 2) || (op->block_size > 0))
+    {
+      *block_size =3D op->block_size;
+      return GRUB_ERR_NONE;
+    }
+
   if (last_ihandle)
     grub_ieee1275_close (last_ihandle);
=20
@@ -630,9 +647,7 @@ grub_ofdisk_get_block_size (const char *device, grub_=
uint32_t *block_size,
     return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "can't open device");
=20
   *block_size =3D 0;
-
-  if (op->block_size_fails >=3D 2)
-    return GRUB_ERR_NONE;
+  op->block_size_retries++;
=20
   INIT_IEEE1275_COMMON (&args_ieee1275.common, "call-method", 2, 2);
   args_ieee1275.method =3D (grub_ieee1275_cell_t) "block-size";
@@ -642,21 +657,22 @@ grub_ofdisk_get_block_size (const char *device, gru=
b_uint32_t *block_size,
   if (IEEE1275_CALL_ENTRY_FN (&args_ieee1275) =3D=3D -1)
     {
       grub_dprintf ("disk", "can't get block size: failed call-method\n"=
);
-      op->block_size_fails++;
     }
   else if (args_ieee1275.result)
     {
       grub_dprintf ("disk", "can't get block size: %lld\n",
 		    (long long) args_ieee1275.result);
-      op->block_size_fails++;
     }
   else if (args_ieee1275.size1
 	   && !(args_ieee1275.size1 & (args_ieee1275.size1 - 1))
 	   && args_ieee1275.size1 >=3D 512 && args_ieee1275.size1 <=3D 16384)
     {
-      op->block_size_fails =3D 0;
+      op->block_size =3D args_ieee1275.size1;
       *block_size =3D args_ieee1275.size1;
     }
=20
+  grub_ieee1275_close (last_ihandle);
+  last_ihandle =3D 0;
+
   return 0;
 }
--=20
1.7.1


