Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UZSV2-0004YU-De
	for mharc-grub-devel@gnu.org; Mon, 06 May 2013 16:59:08 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50085)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <me@massimo-maggi.eu>) id 1UZSUs-0004Ra-0o
	for grub-devel@gnu.org; Mon, 06 May 2013 16:59:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <me@massimo-maggi.eu>) id 1UZSUj-0002CE-08
	for grub-devel@gnu.org; Mon, 06 May 2013 16:58:57 -0400
Received: from mmserver.massimo-maggi.eu ([94.23.66.90]:53674)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <me@massimo-maggi.eu>) id 1UZSUi-00028B-8b
	for grub-devel@gnu.org; Mon, 06 May 2013 16:58:48 -0400
Received: from [IPv6:2001:b05:f:ffff::25] (unknown [IPv6:2001:b05:f:ffff::25])
	by mmserver.massimo-maggi.eu (Postfix) with ESMTPSA id 11DB43A8;
	Mon,  6 May 2013 22:58:44 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=massimo-maggi.eu;
	s=mmserver; t=1367873926;
	bh=GL5dle+zgHlT42vV+hLd6l7LGfdEk12YlzWtSpuHysg=;
	h=Date:From:To:CC:Subject:References:In-Reply-To;
	b=loOo8mMF/dkuzDmAYtwE8ZxPMsZZzCaNNjdFeBPnupp/nRJ5qQ9UuCKvttvpTPPNZ
	cluG3O29Vcr/GQaKBGtay4Dpn9JcbtWMtd4zzR36B8ThRdBTR8FRmIONgH8RDPH5WZ
	1Lp8QM1MorVnNIhxFGvwVxEE9s18pDDwcM46PpAk=
Message-ID: <51881A91.6050603@massimo-maggi.eu>
Date: Mon, 06 May 2013 23:03:13 +0200
From: Massimo Maggi <me@massimo-maggi.eu>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130505 Thunderbird/17.0.5
MIME-Version: 1.0
To: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
Subject: Re: [PATCH 1/5] Fix reporting of RAIDZ vdevs in zfsinfo
References: <cover.1359973957.git.me@massimo-maggi.eu>
	<510F96B1.6080509@massimo-maggi.eu> <5185928A.9060905@gmail.com>
	<5187C6B6.1060709@massimo-maggi.eu> <5187F205.8000105@gmail.com>
In-Reply-To: <5187F205.8000105@gmail.com>
X-Enigmail-Version: 1.6a1pre
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="----enig2BVVAIGXSPPUHILSIVPNO"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 94.23.66.90
Cc: grub-devel@gnu.org, ryao@cs.stonybrook.edu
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
X-List-Received-Date: Mon, 06 May 2013 20:59:06 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2BVVAIGXSPPUHILSIVPNO
Content-Type: multipart/mixed;
 boundary="------------070505050202050804020407"

This is a multi-part message in MIME format.
--------------070505050202050804020407
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Nella citazione in data lun 06 mag 2013 20:10:13 CEST, Vladimir
'=CF=86-coder/phcoder' Serbinenko ha scritto:
>
> I meant other patches as well. Can you resend them as attachements?
>
Yes, you can find them attached to this message.

However I should warn you that few days ago some users have found that
the patch number 3 causes an infinite loop in grub2-probe when probing
non-ZFS partitions.
The problem is not easily reproducible and is being tracked on:
https://github.com/maxximino/grub2/issues/1
https://bugs.gentoo.org/show_bug.cgi?id=3D462740

I have an hypotesis about the problem (and corresponding fix), but I
need feedback from users in order to be sure that I've catched it.
Richard Yao found a workaround for this problem by reverting part of the
patch 3 "Refactoring of function nvlist_find_value", that I've ported
from IllumOS in order to keep the code as similar as possible (to ease
ports of future ZFS features).

There is also a minor cosmetic issue, as in patch 4 I've mistakenly left
a bogus feature, that gets removed by patch 5.

When the issue about the infinite loop gets fully understood and fixed,
I'll send an updated set of patches.
What do you think about excluding the refactoring of nvlist_find_value
and keeping the codebase of ZFS in Grub2 less consistent with ZFS in
Grub1/IllumOS where AFAIK new features are primarily developed?

Regards,
Massimo Maggi

--------------070505050202050804020407
Content-Type: text/x-patch;
 name="0001-Fix-reporting-of-RAIDZ-vdevs-in-zfsinfo.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="0001-Fix-reporting-of-RAIDZ-vdevs-in-zfsinfo.patch"

diff --git a/grub-core/fs/zfs/zfsinfo.c b/grub-core/fs/zfs/zfsinfo.c
index fdb587a..c96bf21 100644
--- a/grub-core/fs/zfs/zfsinfo.c
+++ b/grub-core/fs/zfs/zfsinfo.c
@@ -132,21 +132,31 @@ print_vdev_info (char *nvlist, int tab)
       grub_free (path);
       return GRUB_ERR_NONE;
     }
