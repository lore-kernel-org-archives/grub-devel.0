Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MBlLW-0003rp-MT
	for mharc-grub-devel@gnu.org; Wed, 03 Jun 2009 03:57:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MBlLU-0003qe-Jo
	for grub-devel@gnu.org; Wed, 03 Jun 2009 03:57:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MBlLQ-0003o8-QI
	for grub-devel@gnu.org; Wed, 03 Jun 2009 03:57:12 -0400
Received: from [199.232.76.173] (port=55927 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MBlLQ-0003np-Eo
	for grub-devel@gnu.org; Wed, 03 Jun 2009 03:57:08 -0400
Received: from mx20.gnu.org ([199.232.41.8]:39348)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <misc@mandriva.org>) id 1MBlLO-0006Ms-D0
	for grub-devel@gnu.org; Wed, 03 Jun 2009 03:57:06 -0400
Received: from smtp6-g21.free.fr ([212.27.42.6])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <misc@mandriva.org>) id 1MBlL2-00009O-1n
	for grub-devel@gnu.org; Wed, 03 Jun 2009 03:56:44 -0400
Received: from smtp6-g21.free.fr (localhost [127.0.0.1])
	by smtp6-g21.free.fr (Postfix) with ESMTP id 7F2E5E081D4
	for <grub-devel@gnu.org>; Wed,  3 Jun 2009 09:56:18 +0200 (CEST)
Received: from [192.168.15.237] (ivr94-12-78-224-16-7.fbx.proxad.net
	[78.224.16.7])
	by smtp6-g21.free.fr (Postfix) with ESMTP id 3BD90E0808D
	for <grub-devel@gnu.org>; Wed,  3 Jun 2009 09:56:16 +0200 (CEST)
From: Michael Scherer <misc@mandriva.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0906010311i7163f9e7n3b5f0ba5d3d450e4@mail.gmail.com>
References: <98CCCF83-70FB-4EC3-A27C-D184D14AB95D@mandriva.org>
	<20090207210244.GL988@thorin>
	<7A5F880B-2772-4E4F-AD16-BC861AACC216@mandriva.org>
	<d7ead6de0906010311i7163f9e7n3b5f0ba5d3d450e4@mail.gmail.com>
Content-Type: multipart/mixed; boundary="=-zQauRhnItyQ29XskTlfE"
Date: Wed, 03 Jun 2009 09:56:15 +0200
Message-Id: <1244015775.2297.46.camel@akroma.ephaone.org>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 (2.26.1-2.fc11) 
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Wed, 03 Jun 2009 07:57:12 -0000


--=-zQauRhnItyQ29XskTlfE
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lundi 01 juin 2009 =C3=A0 12:11 +0200, Vladimir 'phcoder' Serbinenko a
=C3=A9crit :
> On Sun, May 3, 2009 at 7:19 PM, Michael Scherer <misc@mandriva.org> wro=
te:
> >
> > Le 7 f=C3=A9vr. 09 =C3=A0 22:02, Robert Millan a =C3=A9crit :
> >
> >> On Mon, Jan 12, 2009 at 10:52:48PM +0100, Michael Scherer wrote:
> >>>
> >>> Hi,
> >>>
> >>> Here is the second patch, for hfsx support. This patch replace the
> >>> precedent.
> >>>
> >>> It is slightly more complex, and I didn't tested it on hfsx as I do
> >>> not have a proper partition.
> >>> But so far, it detect correctly config file on hfsplus.
> >>
> >> Hi,
> >>
> >> Thanks for your contribution.  Would you be willing to assign copyri=
ght to
> >> the FSF for this?  If you're fine with it, please let the FSF copyri=
ght
> >> clerk (CCed) know so he can send you the form.
> >
> >
> > Thanks to some postal problems, it took some months to get the copyri=
ght
> > assignement
> > to me. So, now it is over and I think you can apply the patch, I have
> >  rediffed against latest svn.
> >
> > I tried to test it again, just in case, but grub is failling with "me=
nuentry
> > , command not found." I will investigate a little
> > bit more.
> >
> Hello, thank you for your contribution

Well, thanks for taking time to review :)

>  static int
> +grub_hfsplus_is_case_insentive (struct grub_hfsplus_data *data)
> +{
> You can declare this function as inline. This way you also doesn't
> need to temporarily save its result for performance

Indeed, here is a new patch.

Just for my own curiosity, isn't the inlining of function automatic with
gcc and recent compiler ?

> @@ -218,6 +228,7 @@ struct grub_hfsplus_data
>    /* This is the offset into the physical disk for an embedded HFS+
>       filesystem (one inside a plain HFS wrapper).  */
>    int embedded_offset;
> +  int catalog_cmp_key;
> Where is this used? I see that you set it to a value but don't see you
> actually using it

in grub_hfsplus_is_case_insentive, in the case of GRUB_HFSPLUSX_MAGIC :

+      case GRUB_HFSPLUSX_MAGIC:
+        return data->catalog_cmp_key =3D=3D GRUB_HFSPLUSX_CASEFOLDING;


--=20
Michael Scherer

--=-zQauRhnItyQ29XskTlfE
Content-Disposition: attachment; filename="grub-hfsplus.diff"
Content-Type: text/x-patch; name="grub-hfsplus.diff"; charset="UTF-8"
Content-Transfer-Encoding: 7bit

diff --git a/ChangeLog b/ChangeLog
index 893a21c..58c544c 100644
--- a/ChangeLog
+++ b/ChangeLog
@@ -1,3 +1,9 @@
+2009-06-03  Michael Scherer  <misc@mandriva.org>
+
+	* fs/hfsplus.c: Complete support of hfs+ and hfsx, by doing
+	case insensitive comparaison when needed ( ie for hfsplus, and depending
+	on some settings for hfsx, found in the header )
+
 2009-05-26  Pavel Roskin  <proski@gnu.org>
 
 	* genmk.rb: Avoid shadowing variable `s', rename the outer `s'
@@ -3106,7 +3112,6 @@
 	(freetype_libs): Likewise.
 
 	* util/grub-mkfont.c: New file.
-
 2009-01-12  Christian Franke  <franke@computer.org>
 
 	* disk/ata.c (grub_ata_pciinit): Fix bit numbers of compatibility
diff --git a/fs/hfsplus.c b/fs/hfsplus.c
index 69794c9..4e3a32a 100644
--- a/fs/hfsplus.c
+++ b/fs/hfsplus.c
@@ -99,6 +99,13 @@ struct grub_hfsplus_btheader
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
@@ -694,6 +706,20 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree *btree,
     }
 }
 
+static inline int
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
 static int
 grub_hfsplus_iterate_dir (grub_fshelp_node_t dir,
 			  int NESTED_FUNC_ATTR
@@ -772,7 +798,8 @@ grub_hfsplus_iterate_dir (grub_fshelp_node_t dir,
 	catkey->name[i] = grub_be_to_cpu16 (catkey->name[i]);
 
       /* hfs+ is case insensitive.  */
-      type |= GRUB_FSHELP_CASE_INSENSITIVE;
+      if (grub_hfsplus_is_case_insentive (dir->data))
+          type |= GRUB_FSHELP_CASE_INSENSITIVE;
 
       /* Only accept valid nodes.  */
       if (grub_strlen (filename) == grub_be_to_cpu16 (catkey->namelen))

--=-zQauRhnItyQ29XskTlfE--



