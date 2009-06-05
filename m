Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MCf1G-0005Sq-7z
	for mharc-grub-devel@gnu.org; Fri, 05 Jun 2009 15:24:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MCf1D-0005S2-Oh
	for grub-devel@gnu.org; Fri, 05 Jun 2009 15:23:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MCf18-0005Po-IC
	for grub-devel@gnu.org; Fri, 05 Jun 2009 15:23:59 -0400
Received: from [199.232.76.173] (port=46657 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MCf18-0005Pk-CO
	for grub-devel@gnu.org; Fri, 05 Jun 2009 15:23:54 -0400
Received: from smtp3-g21.free.fr ([212.27.42.3]:54345)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <misc@mandriva.org>) id 1MCf17-0006NN-68
	for grub-devel@gnu.org; Fri, 05 Jun 2009 15:23:54 -0400
Received: from smtp3-g21.free.fr (localhost [127.0.0.1])
	by smtp3-g21.free.fr (Postfix) with ESMTP id 5DA8D81811E
	for <grub-devel@gnu.org>; Fri,  5 Jun 2009 21:23:27 +0200 (CEST)
Received: from [192.168.15.237] (ivr94-12-78-224-16-7.fbx.proxad.net
	[78.224.16.7])
	by smtp3-g21.free.fr (Postfix) with ESMTP id 5100A8180E6
	for <grub-devel@gnu.org>; Fri,  5 Jun 2009 21:23:25 +0200 (CEST)
From: Michael Scherer <misc@mandriva.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1244064185.20653.37.camel@mj>
References: <98CCCF83-70FB-4EC3-A27C-D184D14AB95D@mandriva.org>
	<20090207210244.GL988@thorin>
	<7A5F880B-2772-4E4F-AD16-BC861AACC216@mandriva.org>
	<d7ead6de0906010311i7163f9e7n3b5f0ba5d3d450e4@mail.gmail.com>
	<1244015775.2297.46.camel@akroma.ephaone.org>
	<d7ead6de0906030226p5b7683c3n49816dec95424624@mail.gmail.com>
	<1244026488.5031.2.camel@akroma.ephaone.org>
	<1244064185.20653.37.camel@mj>
Content-Type: multipart/mixed; boundary="=-bzJXlMZJ6SXbjmdvi0gr"
Date: Fri, 05 Jun 2009 21:23:24 +0200
Message-Id: <1244229804.4857.154.camel@akroma.ephaone.org>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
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
X-List-Received-Date: Fri, 05 Jun 2009 19:24:00 -0000


--=-bzJXlMZJ6SXbjmdvi0gr
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mercredi 03 juin 2009 =C3=A0 17:23 -0400, Pavel Roskin a =C3=A9crit :
> Hello!
>=20
> I think the ChangeLog needs to be improved.  It's immodest to claim
> "complete" support for something.  It's a very strong statement.  It's
> better to say "improve".  Or better yet, let's be specific.  Also pleas=
e
> spell check the entry.  "insensitive" and "insentive" is not the same.

Hi,=20

Sorry, I am far from being a native english speaker, so that's why some
badly translated expression slipped in and I didn't paid much attention
to the changelog, I was more concerned by the code formating.

> You want the former.   Please end sentences with a period.  I would
> write the ChangeLog entry as:
>=20
> 	* fs/hfsplus.c: Use case sensitive comparison for hfsx when
> 	required by the filesystem settings.
>=20
> Actually, it would be better to list the functions involved.  I just
> want to show how long descriptions can be improved.
>
> I also prefer not to use any negative logic, and it's easier to get it
> wrong.  Humans are notoriously bad at logic.  Let's have
> grub_hfsplus_is_case_sensitive().  I would write it like this:
>=20
> static inline int
> grub_hfsplus_is_case_sensitive (struct grub_hfsplus_data *data)
> {
>   if ((grub_be_to_cpu16 (data->volheader.magic) =3D=3D GRUB_HFSPLUSX_MA=
GIC)
>       && (data->catalog_cmp_key =3D=3D GRUB_HFSPLUSX_BINARYCOMPARE))
>     return 1;
>   else
>     return 0;
> }
>=20
> No need to handle unknown magic numbers.

Ok, I have taken in account your remark. Here is another patch.


>=20
> We may need to use a comparison table as in hfs.c, as least for the
> first 256 Unicode characters, but it's a separate issue.

