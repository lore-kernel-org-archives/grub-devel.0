Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0ffs-0001TN-IE
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 13:40:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0ffq-0001Sp-II
	for grub-devel@gnu.org; Sun, 03 May 2009 13:40:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0ffl-0001Rd-Uf
	for grub-devel@gnu.org; Sun, 03 May 2009 13:40:22 -0400
Received: from [199.232.76.173] (port=39448 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0ffl-0001RZ-RR
	for grub-devel@gnu.org; Sun, 03 May 2009 13:40:17 -0400
Received: from ryu.zarb.org ([212.85.158.22]:47591)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <misc@mandriva.org>) id 1M0ffl-0006zm-62
	for grub-devel@gnu.org; Sun, 03 May 2009 13:40:17 -0400
Received: from localhost (localhost [127.0.0.1])
	by ryu.zarb.org (Postfix) with ESMTP id 9D07E3F63B
	for <grub-devel@gnu.org>; Sun,  3 May 2009 19:19:46 +0200 (CEST)
X-Virus-Scanned: amavisd-new at zarb.org
Received: from ryu.zarb.org ([127.0.0.1])
	by localhost (ryu.zarb.org [127.0.0.1]) (amavisd-new, port 10025)
	with ESMTP id KAtheUg9hUjb for <grub-devel@gnu.org>;
	Sun,  3 May 2009 19:19:45 +0200 (CEST)
Received: from jolrael.ephaone.org (ivr94-12-78-224-16-7.fbx.proxad.net
	[78.224.16.7]) by ryu.zarb.org (Postfix) with ESMTPSA id 75F6D3F63A
	for <grub-devel@gnu.org>; Sun,  3 May 2009 19:19:45 +0200 (CEST)
Message-Id: <7A5F880B-2772-4E4F-AD16-BC861AACC216@mandriva.org>
From: Michael Scherer <misc@mandriva.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090207210244.GL988@thorin>
Content-Type: multipart/mixed; boundary=Apple-Mail-4-1070979676
Mime-Version: 1.0 (Apple Message framework v930.3)
Date: Sun, 3 May 2009 19:19:44 +0200
References: <98CCCF83-70FB-4EC3-A27C-D184D14AB95D@mandriva.org>
	<20090207210244.GL988@thorin>
X-Mailer: Apple Mail (2.930.3)
X-detected-operating-system: by monty-python.gnu.org: Windows 98 (1)
X-Greylist: delayed 1205 seconds by postgrey-1.27 at monty-python;
	Sun, 03 May 2009 13:39:55 EDT
Subject: Re: [PATCH] support of hfsx ( case comparaison )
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
X-List-Received-Date: Sun, 03 May 2009 17:40:22 -0000


--Apple-Mail-4-1070979676
Content-Type: text/plain;
	charset=ISO-8859-1;
	format=flowed;
	delsp=yes
Content-Transfer-Encoding: quoted-printable


Le 7 f=E9vr. 09 =E0 22:02, Robert Millan a =E9crit :

> On Mon, Jan 12, 2009 at 10:52:48PM +0100, Michael Scherer wrote:
>> Hi,
>>
>> Here is the second patch, for hfsx support. This patch replace the
>> precedent.
>>
>> It is slightly more complex, and I didn't tested it on hfsx as I do
>> not have a proper partition.
>> But so far, it detect correctly config file on hfsplus.
>
> Hi,
>
> Thanks for your contribution.  Would you be willing to assign =20
> copyright to
> the FSF for this?  If you're fine with it, please let the FSF =20
> copyright
> clerk (CCed) know so he can send you the form.


Thanks to some postal problems, it took some months to get the =20
copyright assignement
to me. So, now it is over and I think you can apply the patch, I have  =20=

rediffed against latest svn.

I tried to test it again, just in case, but grub is failling with =20
"menuentry , command not found." I will investigate a little
bit more.

Here is a updated patch.


--Apple-Mail-4-1070979676
Content-Disposition: attachment;
	filename=grub-hfsplus.diff
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name="grub-hfsplus.diff"
Content-Transfer-Encoding: 7bit

diff --git a/ChangeLog b/ChangeLog
index 2cf8f8f..e7e8530 100644
--- a/ChangeLog
+++ b/ChangeLog
@@ -1,3 +1,9 @@
+2009-05-03  Michael Scherer <misc@mandriva.org>
+
+	* fs/hfsplus.c: Complete support of hfs+ and hfsx, by doing
+	case insensitive comparaison when needed ( ie for hfsplus, and depending
+	on some settings for hfsx, found in the header )
+
 2009-05-03  Bean  <bean123ch@gmail.com> Vladimir Serbinenko <phcoder@gmail.com>
 
 	FreeBSD 64-bit support
diff --git a/fs/hfsplus.c b/fs/hfsplus.c
index 82ec880..8950b57 100644
--- a/fs/hfsplus.c
+++ b/fs/hfsplus.c
@@ -98,6 +98,13 @@ struct grub_hfsplus_btheader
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
@@ -163,6 +170,9 @@ enum grub_hfsplus_filetype
     GRUB_HFSPLUS_FILETYPE_REG_THREAD = 4
   };
 
+#define GRUB_HFSPLUSX_BINARYCOMPARE 0xCF
+#define GRUB_HFSPLUSX_CASEFOLDING   0xBC
+
 /* Internal representation of a catalog key.  */
 struct grub_hfsplus_catkey_internal
 {
@@ -223,6 +233,7 @@ struct grub_hfsplus_data
   /* This is the offset into the physical disk for an embedded HFS+
      filesystem (one inside a plain HFS wrapper).  */
   int embedded_offset;
+  int catalog_cmp_key;
 };
 
 #ifndef GRUB_UTIL
@@ -465,6 +476,7 @@ grub_hfsplus_mount (grub_disk_t disk)
 
   data->catalog_tree.root = grub_be_to_cpu32 (header.root);
   data->catalog_tree.nodesize = grub_be_to_cpu16 (header.nodesize);
+  data->catalog_cmp_key = header.key_compare;
 
   if (! grub_hfsplus_read_file (&data->extoverflow_tree.file, 0,
 				sizeof (struct grub_hfsplus_btnode),
@@ -696,6 +708,20 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree *btree,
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
@@ -703,6 +729,7 @@ grub_hfsplus_iterate_dir (grub_fshelp_node_t dir,
 				   grub_fshelp_node_t node))
 {
   int ret = 0;
+  int fs_case_insensitive = grub_hfsplus_is_case_insentive(dir->data);
   
   auto int list_nodes (void *record);
   int list_nodes (void *record)
@@ -773,7 +800,8 @@ grub_hfsplus_iterate_dir (grub_fshelp_node_t dir,
 	catkey->name[i] = grub_be_to_cpu16 (catkey->name[i]);
 
       /* hfs+ is case insensitive.  */
-      type |= GRUB_FSHELP_CASE_INSENSITIVE;
+      if (fs_case_insensitive)
+          type |= GRUB_FSHELP_CASE_INSENSITIVE;
 
       /* Only accept valid nodes.  */
       if (grub_strlen (filename) == grub_be_to_cpu16 (catkey->namelen))

--Apple-Mail-4-1070979676
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed
Content-Transfer-Encoding: 7bit


-- 
Michael Scherer
--Apple-Mail-4-1070979676--