+  char is_mirror=3D(grub_strcmp(type,VDEV_TYPE_MIRROR) =3D=3D 0);
+  char is_raidz=3D(grub_strcmp(type,VDEV_TYPE_RAIDZ) =3D=3D 0);
=20
-  if (grub_strcmp (type, VDEV_TYPE_MIRROR) =3D=3D 0)
+  if (is_mirror || is_raidz)
     {
       int nelm, i;
=20
       nelm =3D grub_zfs_nvlist_lookup_nvlist_array_get_nelm
 	(nvlist, ZPOOL_CONFIG_CHILDREN);
=20
+      if(is_mirror){
+	 grub_puts_ (N_("This VDEV is a mirror"));
+      }
+      else if(is_raidz){
+	 grub_uint64_t parity;
+	 grub_zfs_nvlist_lookup_uint64(nvlist,"nparity",&parity);
+	 grub_printf_ (N_("This VDEV is a RAIDZ%llu\n"),(unsigned long long)par=
ity);
+      }
       print_tabs (tab);
       if (nelm <=3D 0)
 	{
-	  grub_puts_ (N_("Incorrect mirror"));
+	  grub_puts_ (N_("Incorrect VDEV"));
 	  return GRUB_ERR_NONE;
 	}
-      grub_printf_ (N_("Mirror with %d children\n"), nelm);
+      grub_printf_ (N_("VDEV with %d children\n"), nelm);
       print_state (nvlist, tab);
       for (i =3D 0; i < nelm; i++)
 	{
@@ -162,14 +172,14 @@ print_vdev_info (char *nvlist, int tab)
 		 total element number. And the number itself is fine,
 		 only the element isn't.
 	      */
-	      grub_printf_ (N_("Mirror element number %d isn't correct\n"), i);=

+	      grub_printf_ (N_("VDEV element number %d isn't correct\n"), i);
 	      continue;
 	    }
=20
 	  /* TRANSLATORS: it's the element carying the number %d, not
 	     total element number. This is used in enumeration
 	     "Element number 1", "Element number 2", ... */
-	  grub_printf_ (N_("Mirror element number %d:\n"), i);
+	  grub_printf_ (N_("VDEV element number %d:\n"), i);
 	  print_vdev_info (child, tab + 1);
=20
 	  grub_free (child);


--------------070505050202050804020407
Content-Type: text/x-patch;
 name="0002-Accept-pool-version-5000-for-feature-flags.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="0002-Accept-pool-version-5000-for-feature-flags.patch"

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index 822d65b..3ea9c95 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -490,15 +490,11 @@ uberblock_verify (uberblock_phys_t * ub, grub_uint6=
4_t offset,
=20
   if (grub_zfs_to_cpu64 (uber->ub_magic, GRUB_ZFS_LITTLE_ENDIAN)
       =3D=3D UBERBLOCK_MAGIC
-      && grub_zfs_to_cpu64 (uber->ub_version, GRUB_ZFS_LITTLE_ENDIAN) > =
0=20
-      && grub_zfs_to_cpu64 (uber->ub_version, GRUB_ZFS_LITTLE_ENDIAN)
-      <=3D SPA_VERSION)
-    endian =3D GRUB_ZFS_LITTLE_ENDIAN;
+      && SPA_VERSION_IS_SUPPORTED(grub_zfs_to_cpu64 (uber->ub_version, G=
RUB_ZFS_LITTLE_ENDIAN)))
+     endian =3D GRUB_ZFS_LITTLE_ENDIAN;
=20
   if (grub_zfs_to_cpu64 (uber->ub_magic, GRUB_ZFS_BIG_ENDIAN) =3D=3D UBE=
RBLOCK_MAGIC
-      && grub_zfs_to_cpu64 (uber->ub_version, GRUB_ZFS_BIG_ENDIAN) > 0=20
-      && grub_zfs_to_cpu64 (uber->ub_version, GRUB_ZFS_BIG_ENDIAN)
-      <=3D SPA_VERSION)
+      && SPA_VERSION_IS_SUPPORTED(grub_zfs_to_cpu64 (uber->ub_version, G=
RUB_ZFS_BIG_ENDIAN)))
     endian =3D GRUB_ZFS_BIG_ENDIAN;
=20
   if (endian =3D=3D GRUB_ZFS_UNKNOWN_ENDIAN)
@@ -845,13 +841,13 @@ check_pool_label (struct grub_zfs_data *data,
     }
   grub_dprintf ("zfs", "check 8 passed\n");
=20
-  if (version > SPA_VERSION)
+  if (!SPA_VERSION_IS_SUPPORTED(version))
     {
       grub_free (nvlist);
       return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
 			 "too new version %llu > %llu",
 			 (unsigned long long) version,
-			 (unsigned long long) SPA_VERSION);
+			 (unsigned long long) SPA_VERSION_BEFORE_FEATURES);
     }
   grub_dprintf ("zfs", "check 9 passed\n");
=20
diff --git a/include/grub/zfs/zfs.h b/include/grub/zfs/zfs.h
index e326c8b..20b23b7 100644
--- a/include/grub/zfs/zfs.h
+++ b/include/grub/zfs/zfs.h
@@ -36,8 +36,13 @@ typedef enum grub_zfs_endian
 /*
  * On-disk version number.
  */
