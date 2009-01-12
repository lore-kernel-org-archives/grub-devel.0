Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LMUiT-0005G8-9P
	for mharc-grub-devel@gnu.org; Mon, 12 Jan 2009 16:53:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LMUiR-0005Do-3c
	for grub-devel@gnu.org; Mon, 12 Jan 2009 16:52:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LMUiP-0005Bt-G1
	for grub-devel@gnu.org; Mon, 12 Jan 2009 16:52:58 -0500
Received: from [199.232.76.173] (port=47716 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LMUiP-0005Bf-3Y
	for grub-devel@gnu.org; Mon, 12 Jan 2009 16:52:57 -0500
Received: from nanardon.zarb.org ([82.238.220.82]:43971)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <misc@mandriva.org>) id 1LMUiO-00055y-0G
	for grub-devel@gnu.org; Mon, 12 Jan 2009 16:52:56 -0500
Received: by nanardon.zarb.org (Postfix, from userid 65534)
	id 5AA102164F1; Mon, 12 Jan 2009 22:52:55 +0100 (CET)
Received: from jolrael.ephaone.org (sisay.home.nanardon.zarb.org
	[192.168.76.118])
	by nanardon.zarb.org (Postfix) with ESMTP id 49575216466
	for <grub-devel@gnu.org>; Mon, 12 Jan 2009 22:52:55 +0100 (CET)
Message-Id: <98CCCF83-70FB-4EC3-A27C-D184D14AB95D@mandriva.org>
From: Michael Scherer <misc@mandriva.org>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=Apple-Mail-27-86898097
Mime-Version: 1.0 (Apple Message framework v930.3)
Date: Mon, 12 Jan 2009 22:52:48 +0100
X-Mailer: Apple Mail (2.930.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH] support of hfsx ( case comparaison )
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 12 Jan 2009 21:52:59 -0000


--Apple-Mail-27-86898097
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed;
	delsp=yes
Content-Transfer-Encoding: 7bit

Hi,

Here is the second patch, for hfsx support. This patch replace the  
precedent.

It is slightly more complex, and I didn't tested it on hfsx as I do  
not have a proper partition.
But so far, it detect correctly config file on hfsplus.

-- 
Michael Scherer


--Apple-Mail-27-86898097
Content-Disposition: attachment;
	filename=grub.hfsx.support.diff
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name="grub.hfsx.support.diff"
Content-Transfer-Encoding: 7bit

diff --git a/ChangeLog b/ChangeLog
index b77f438..d52d8ad 100644
--- a/ChangeLog
+++ b/ChangeLog
@@ -1,3 +1,9 @@
+2009-01-12  Michael Scherer  <misc@mandriva.org>
+
+	* fs/hfsplus.c: Complete support of hfs+ and hfsx, by doing
+	case insensitive comparaison when needed ( ie for hfsplus, and depending
+	on some settings for hfsx, found in the header )
+
 2009-01-12  Christian Franke  <franke@computer.org>
 
 	* disk/ata.c (grub_ata_pciinit): Fix bit numbers of compatibility
diff --git a/fs/hfsplus.c b/fs/hfsplus.c
index e6493ce..3302724 100644
--- a/fs/hfsplus.c
+++ b/fs/hfsplus.c
@@ -96,6 +96,13 @@ struct grub_hfsplus_btheader
   grub_uint32_t last_leaf_node;
   grub_uint16_t nodesize;
   grub_uint16_t keysize;
+  grub_uint32_t total_nodes;
+  grub_uint32_t free_nodes;
+  grub_uint16_t reserved1;
+  grub_uint32_t clump_size;  // ignored
+  grub_uint8_t btree_type;
+  grub_uint8_t key_compare;
+  grub_uint32_t attributes;
 } __attribute__ ((packed));
 
 /* The on disk layout of a catalog key.  */
@@ -159,6 +166,9 @@ enum grub_hfsplus_filetype
     GRUB_HFSPLUS_FILETYPE_REG_THREAD = 4
   };
 
+#define GRUB_HFSPLUSX_BINARYCOMPARE 0xCF
+#define GRUB_HFSPLUSX_CASEFOLDING   0xBC
+
 /* Internal representation of a catalog key.  */
 struct grub_hfsplus_catkey_internal
 {
@@ -218,6 +228,7 @@ struct grub_hfsplus_data
   /* This is the offset into the physical disk for an embedded HFS+
      filesystem (one inside a plain HFS wrapper).  */
   int embedded_offset;
+  int catalog_cmp_key;
 };
 
 #ifndef GRUB_UTIL
@@ -460,6 +471,7 @@ grub_hfsplus_mount (grub_disk_t disk)
 
   data->catalog_tree.root = grub_be_to_cpu32 (header.root);
   data->catalog_tree.nodesize = grub_be_to_cpu16 (header.nodesize);
+  data->catalog_cmp_key = header.key_compare;
 
   if (! grub_hfsplus_read_file (&data->extoverflow_tree.file, 0,
 				sizeof (struct grub_hfsplus_btnode),
@@ -691,6 +703,20 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree *btree,
 }
 
 static int
+grub_hfsplus_is_case_insentive (struct grub_hfsplus_data *data)
+{
+  switch (grub_be_to_cpu16 (data->volheader.magic))
+    {
+      case GRUB_HFSPLUS_MAGIC:
+        return 1;
+      case GRUB_HFSPLUSX_MAGIC:
+        return data->catalog_cmp_key == GRUB_HFSPLUSX_CASEFOLDING;
+      default:
+        return 0;
+    }
+}
+
+static int
 grub_hfsplus_iterate_dir (grub_fshelp_node_t dir,
 			  int NESTED_FUNC_ATTR
 			  (*hook) (const char *filename,
@@ -698,6 +724,7 @@ grub_hfsplus_iterate_dir (grub_fshelp_node_t dir,
 				   grub_fshelp_node_t node))
 {
   int ret = 0;
+  int fs_case_insensitive = grub_hfsplus_is_case_insentive(dir->data);
   
   auto int list_nodes (void *record);
   int list_nodes (void *record)
@@ -767,6 +794,10 @@ grub_hfsplus_iterate_dir (grub_fshelp_node_t dir,
       for (i = 0; i < grub_be_to_cpu16 (catkey->namelen); i++)
 	catkey->name[i] = grub_be_to_cpu16 (catkey->name[i]);
 
+      /* hfs+ is case insensitive */
+      if (fs_case_insensitive)
+          type |= GRUB_FSHELP_CASE_INSENSITIVE;
+
       /* Only accept valid nodes.  */
       if (grub_strlen (filename) == grub_be_to_cpu16 (catkey->namelen))
 	{

--Apple-Mail-27-86898097
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed
Content-Transfer-Encoding: 7bit



--Apple-Mail-27-86898097--


