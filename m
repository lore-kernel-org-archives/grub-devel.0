Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YheKo-0002VO-Kc
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2015 09:23:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41749)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YheKk-0002PP-Mx
	for grub-devel@gnu.org; Mon, 13 Apr 2015 09:23:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YheKf-0000vr-HR
	for grub-devel@gnu.org; Mon, 13 Apr 2015 09:23:26 -0400
Received: from nk11p03mm-asmtp002.mac.com ([17.158.232.237]:34667)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YheKf-0000vd-68
	for grub-devel@gnu.org; Mon, 13 Apr 2015 09:23:21 -0400
Received: from [172.20.10.2] (32-44-71-217.dyn.internet.emt.ee [217.71.44.32])
	by nk11p03mm-asmtp002.mac.com
	(Oracle Communications Messaging Server 7.0.5.35.0 64bit (built Dec 4
	2014))
	with ESMTPSA id <0NMQ00ENEYIKQX00@nk11p03mm-asmtp002.mac.com> for
	grub-devel@gnu.org; Mon, 13 Apr 2015 13:23:18 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=2.50.10432:5.13.68,1.0.33,0.0.0000
	definitions=2015-04-13_02:2015-04-10, 2015-04-13,
	1970-01-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=0 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0
	reason=mlx scancount=1 engine=7.0.1-1412110000
	definitions=main-1504130115
From: Toomas Soome <tsoome@me.com>
Content-type: multipart/alternative;
	boundary="Apple-Mail=_6DC16C88-2F64-4FC2-8D05-2A6E13C38711"
Subject: [PATCH] sun is defined macro in solaris derived platforms
Message-id: <B7FAE08A-2FDB-445A-8F91-B7007E269C19@me.com>
Date: Mon, 13 Apr 2015 16:23:07 +0300
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-version: 1.0 (Mac OS X Mail 8.2 \(2098\))
X-Mailer: Apple Mail (2.2098)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 17.158.232.237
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
X-List-Received-Date: Mon, 13 Apr 2015 13:23:28 -0000


--Apple-Mail=_6DC16C88-2F64-4FC2-8D05-2A6E13C38711
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

hi!

the symbol =E2=80=9Csun=E2=80=9D is defined macro in solaris derived =
systems, from gcc -dM -E:
#define sun 1

and therefore can not be used as name. affected files =
grub-core/partmap/sun.c and grub-core/partmap/sunpc.c

rgds,
toomas


--Apple-Mail=_6DC16C88-2F64-4FC2-8D05-2A6E13C38711
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_38A27914-48CF-4546-9E54-04A5CF66F9D3"


--Apple-Mail=_38A27914-48CF-4546-9E54-04A5CF66F9D3
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"Content-Type" content=3D"text/html =
charset=3Dutf-8"></head><body style=3D"word-wrap: break-word; =
-webkit-nbsp-mode: space; -webkit-line-break: after-white-space;" =
class=3D"">hi!<div class=3D""><br class=3D""></div><div class=3D"">the =
symbol =E2=80=9Csun=E2=80=9D is defined macro in solaris derived =
systems, from gcc -dM -E:</div><div class=3D"">#define sun 1</div><div =
class=3D""><br class=3D""></div><div class=3D"">and therefore can not be =
used as name. affected files&nbsp;<span style=3D"font-family: Monaco; =
font-size: 10px;" class=3D"">grub-core/partmap/sun.c =
and&nbsp;</span><span style=3D"font-family: Monaco; font-size: 10px;" =
class=3D"">grub-core/partmap/sunpc.c</span></div><div class=3D""><span =
style=3D"font-family: Monaco; font-size: 10px;" class=3D""><br =
class=3D""></span></div><div class=3D""><span style=3D"font-family: =
Monaco; font-size: 10px;" class=3D"">rgds,</span></div><div =
class=3D""><span style=3D"font-family: Monaco; font-size: 10px;" =
class=3D"">toomas</span></div><div class=3D""><span style=3D"font-family: =
Monaco; font-size: 10px;" class=3D""><br class=3D""></span></div><div =
class=3D""></div></body></html>=

--Apple-Mail=_38A27914-48CF-4546-9E54-04A5CF66F9D3
Content-Disposition: attachment;
	filename=sun.diff
Content-Type: application/octet-stream;
	name="sun.diff"
Content-Transfer-Encoding: 7bit