-#define	SPA_VERSION			33ULL
-
+#define	SPA_VERSION_INITIAL		1ULL
+#define	SPA_VERSION_BEFORE_FEATURES	33ULL
+#define	SPA_VERSION			5000ULL
+#define	SPA_VERSION_FEATURES		5000ULL
+#define	SPA_VERSION_IS_SUPPORTED(v) \
+	(((v) >=3D SPA_VERSION_INITIAL && (v) <=3D SPA_VERSION_BEFORE_FEATURES)=
 || \
+	((v) >=3D SPA_VERSION_FEATURES && (v) <=3D SPA_VERSION))
 /*
  * The following are configuration names used in the nvlist describing a=
 pool's
  * configuration.


--------------070505050202050804020407
Content-Type: text/x-patch;
 name="0003-Refactoring-of-function-nvlist_find_value.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="0003-Refactoring-of-function-nvlist_find_value.patch"

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index 3ea9c95..7f76445 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -2,6 +2,7 @@
  *  GRUB  --  GRand Unified Bootloader
  *  Copyright (C) 1999,2000,2001,2002,2003,2004,2009,2010,2011  Free Sof=
tware Foundation, Inc.
  *  Copyright 2010  Sun Microsystems, Inc.
+ *  Copyright (c) 2012 by Delphix. All rights reserved.
  *
  *  GRUB is free software; you can redistribute it and/or modify
  *  it under the terms of the GNU General Public License as published by=

@@ -768,6 +769,155 @@ fill_vdev_info (struct grub_zfs_data *data,
 }
=20
 /*
+ * For a given XDR packed nvlist, verify the first 4 bytes and move on.
+ *
+ * An XDR packed nvlist is encoded as (comments from nvs_xdr_create) :
+ *
+ *      encoding method/host endian     (4 bytes)
+ *      nvl_version                     (4 bytes)
+ *      nvl_nvflag                      (4 bytes)
+ *	encoded nvpairs:
+ *		encoded size of the nvpair      (4 bytes)
+ *		decoded size of the nvpair      (4 bytes)
+ *		name string size                (4 bytes)
+ *		name string data                (sizeof(NV_ALIGN4(string))
+ *		data type                       (4 bytes)
+ *		# of elements in the nvpair     (4 bytes)
+ *		data
+ *      2 zero's for the last nvpair
+ *		(end of the entire list)	(8 bytes)
+ *
+ */
+
+/*
+ * The nvlist_next_nvpair() function returns a handle to the next nvpair=
 in the
+ * list following nvpair. If nvpair is NULL, the first pair is returned.=
 If
+ * nvpair is the last pair in the nvlist, NULL is returned.
+ */
+static const char *
+nvlist_next_nvpair(const char *nvl, const char *nvpair)
+{
+	const char *nvp;
+	int encode_size;
+	int name_len;
+	if (nvl =3D=3D NULL)
+		return (NULL);
+
+	if (nvpair =3D=3D NULL) {
+		/* skip over header, nvl_version and nvl_nvflag */
+		nvpair =3D nvl + 4 * 3;
+	} else {
+		/* skip to the next nvpair */
+		encode_size =3D grub_be_to_cpu32 (grub_get_unaligned32(nvpair));
+		nvpair +=3D encode_size;
+	}
+	/* 8 bytes of 0 marks the end of the list */
+	if (*(grub_uint64_t*)nvpair =3D=3D 0)
+		return (NULL);
+	/*consistency checks*/
+	if (nvpair + 4 * 3 >=3D nvl + VDEV_PHYS_SIZE)
+	{
+	  grub_dprintf ("zfs", "nvlist overflow\n");
+	  grub_error (GRUB_ERR_BAD_FS, "incorrect nvlist");
+	  return (NULL);
+	}
+	encode_size =3D grub_be_to_cpu32 (grub_get_unaligned32(nvpair));
+
+	nvp =3D nvpair + 4*2;
+	name_len =3D grub_be_to_cpu32 (grub_get_unaligned32 (nvp));
+	nvp +=3D 4;
+
+	nvp =3D nvp + ((name_len + 3) & ~3); // align=20
+	if (nvp + 4 >=3D nvl + VDEV_PHYS_SIZE                       =20
+	    || encode_size < 0
+	    || nvp + 4 + encode_size > nvl + VDEV_PHYS_SIZE)      =20
+	{
+	  grub_dprintf ("zfs", "nvlist overflow\n");
+	  grub_error (GRUB_ERR_BAD_FS, "incorrect nvlist");
+	  return (NULL);
+	}
+	 /* end consistency checks */
+
+	return (nvpair);
+}
+/*
+ * This function returns 0 on success and 1 on failure. On success, a st=
ring
+ * containing the name of nvpair is saved in buf.
+ */
+static int
+nvpair_name(const char *nvp, char **buf, int* buflen)
+{
+	int len;
+
+	/* skip over encode/decode size */
+	nvp +=3D 4 * 2;
+
+	len =3D grub_be_to_cpu32 (grub_get_unaligned32 (nvp));
+	nvp=3Dnvp+4;
+=09
+	*buf=3D(char*)nvp;
+	*buflen=3Dlen;
+
+	return (0);
+}
+/*
+ * This function retrieves the value of the nvpair in the form of enumer=
ated
+ * type data_type_t.
+ */
+static int
+nvpair_type(const char *nvp)
+{
+	int name_len, type;
+
+	/* skip over encode/decode size */
+	nvp +=3D 4 * 2;
+
+	/* skip over name_len */
+	name_len =3D grub_be_to_cpu32 (grub_get_unaligned32 (nvp));
+	nvp +=3D 4;
+
+	/* skip over name */
+	nvp =3D nvp + ((name_len + 3) & ~3); /* align */
+
+	type =3D grub_be_to_cpu32 (grub_get_unaligned32 (nvp));
+
+	return (type);
+}
+static int
+nvpair_value(const char *nvp,char **val,
+		   grub_size_t *size_out, grub_size_t *nelm_out)
+{
+	int name_len,nelm,encode_size;
+
+	/* skip over encode/decode size */
+	encode_size =3D grub_be_to_cpu32 (grub_get_unaligned32(nvp));
+	nvp +=3D 8;
+
+	/* skip over name_len */
+	name_len =3D grub_be_to_cpu32 (grub_get_unaligned32 (nvp));
+	nvp +=3D 4;
+
+	/* skip over name */
+	nvp =3D nvp + ((name_len + 3) & ~3); /* align */
+=09
+	/* skip over type */
+	nvp +=3D 4;
+	nelm =3D grub_be_to_cpu32 (grub_get_unaligned32 (nvp));
+	nvp +=3D4;
+	if (nelm < 1)
+	{
+	  grub_error (GRUB_ERR_BAD_FS, "empty nvpair");
+	  return 0;
+	}
+	  *val =3D (char *) nvp;
+	  *size_out =3D encode_size;
+	  if (nelm_out)
+	    *nelm_out =3D nelm;
+	   =20
+	return 1;
+}
+
+/*
  * Check the disk label information and retrieve needed vdev name-value =
pairs.
  *
  */
@@ -3064,34 +3214,14 @@ dnode_get_fullpath (const char *fullpath, struct =
subvolume *subvol,
   return err;
 }