That a little bit too complex for me, I have just patched grub for the
simplest case, and for the issue I faced on my own computer.=20

--=20
Michael Scherer

--=-bzJXlMZJ6SXbjmdvi0gr
Content-Disposition: attachment; filename="grub-hfsplus.diff"
Content-Type: text/x-patch; name="grub-hfsplus.diff"; charset="UTF-8"
Content-Transfer-Encoding: 7bit

diff --git a/ChangeLog b/ChangeLog
index 60ed1a6..5b29a7c 100644
--- a/ChangeLog
+++ b/ChangeLog
@@ -1,3 +1,11 @@
+2009-06-05  Michael Scherer  <misc@mandriva.org>
+
+	* fs/hfsplus.c (grub_hfsplus_iterate_dir, grub_hfsplus_is_case_sensitive): 
+	use case sensitive comparison for hfsx when required by the filesystem 
+	settings.
+	(grub_hfsplus_mount) : copy filesystem setting for case
+	sensitive comparison.
+
 2009-06-05  Vladimir Serbinenko  <phcoder@gmail.com>
 
 	* conf/i386-pc.rmk (efiemu_mod_CFLAGS): remove -Werror -Wall
diff --git a/fs/hfsplus.c b/fs/hfsplus.c
index 69794c9..1c559ee 100644
--- a/fs/hfsplus.c
+++ b/fs/hfsplus.c
@@ -99,6 +99,13 @@ struct grub_hfsplus_btheader
   grub_uint32_t last_leaf_node;
   grub_uint16_t nodesize;
   grub_uint16_t keysize;
+  grub_uint32_t total_nodes;
+  grub_uint32_t free_nodes;
+  grub_uint16_t reserved1;
+  grub_uint32_t clump_size;  /* ignored */
+  grub_uint8_t btree_type;
+  grub_uint8_t key_compare;
+  grub_uint32_t attributes;
 } __attribute__ ((packed));
 
 /* The on disk layout of a catalog key.  */
@@ -164,6 +171,9 @@ enum grub_hfsplus_filetype
     GRUB_HFSPLUS_FILETYPE_REG_THREAD = 4
   };
 
+#define GRUB_HFSPLUSX_BINARYCOMPARE 0xCF
+#define GRUB_HFSPLUSX_CASEFOLDING   0xBC
+
 /* Internal representation of a catalog key.  */
 struct grub_hfsplus_catkey_internal
 {
@@ -224,6 +234,7 @@ struct grub_hfsplus_data
   /* This is the offset into the physical disk for an embedded HFS+
      filesystem (one inside a plain HFS wrapper).  */
   int embedded_offset;
+  int catalog_cmp_key;
 };
 
 static grub_dl_t my_mod;
@@ -464,6 +475,7 @@ grub_hfsplus_mount (grub_disk_t disk)
 
   data->catalog_tree.root = grub_be_to_cpu32 (header.root);
   data->catalog_tree.nodesize = grub_be_to_cpu16 (header.nodesize);
+  data->catalog_cmp_key = header.key_compare;
 
   if (! grub_hfsplus_read_file (&data->extoverflow_tree.file, 0,
 				sizeof (struct grub_hfsplus_btnode),
@@ -694,6 +706,16 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree *btree,
     }
 }
 
+static inline int
+grub_hfsplus_is_case_sensitive (struct grub_hfsplus_data *data)
+{
+  if ((grub_be_to_cpu16 (data->volheader.magic) == GRUB_HFSPLUSX_MAGIC)
+         && (data->catalog_cmp_key == GRUB_HFSPLUSX_BINARYCOMPARE))
+    return 1;
+  else
+    return 0;
+}
+
 static int
 grub_hfsplus_iterate_dir (grub_fshelp_node_t dir,
 			  int NESTED_FUNC_ATTR
@@ -772,7 +794,8 @@ grub_hfsplus_iterate_dir (grub_fshelp_node_t dir,
 	catkey->name[i] = grub_be_to_cpu16 (catkey->name[i]);
 
       /* hfs+ is case insensitive.  */
-      type |= GRUB_FSHELP_CASE_INSENSITIVE;
+      if (!grub_hfsplus_is_case_sensitive (dir->data))
+          type |= GRUB_FSHELP_CASE_INSENSITIVE;
 
       /* Only accept valid nodes.  */
       if (grub_strlen (filename) == grub_be_to_cpu16 (catkey->namelen))

--=-bzJXlMZJ6SXbjmdvi0gr--