diff --git a/grub-core/partmap/sun.c b/grub-core/partmap/sun.c
index dae3602..aac30a3 100644
--- a/grub-core/partmap/sun.c
+++ b/grub-core/partmap/sun.c
@@ -91,7 +91,7 @@ sun_partition_map_iterate (grub_disk_t disk,
   struct grub_partition p;
   union
   {
-    struct grub_sun_block sun;
+    struct grub_sun_block sun_block;
     grub_uint16_t raw[0];
   } block;
   int partnum;
@@ -103,7 +103,7 @@ sun_partition_map_iterate (grub_disk_t disk,
   if (err)
     return err;
 
-  if (GRUB_PARTMAP_SUN_MAGIC != grub_be_to_cpu16 (block.sun.magic))
+  if (GRUB_PARTMAP_SUN_MAGIC != grub_be_to_cpu16 (block.sun_block.magic))
     return grub_error (GRUB_ERR_BAD_PART_TABLE, "not a sun partition table");
 
   if (! grub_sun_is_valid (block.raw))
@@ -115,14 +115,14 @@ sun_partition_map_iterate (grub_disk_t disk,
     {
       struct grub_sun_partition_descriptor *desc;
 
-      if (block.sun.infos[partnum].id == 0
-	  || block.sun.infos[partnum].id == GRUB_PARTMAP_SUN_WHOLE_DISK_ID)
+      if (block.sun_block.infos[partnum].id == 0
+	  || block.sun_block.infos[partnum].id == GRUB_PARTMAP_SUN_WHOLE_DISK_ID)
 	continue;
 
-      desc = &block.sun.partitions[partnum];
+      desc = &block.sun_block.partitions[partnum];
       p.start = ((grub_uint64_t) grub_be_to_cpu32 (desc->start_cylinder)
-		  * grub_be_to_cpu16 (block.sun.ntrks)
-		  * grub_be_to_cpu16 (block.sun.nsect));
+		  * grub_be_to_cpu16 (block.sun_block.ntrks)
+		  * grub_be_to_cpu16 (block.sun_block.nsect));
       p.len = grub_be_to_cpu32 (desc->num_sectors);
       p.number = p.index = partnum;
       if (p.len)
diff --git a/grub-core/partmap/sunpc.c b/grub-core/partmap/sunpc.c
index 442763e..73a430c 100644
--- a/grub-core/partmap/sunpc.c
+++ b/grub-core/partmap/sunpc.c
@@ -74,7 +74,7 @@ sun_pc_partition_map_iterate (grub_disk_t disk,
   grub_partition_t p;
   union
   {
-    struct grub_sun_pc_block sun;
+    struct grub_sun_pc_block sun_block;
     grub_uint16_t raw[0];
   } block;
   int partnum;
@@ -92,7 +92,7 @@ sun_pc_partition_map_iterate (grub_disk_t disk,
       return err;
     }
   
-  if (GRUB_PARTMAP_SUN_PC_MAGIC != grub_le_to_cpu16 (block.sun.magic))
+  if (GRUB_PARTMAP_SUN_PC_MAGIC != grub_le_to_cpu16 (block.sun_block.magic))
     {
       grub_free (p);
       return grub_error (GRUB_ERR_BAD_PART_TABLE, 
@@ -111,12 +111,12 @@ sun_pc_partition_map_iterate (grub_disk_t disk,
     {
       struct grub_sun_pc_partition_descriptor *desc;
 
-      if (block.sun.partitions[partnum].id == 0
-	  || block.sun.partitions[partnum].id
+      if (block.sun_block.partitions[partnum].id == 0
+	  || block.sun_block.partitions[partnum].id
 	  == GRUB_PARTMAP_SUN_PC_WHOLE_DISK_ID)
 	continue;
 
-      desc = &block.sun.partitions[partnum];
+      desc = &block.sun_block.partitions[partnum];
       p->start = grub_le_to_cpu32 (desc->start_sector);
       p->len = grub_le_to_cpu32 (desc->num_sectors);
       p->number = partnum;

--Apple-Mail=_38A27914-48CF-4546-9E54-04A5CF66F9D3
Content-Transfer-Encoding: 7bit
Content-Type: text/html;
	charset=us-ascii

<html><head><meta http-equiv="Content-Type" content="text/html charset=us-ascii"></head><body style="word-wrap: break-word; -webkit-nbsp-mode: space; -webkit-line-break: after-white-space;" class=""><div class=""></div></body></html>
--Apple-Mail=_38A27914-48CF-4546-9E54-04A5CF66F9D3--

--Apple-Mail=_6DC16C88-2F64-4FC2-8D05-2A6E13C38711--