=20
-/*
- * For a given XDR packed nvlist, verify the first 4 bytes and move on.
- *
- * An XDR packed nvlist is encoded as (comments from nvs_xdr_create) :
- *
- *      encoding method/host endian     (4 bytes)
- *      nvl_version                     (4 bytes)
- *      nvl_nvflag                      (4 bytes)
- *	encoded nvpairs:
- *		encoded size of the nvpair      (4 bytes)
- *		decoded size of the nvpair      (4 bytes)
- *		name string size                (4 bytes)
- *		name string data                (sizeof(NV_ALIGN4(string))
- *		data type                       (4 bytes)
- *		# of elements in the nvpair     (4 bytes)
- *		data
- *      2 zero's for the last nvpair
- *		(end of the entire list)	(8 bytes)
- *
- */
-
 static int
 nvlist_find_value (const char *nvlist_in, const char *name,
 		   int valtype, char **val,
 		   grub_size_t *size_out, grub_size_t *nelm_out)
 {
-  int name_len, type, encode_size;
-  const char *nvpair, *nvp_name, *nvlist =3D nvlist_in;
+  int name_len, type ;
+  const char *nvpair=3DNULL,*nvlist=3Dnvlist_in;
+  char *nvp_name;
=20
   /* Verify if the 1st and 2nd byte in the nvlist are valid. */
   /* NOTE: independently of what endianness header announces all=20
@@ -3104,62 +3234,18 @@ nvlist_find_value (const char *nvlist_in, const c=
har *name,
       return 0;
     }
=20
-  /* skip the header, nvl_version, and nvl_nvflag */
-  nvlist =3D nvlist + 4 * 3;
   /*
    * Loop thru the nvpair list
    * The XDR representation of an integer is in big-endian byte order.
    */
-  while ((encode_size =3D grub_be_to_cpu32 (grub_get_unaligned32 (nvlist=
))))
+  while ((nvpair=3Dnvlist_next_nvpair(nvlist,nvpair)))
     {
-      int nelm;
-
-      if (nvlist + 4 * 4 >=3D nvlist_in + VDEV_PHYS_SIZE)
+      nvpair_name(nvpair,&nvp_name,&name_len);
+      type =3D nvpair_type(nvpair);
+      if ((grub_strncmp (nvp_name, name, grub_strlen(name)) =3D=3D 0) &&=
 type =3D=3D valtype)
 	{
-	  grub_dprintf ("zfs", "nvlist overflow\n");
-	  grub_error (GRUB_ERR_BAD_FS, "incorrect nvlist");
-	  return 0;
-	}
-
-      nvpair =3D nvlist + 4 * 2;	/* skip the encode/decode size */
-
-      name_len =3D grub_be_to_cpu32 (grub_get_unaligned32 (nvpair));
-      nvpair +=3D 4;
-
-      nvp_name =3D nvpair;
-      nvpair =3D nvpair + ((name_len + 3) & ~3);	/* align */
-
-      if (nvpair + 8 >=3D nvlist_in + VDEV_PHYS_SIZE
-	  || encode_size < 0
-	  || nvpair + 8 + encode_size > nvlist_in + VDEV_PHYS_SIZE)
-	{
-	  grub_dprintf ("zfs", "nvlist overflow\n");
-	  grub_error (GRUB_ERR_BAD_FS, "incorrect nvlist");
-	  return 0;
+	  return nvpair_value(nvpair,val,size_out,nelm_out);
 	}
-
-      type =3D grub_be_to_cpu32 (grub_get_unaligned32 (nvpair));
-      nvpair +=3D 4;
-
-      nelm =3D grub_be_to_cpu32 (grub_get_unaligned32 (nvpair));
-      if (nelm < 1)
-	{
-	  grub_error (GRUB_ERR_BAD_FS, "empty nvpair");
-	  return 0;
-	}
-
-      nvpair +=3D 4;
-
-      if ((grub_strncmp (nvp_name, name, name_len) =3D=3D 0) && type =3D=
=3D valtype)
-	{
-	  *val =3D (char *) nvpair;
-	  *size_out =3D encode_size;
-	  if (nelm_out)
-	    *nelm_out =3D nelm;
-	  return 1;
-	}
-
-      nvlist +=3D encode_size;	/* goto the next nvpair */
     }
   return 0;
 }


--------------070505050202050804020407
Content-Type: text/x-patch;
 name="0004-Check-for-feature-flags-needed-to-read-from-the-pool.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename*0="0004-Check-for-feature-flags-needed-to-read-from-the-pool.pa";
 filename*1="tch"

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index 7f76445..cf10534 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -272,6 +272,19 @@ grub_crypto_cipher_handle_t (*grub_zfs_load_key) (co=
nst struct grub_zfs_key *key
 						  grub_size_t keysize,
 						  grub_uint64_t salt,
 						  grub_uint64_t algo) =3D NULL;
+/*
+ * List of pool features that the grub implementation of ZFS supports fo=
r
+ * read. Note that features that are only required for write do not need=

+ * to be listed here since grub opens pools in read-only mode.
+ */
+static const char *spa_feature_names[] =3D {
+	"max.test:feat1",NULL
+};
+
+static int
+check_feature(const char *name, grub_uint64_t val, struct grub_zfs_dir_c=
tx *ctx);
+static int
+check_mos_features(dnode_phys_t *mosmdn_phys,grub_zfs_endian_t endian,st=
ruct grub_zfs_data* data );
=20
 static grub_err_t=20
 zlib_decompress (void *s, void *d,
@@ -927,7 +940,7 @@ check_pool_label (struct grub_zfs_data *data,
 		  int *inserted)
 {
   grub_uint64_t pool_state, txg =3D 0;
-  char *nvlist;
+  char *nvlist,*features;
 #if 0
   char *nv;
 #endif
@@ -1047,7 +1060,30 @@ check_pool_label (struct grub_zfs_data *data,
     grub_free (nv);
   }
   grub_dprintf ("zfs", "check 10 passed\n");
-
+  if ((features=3Dgrub_zfs_nvlist_lookup_nvlist(nvlist, ZPOOL_CONFIG_FEA=
TURES_FOR_READ)))
+  {
+    const char *nvp=3DNULL;
+    char *name =3D grub_zalloc(51);
+    char *nameptr;
+    int namelen;
+    while ((nvp =3D nvlist_next_nvpair(features, nvp)) !=3D NULL)
+    {
+      nvpair_name(nvp, &nameptr,&namelen);
+      if(namelen > 50){namelen=3D50;}
+      grub_strncpy(name,nameptr,namelen);
+      name[namelen]=3D0;
+      grub_dprintf("zfs","namelen=3D%u str=3D%s\n",namelen,name);
+      if (check_feature(name,1, NULL) !=3D 0)
+      {
+	grub_dprintf("zfs","feature missing in check_pool_label:%s\n",name);
+	err=3D grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET," check_pool_label miss=
ing feature '%s' for read",name);
+	grub_free(name);
+	return err;
+      }
+    }
+    grub_free(name);
+  }
+  grub_dprintf ("zfs", "check 12 passed (feature flags)\n");
   grub_free (nvlist);
=20
   return GRUB_ERR_NONE;
@@ -3502,6 +3538,10 @@ zfs_mount (grub_device_t dev)
       return NULL;
     }
=20
+    if (ub->ub_version >=3D SPA_VERSION_FEATURES &&
+	check_mos_features(&((objset_phys_t *) osp)->os_meta_dnode,ub_endian, d=
ata) !=3D 0)
+	  return NULL;
+=09
   /* Got the MOS. Save it at the memory addr MOS. */
   grub_memmove (&(data->mos.dn), &((objset_phys_t *) osp)->os_meta_dnode=
,
 		DNODE_SIZE);
@@ -4042,6 +4082,64 @@ grub_zfs_dir (grub_device_t device, const char *pa=
th,
   return grub_errno;
 }
=20
+static int
+check_feature(const char *name, grub_uint64_t val,__attribute__((unused)=
) struct grub_zfs_dir_ctx *ctx)
+{
+  int i;
+  if(val =3D=3D0) return 0;
+  if(*name=3D=3D0) return 0;
+  for (i =3D 0; spa_feature_names[i] !=3D NULL; i++)=20
+  {
+    if (grub_strcmp(name, spa_feature_names[i]) =3D=3D 0)=20
+        return 0;
+  }
+  grub_printf("missing feature for read '%s'\n",name);
+  return 1;
+}
+
+/*
+ * Checks whether the MOS features that are active are supported by this=

+ * (GRUB's) implementation of ZFS.
+ *
+ * Return:
+ *	0: Success.
+ *	errnum: Failure.
+ */
+	    	  =20
+static int
+check_mos_features(dnode_phys_t *mosmdn_phys,grub_zfs_endian_t endian,st=
ruct grub_zfs_data* data )
+{
+  grub_uint64_t objnum;
+  grub_uint8_t errnum =3D 0;
+  dnode_end_t dn,mosmdn;
+  mzap_phys_t* mzp;
+  grub_zfs_endian_t endianzap;
+  int size;
+  grub_memmove(&(mosmdn.dn),mosmdn_phys,sizeof(dnode_phys_t));
+  mosmdn.endian=3Dendian;
+  if ((errnum =3D dnode_get(&mosmdn, DMU_POOL_DIRECTORY_OBJECT,
+	  DMU_OT_OBJECT_DIRECTORY, &dn,data)) !=3D 0)
+      return (errnum);
+
+  /*
+   * Find the object number for 'features_for_read' and retrieve its
+   * corresponding dnode. Note that we don't check features_for_write
+   * because GRUB is not opening the pool for write.
+   */
+  if ((errnum =3D zap_lookup(&dn, DMU_POOL_FEATURES_FOR_READ, &objnum, d=
ata,0)) !=3D 0)
+      return (errnum);
+ =20
+  if ((errnum =3D dnode_get(&mosmdn, objnum, DMU_OTN_ZAP_METADATA, &dn, =
data)) !=3D 0)
+      return (errnum);
+
+  if ((errnum =3D dmu_read(&dn, 0, (void**)&mzp, &endianzap,data)) !=3D =
0)
+      return (errnum);
+
+  size =3D grub_zfs_to_cpu16 (dn.dn.dn_datablkszsec, dn.endian) << SPA_M=
INBLOCKSHIFT;
+  return (mzap_iterate(mzp,endianzap, size, check_feature,NULL));
+}
+
+
 #ifdef GRUB_UTIL
 static grub_err_t
 grub_zfs_embed (grub_device_t device __attribute__ ((unused)),
diff --git a/include/grub/zfs/dmu.h b/include/grub/zfs/dmu.h
index 8fc6dc5..4ad616c 100644
--- a/include/grub/zfs/dmu.h
+++ b/include/grub/zfs/dmu.h
@@ -22,6 +22,39 @@
=20
 #ifndef	_SYS_DMU_H
 #define	_SYS_DMU_H
+#define	B_FALSE	0
+#define	B_TRUE	1
+
+#define	DMU_OT_NEWTYPE 0x80
+#define	DMU_OT_METADATA 0x40
+#define	DMU_OT_BYTESWAP_MASK 0x3f
+
+#define	DMU_OT(byteswap, metadata) \
+	(DMU_OT_NEWTYPE | \
+	((metadata) ? DMU_OT_METADATA : 0) | \
+	((byteswap) & DMU_OT_BYTESWAP_MASK))
+
+#define	DMU_OT_IS_VALID(ot) (((ot) & DMU_OT_NEWTYPE) ? \
+	((ot) & DMU_OT_BYTESWAP_MASK) < DMU_BSWAP_NUMFUNCS : \
+	(ot) < DMU_OT_NUMTYPES)
+
+#define	DMU_OT_IS_METADATA(ot) (((ot) & DMU_OT_NEWTYPE) ? \
+	((ot) & DMU_OT_METADATA) : \
+	dmu_ot[(ot)].ot_metadata)
+
+typedef enum dmu_object_byteswap {
+	DMU_BSWAP_UINT8,
+	DMU_BSWAP_UINT16,
+	DMU_BSWAP_UINT32,
+	DMU_BSWAP_UINT64,
+	DMU_BSWAP_ZAP,
+	DMU_BSWAP_DNODE,
+	DMU_BSWAP_OBJSET,
+	DMU_BSWAP_ZNODE,
+	DMU_BSWAP_OLDACL,
+	DMU_BSWAP_ACL,
+	DMU_BSWAP_NUMFUNCS
+} dmu_object_byteswap_t;
=20
 /*
  * This file describes the interface that the DMU provides for its
@@ -89,7 +122,17 @@ typedef enum dmu_object_type {
 	DMU_OT_SA_ATTR_REGISTRATION,	/* ZAP */
 	DMU_OT_SA_ATTR_LAYOUTS,		/* ZAP */
 	DMU_OT_DSL_KEYCHAIN =3D 54,
-	DMU_OT_NUMTYPES
+	DMU_OT_NUMTYPES,
+	DMU_OTN_UINT8_DATA =3D DMU_OT(DMU_BSWAP_UINT8, B_FALSE),
+	DMU_OTN_UINT8_METADATA =3D DMU_OT(DMU_BSWAP_UINT8, B_TRUE),
+	DMU_OTN_UINT16_DATA =3D DMU_OT(DMU_BSWAP_UINT16, B_FALSE),
+	DMU_OTN_UINT16_METADATA =3D DMU_OT(DMU_BSWAP_UINT16, B_TRUE),
+	DMU_OTN_UINT32_DATA =3D DMU_OT(DMU_BSWAP_UINT32, B_FALSE),
+	DMU_OTN_UINT32_METADATA =3D DMU_OT(DMU_BSWAP_UINT32, B_TRUE),
+	DMU_OTN_UINT64_DATA =3D DMU_OT(DMU_BSWAP_UINT64, B_FALSE),
+	DMU_OTN_UINT64_METADATA =3D DMU_OT(DMU_BSWAP_UINT64, B_TRUE),
+	DMU_OTN_ZAP_DATA =3D DMU_OT(DMU_BSWAP_ZAP, B_FALSE),
+	DMU_OTN_ZAP_METADATA =3D DMU_OT(DMU_BSWAP_ZAP, B_TRUE),
 } dmu_object_type_t;
=20
 typedef enum dmu_objset_type {
@@ -116,5 +159,6 @@ typedef enum dmu_objset_type {
 #define	DMU_POOL_HISTORY		"history"
 #define	DMU_POOL_PROPS			"pool_props"
 #define	DMU_POOL_L2CACHE		"l2cache"
+#define	DMU_POOL_FEATURES_FOR_READ	"features_for_read"
=20
 #endif	/* _SYS_DMU_H */
diff --git a/include/grub/zfs/zfs.h b/include/grub/zfs/zfs.h
index 20b23b7..761ade7 100644
--- a/include/grub/zfs/zfs.h
+++ b/include/grub/zfs/zfs.h
@@ -81,6 +81,7 @@ typedef enum grub_zfs_endian
 #define	ZPOOL_CONFIG_DDT_HISTOGRAM	"ddt_histogram"
 #define	ZPOOL_CONFIG_DDT_OBJ_STATS	"ddt_object_stats"
 #define	ZPOOL_CONFIG_DDT_STATS		"ddt_stats"
+#define	ZPOOL_CONFIG_FEATURES_FOR_READ	"features_for_read"
 /*
  * The persistent vdev state is stored as separate values rather than a =
single
  * 'vdev_state' entry.  This is because a device can be in multiple stat=
es, such


--------------070505050202050804020407
Content-Type: text/x-patch;
 name="0005-LZ4-compression-in-ZFS.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="0005-LZ4-compression-in-ZFS.patch"

diff --git a/Makefile.util.def b/Makefile.util.def
index 3ee5e4e..3ab043a 100644
--- a/Makefile.util.def
+++ b/Makefile.util.def
@@ -96,6 +96,7 @@ library =3D {
   common =3D grub-core/fs/zfs/zfs.c;
   common =3D grub-core/fs/zfs/zfsinfo.c;
   common =3D grub-core/fs/zfs/zfs_lzjb.c;
+  common =3D grub-core/fs/zfs/zfs_lz4.c;
   common =3D grub-core/fs/zfs/zfs_sha256.c;
   common =3D grub-core/fs/zfs/zfs_fletcher.c;
   common =3D grub-core/lib/envblk.c;
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 4609a4b..94dc6c9 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1224,6 +1224,7 @@ module =3D {
   name =3D zfs;
   common =3D fs/zfs/zfs.c;
   common =3D fs/zfs/zfs_lzjb.c;
+  common =3D fs/zfs/zfs_lz4.c;
   common =3D fs/zfs/zfs_sha256.c;
   common =3D fs/zfs/zfs_fletcher.c;
 };
diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index cf10534..aaf1af4 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -154,11 +154,13 @@ ZAP_LEAF_ENTRY(zap_leaf_phys_t *l, int bs, int idx)=

=20
=20
 /*
- * Decompression Entry - lzjb
+ * Decompression Entry - lzjb & lz4
  */
=20
 extern grub_err_t lzjb_decompress (void *, void *, grub_size_t, grub_siz=
e_t);
=20
+extern grub_err_t lz4_decompress (void *, void *, grub_size_t, grub_size=
_t);
+
 typedef grub_err_t zfs_decomp_func_t (void *s_start, void *d_start,
 				      grub_size_t s_len, grub_size_t d_len);
 typedef struct decomp_entry
@@ -278,7 +280,7 @@ grub_crypto_cipher_handle_t (*grub_zfs_load_key) (con=
st struct grub_zfs_key *key
  * to be listed here since grub opens pools in read-only mode.
  */
 static const char *spa_feature_names[] =3D {
-	"max.test:feat1",NULL
+	"org.illumos:lz4_compress",NULL
 };
=20
 static int
@@ -344,6 +346,7 @@ static decomp_entry_t decomp_table[ZIO_COMPRESS_FUNCT=
IONS] =3D {
   {"gzip-8", zlib_decompress},  /* ZIO_COMPRESS_GZIP8 */
   {"gzip-9", zlib_decompress},  /* ZIO_COMPRESS_GZIP9 */
   {"zle", zle_decompress},      /* ZIO_COMPRESS_ZLE   */
+  {"lz4", lz4_decompress},      /* ZIO_COMPRESS_LZ4   */
 };
=20
 static grub_err_t zio_read_data (blkptr_t * bp, grub_zfs_endian_t endian=
,
diff --git a/grub-core/fs/zfs/zfs_lz4.c b/grub-core/fs/zfs/zfs_lz4.c
new file mode 100644
index 0000000..f199434
--- /dev/null
+++ b/grub-core/fs/zfs/zfs_lz4.c
@@ -0,0 +1,321 @@
+/*
+ * LZ4 - Fast LZ compression algorithm
+ * Header File
+ * Copyright (C) 2011-2013, Yann Collet.
+ * BSD 2-Clause License (http://www.opensource.org/licenses/bsd-license.=
php)
+ *
+ * Redistribution and use in source and binary forms, with or without
+ * modification, are permitted provided that the following conditions ar=
e
+ * met:
+ *
+ *     * Redistributions of source code must retain the above copyright
+ * notice, this list of conditions and the following disclaimer.
+ *     * Redistributions in binary form must reproduce the above
+ * copyright notice, this list of conditions and the following disclaime=
r
+ * in the documentation and/or other materials provided with the
+ * distribution.
+ *
+ * THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
+ * "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
+ * LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR=

+ * A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT
+ * OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL,=

+ * SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT
+ * LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,=

+ * DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY=

+ * THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE=

+ * OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
+ *
+ * You can contact the author at :
+ * - LZ4 homepage : http://fastcompression.blogspot.com/p/lz4.html
+ * - LZ4 source repository : http://code.google.com/p/lz4/
+ */
+
+#include <grub/err.h>
+#include <grub/mm.h>
+#include <grub/misc.h>
+#include <grub/types.h>
+
+static int LZ4_uncompress_unknownOutputSize(const char *source, char *de=
st,
+					    int isize, int maxOutputSize);
+
+/*
+ * CPU Feature Detection
+ */
+
+/* 32 or 64 bits ? */
+#if (defined(__x86_64__) || defined(__x86_64) || defined(__amd64__) || \=

+	defined(__amd64) || defined(__ppc64__) || defined(_WIN64) || \
+	defined(__LP64__) || defined(_LP64))
+#define	LZ4_ARCH64	1
+#else
+#define	LZ4_ARCH64	0
+#endif
+
+/*
+ * Little Endian or Big Endian?
+ * Note: overwrite the below #define if you know your architecture endia=
ness.
+ */
+#if (defined(__BIG_ENDIAN__) || defined(__BIG_ENDIAN) || \
+	defined(_BIG_ENDIAN) || defined(_ARCH_PPC) || defined(__PPC__) || \
+	defined(__PPC) || defined(PPC) || defined(__powerpc__) || \
+	defined(__powerpc) || defined(powerpc) || \
+	((defined(__BYTE_ORDER__)&&(__BYTE_ORDER__ =3D=3D __ORDER_BIG_ENDIAN__)=
)))
+#define	LZ4_BIG_ENDIAN	1
+#else
+	/*
+	 * Little Endian assumed. PDP Endian and other very rare endian format
+	 * are unsupported.
+	 */
+#endif
+
+/*
+ * Compiler Options
+ */
+
+#if __STDC_VERSION__ >=3D 199901L	/* C99 */
+/* "restrict" is a known keyword */
+#else
+/* Disable restrict */
+#ifndef restrict
+#define	restrict /* Only if somebody already didn't take care of that.*/=

+#endif
+#endif
+
+#define	GCC_VERSION (__GNUC__ * 100 + __GNUC_MINOR__)
+
+#define	lz4_bswap16(x) ((unsigned short int) ((((x) >> 8) & 0xffu) \
+	| (((x) & 0xffu) << 8)))
+
+#if (GCC_VERSION >=3D 302) || (__INTEL_COMPILER >=3D 800) || defined(__c=
lang__)
+#define	expect(expr, value)    (__builtin_expect((expr), (value)))
+#else
+#define	expect(expr, value)    (expr)
+#endif
+
+#define	likely(expr)	expect((expr) !=3D 0, 1)
+#define	unlikely(expr)	expect((expr) !=3D 0, 0)
+
+/* Basic types */
+#define	BYTE	grub_uint8_t
+#define	U16	grub_uint16_t
+#define	U32	grub_uint32_t
+#define	S32	grub_int32_t
+#define	U64	grub_uint64_t
+typedef grub_size_t size_t;
+
+typedef struct _U16_S {
+	U16 v;
+} U16_S;
+typedef struct _U32_S {
+	U32 v;
+} U32_S;
+typedef struct _U64_S {
+	U64 v;
+} U64_S;
+
+#define	A64(x)	(((U64_S *)(x))->v)
+#define	A32(x)	(((U32_S *)(x))->v)
+#define	A16(x)	(((U16_S *)(x))->v)
+
+/*
+ * Constants
+ */
+#define	MINMATCH 4
+
+#define	COPYLENGTH 8
+#define	LASTLITERALS 5
+
+#define	ML_BITS 4
+#define	ML_MASK ((1U<<ML_BITS)-1)
+#define	RUN_BITS (8-ML_BITS)
+#define	RUN_MASK ((1U<<RUN_BITS)-1)
+
+/*
+ * Architecture-specific macros
+ */
+#if LZ4_ARCH64
+#define	STEPSIZE 8
+#define	UARCH U64
+#define	AARCH A64
+#define	LZ4_COPYSTEP(s, d)	A64(d) =3D A64(s); d +=3D 8; s +=3D 8;
+#define	LZ4_COPYPACKET(s, d)	LZ4_COPYSTEP(s, d)
+#define	LZ4_SECURECOPY(s, d, e)	if (d < e) LZ4_WILDCOPY(s, d, e)
+#define	HTYPE U32
+#define	INITBASE(base)		const BYTE* const base =3D ip
+#else
+#define	STEPSIZE 4
+#define	UARCH U32
+#define	AARCH A32
+#define	LZ4_COPYSTEP(s, d)	A32(d) =3D A32(s); d +=3D 4; s +=3D 4;
+#define	LZ4_COPYPACKET(s, d)	LZ4_COPYSTEP(s, d); LZ4_COPYSTEP(s, d);
+#define	LZ4_SECURECOPY		LZ4_WILDCOPY
+#define	HTYPE const BYTE*
+#define	INITBASE(base)		const int base =3D 0
+#endif
+
+#if (defined(LZ4_BIG_ENDIAN) && !defined(BIG_ENDIAN_NATIVE_BUT_INCOMPATI=
BLE))
+#define	LZ4_READ_LITTLEENDIAN_16(d, s, p) \
+	{ U16 v =3D A16(p); v =3D lz4_bswap16(v); d =3D (s) - v; }
+#define	LZ4_WRITE_LITTLEENDIAN_16(p, i) \
+	{ U16 v =3D (U16)(i); v =3D lz4_bswap16(v); A16(p) =3D v; p +=3D 2; }
+#else
+#define	LZ4_READ_LITTLEENDIAN_16(d, s, p) { d =3D (s) - A16(p); }
+#define	LZ4_WRITE_LITTLEENDIAN_16(p, v)  { A16(p) =3D v; p +=3D 2; }
+#endif
+
+/* Macros */
+#define	LZ4_WILDCOPY(s, d, e) do { LZ4_COPYPACKET(s, d) } while (d < e);=

+
+/* Decompression functions */
+grub_err_t
+lz4_decompress(void *s_start, void *d_start, size_t s_len, size_t d_len)=
;
+
+grub_err_t
+lz4_decompress(void *s_start, void *d_start, size_t s_len, size_t d_len)=

+{
+	const BYTE *src =3D s_start;
+	U32 bufsiz =3D (src[0] << 24) | (src[1] << 16) | (src[2] << 8) |
+	    src[3];
+
+	/* invalid compressed buffer size encoded at start */
+	if (bufsiz + 4 > s_len)
+		return grub_error(GRUB_ERR_BAD_FS,"lz4 decompression failed.");
+
+	/*
+	 * Returns 0 on success (decompression function returned non-negative)
+	 * and appropriate error on failure (decompression function returned ne=
gative).
+	 */
+	return (LZ4_uncompress_unknownOutputSize((char*)s_start + 4, d_start, b=
ufsiz,
+	    d_len) < 0)?grub_error(GRUB_ERR_BAD_FS,"lz4 decompression failed.")=
:0;
+}
+
+static int
+LZ4_uncompress_unknownOutputSize(const char *source,
+    char *dest, int isize, int maxOutputSize)
+{
+	/* Local Variables */
+	const BYTE *restrict ip =3D (const BYTE *) source;
+	const BYTE *const iend =3D ip + isize;
+	const BYTE *restrict ref;
+
+	BYTE *restrict op =3D (BYTE *) dest;
+	BYTE *const oend =3D op + maxOutputSize;
+	BYTE *cpy;
+
+	size_t dec[] =3D { 0, 3, 2, 3, 0, 0, 0, 0 };
+
+	/* Main Loop */
+	while (ip < iend) {
+		BYTE token;
+		int length;
+
+		/* get runlength */
+		token =3D *ip++;
+		if ((length =3D (token >> ML_BITS)) =3D=3D RUN_MASK) {
+			int s =3D 255;
+			while ((ip < iend) && (s =3D=3D 255)) {
+				s =3D *ip++;
+				length +=3D s;
+			}
+		}
+		/* copy literals */
+		cpy =3D op + length;
+		if ((cpy > oend - COPYLENGTH) ||
+		    (ip + length > iend - COPYLENGTH)) {
+			if (cpy > oend)
+				/*
+				 * Error: request to write beyond destination
+				 * buffer.
+				 */
+				goto _output_error;
+			if (ip + length > iend)
+				/*
+				 * Error : request to read beyond source
+				 * buffer.
+				 */
+				goto _output_error;
+			grub_memcpy(op, ip, length);
+			op +=3D length;
+			ip +=3D length;
+			if (ip < iend)
+				/* Error : LZ4 format violation */
+				goto _output_error;
+			/* Necessarily EOF, due to parsing restrictions. */
+			break;
+		}
+		LZ4_WILDCOPY(ip, op, cpy);
+		ip -=3D (op - cpy);
+		op =3D cpy;
+
+		/* get offset */
+		LZ4_READ_LITTLEENDIAN_16(ref, cpy, ip);
+		ip +=3D 2;
+		if (ref < (BYTE * const) dest)
+			/*
+			 * Error: offset creates reference outside of
+			 * destination buffer.
+			 */
+			goto _output_error;
+
+		/* get matchlength */
+		if ((length =3D (token & ML_MASK)) =3D=3D ML_MASK) {
+			while (ip < iend) {
+				int s =3D *ip++;
+				length +=3D s;
+				if (s =3D=3D 255)
+					continue;
+				break;
+			}
+		}
+		/* copy repeated sequence */
+		if unlikely(op - ref < STEPSIZE) {
+#if LZ4_ARCH64
+			size_t dec2table[] =3D { 0, 0, 0, -1, 0, 1, 2, 3 };
+			size_t dec2 =3D dec2table[op - ref];
+#else
+			const int dec2 =3D 0;
+#endif
+			*op++ =3D *ref++;
+			*op++ =3D *ref++;
+			*op++ =3D *ref++;
+			*op++ =3D *ref++;
+			ref -=3D dec[op - ref];
+			A32(op) =3D A32(ref);
+			op +=3D STEPSIZE - 4;
+			ref -=3D dec2;
+		} else {
+			LZ4_COPYSTEP(ref, op);
+		}
+		cpy =3D op + length - (STEPSIZE - 4);
+		if (cpy > oend - COPYLENGTH) {
+			if (cpy > oend)
+				/*
+				 * Error: request to write outside of
+				 * destination buffer.
+				 */
+				goto _output_error;
+			LZ4_SECURECOPY(ref, op, (oend - COPYLENGTH));
+			while (op < cpy)
+				*op++ =3D *ref++;
+			op =3D cpy;
+			if (op =3D=3D oend)
+				/*
+				 * Check EOF (should never happen, since last
+				 * 5 bytes are supposed to be literals).
+				 */
+				break;
+			continue;
+		}
+		LZ4_SECURECOPY(ref, op, cpy);
+		op =3D cpy;	/* correction */
+	}
+
+	/* end of decoding */
+	return (int)(((char *)op) - dest);
+
+	/* write overflow error detected */
+	_output_error:
+	return (int)(-(((char *)ip) - source));
+}
diff --git a/include/grub/zfs/zio.h b/include/grub/zfs/zio.h
index b1c46da..8fad2cc 100644
--- a/include/grub/zfs/zio.h
+++ b/include/grub/zfs/zio.h
@@ -88,6 +88,7 @@ enum zio_compress {
 	ZIO_COMPRESS_GZIP8,
 	ZIO_COMPRESS_GZIP9,
 	ZIO_COMPRESS_ZLE,
+	ZIO_COMPRESS_LZ4,
 	ZIO_COMPRESS_FUNCTIONS
 };
=20
diff --git a/po/POTFILES.in b/po/POTFILES.in
index 01cc53c..a0a5d60 100644
--- a/po/POTFILES.in
+++ b/po/POTFILES.in
@@ -174,6 +174,7 @@
 ./grub-core/fs/zfs/zfs_fletcher.c
 ./grub-core/fs/zfs/zfsinfo.c
 ./grub-core/fs/zfs/zfs_lzjb.c
+./grub-core/fs/zfs/zfs_lz4.c
 ./grub-core/fs/zfs/zfs_sha256.c
 ./grub-core/gdb/cstub.c
 ./grub-core/gdb/gdb.c


--------------070505050202050804020407--

------enig2BVVAIGXSPPUHILSIVPNO
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)
Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/

iQEcBAEBAgAGBQJRiBqSAAoJEEO073X3hHDOBNYH/09/NzbIkMcG6+9jKWv0zCLZ
YMkXfA3Q8ptqxVsYnYa3BTvo6bMLKxwRFcKT8IDmL+8Z7CZuSgOiwiJk3l5NMBrH
h1N86FLXDa/WP9NyfgZrf7f+Z0Z0+DjcUWFUiiuqXdIbQMq6R7pSdWBASfVkX/E/
WsNJ9YSkgmQ0Ta8AR9HYGt9a1V3yBnEDug8DFxJMJR8634JdrY7xJygfSxNW40t5
EOvEYvUMtPH6uroNkgDp5hHgadm5hbGpbq1OK7z7PyHtZrV8ibB75+Rr6Y35MhKI
DsTtRHmiKIJn6sDP6DJCShcmrWpqAMW34t26nNfIaOnrqG449xV+f238smB3tMc=
=8lG9
-----END PGP SIGNATURE-----

------enig2BVVAIGXSPPUHILSIVPNO--

