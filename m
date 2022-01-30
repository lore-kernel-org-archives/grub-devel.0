Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nEG5g-00039K-3S
	for mharc-grub-devel@gnu.org; Sun, 30 Jan 2022 14:42:24 -0500
Received: from eggs.gnu.org ([209.51.188.92]:42928)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1nEG5Z-00035x-Kv
 for grub-devel@gnu.org; Sun, 30 Jan 2022 14:42:20 -0500
Received: from mail-4317.proton.ch ([185.70.43.17]:42169)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1nEG5U-0002Os-FI
 for grub-devel@gnu.org; Sun, 30 Jan 2022 14:42:17 -0500
Date: Sun, 30 Jan 2022 19:40:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail2; t=1643571645;
 bh=4VgK5+83+NxO69JjfIwNJKvb28pQBTCNF+jmPpUJ124=;
 h=Date:To:From:Reply-To:Subject:Message-ID:From:To:Cc;
 b=lsyexpA5wpwsmx6pBCtrzCO4VqnHpJoeNV5Iqlt0k5caDyexOtZnBQaMv+n9TjYB7
 Q0yrfdZphsICuFDP9xI3s4dLicheQHPDqM7lN+tcVSNzZKUQMXxhWPrHWShILj+8hz
 U5Bq2kwtFTr5a3WP+7QX7+QjUXPiaT8V3jsiQKmQ+3eM9SfEBHwu3mGbend4cB8mBX
 4pCwddpK148JodA4GJYgA72L5GFbajZDUbSCMueUDZrb3uv8oUEAPYVW+0+m+zoPgC
 VE2bMEdRKFfJ1iXlwhAX/149A5gNGQs9+D36+OuQQMCinpj0mVx46o9uQpj/UBHKxa
 ITXJtw3p76IrQ==
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Reply-To: Maxim Fomin <maxim@fomin.one>
Subject: [PATCH 1/2] plainmount: Support decryption of devices encrypted in
 plain mode.
Message-ID: <HQqG3ipTdbAzwGhGMlJBPk8bhJy2CKxTi6MiFYM4-xS1hePHFTDvgLvXswSRjhLmabVAN5ckbC4QZr4u1WwxsvKFxHJNoj7AnphPNDTztBI=@fomin.one>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.17; envelope-from=maxim@fomin.one;
 helo=mail-4317.proton.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 30 Jan 2022 19:42:21 -0000

This patch introduces support for plain encryption mode (plain dm-crypt) vi=
a
new module and command named 'plainmount'. The command allows to open devic=
es
encrypted in plain mode (without LUKS) with following syntax:

plainmount <SOURCE> -h hash -c cipher -o offset -s size -k key-size
           -z sector-size -d keyfile -O keyfile offset -l keyfile-size

<SOURCE> can be some partition or GPT UUID, keyfile can be <UUID>/some/path=
.

Despite moving plain mode code into separate module, it still depends on
cryptodisk.c because cryptodisk module defines whole grub infrastructure
of encrypted devices.

Principal feature of this patch is supporting GPT partition UUID to point t=
o
specific partition. The patch also includes two other minor features: using
disk block as a key (instead of keyfile) and support for 1024/2048/4096 byt=
e
blocks in plain mode (cryptsetup added large block support in plain mode af=
ter
introducing them in LUKS2 mode - since circa version 2.4).

This is fully reworked version of '0004-Cryptomount-support-plain-dm-crypt'
patch which is member of John Lane crypto enhancement patch series. It also
includes '0007-Add-support-for-using-a-whole-device-as-a-keyfile' patch. Th=
ey
were sent in grub-devel mailing list as:

From a8f9e3dcece89c179e89414abe89985c7ab1e03f Mon Sep 17 00:00:00 2001
From: John Lane <john@lane.uk.net>
Date: Fri, 26 Jun 2015 22:09:52 +0100
Subject: [PATCH 4/7] Cryptomount support plain dm-crypt

From ef720d0d44b8d97a83950ced0df1ce1bcf8cd988 Mon Sep 17 00:00:00 2001
From: Paul Gideon Dann <pdgiddie@gmail.com>
Date: Tue, 19 Jul 2016 12:36:37 +0100
Subject: [PATCH 7/7] Add support for using a whole device as a keyfile
---
 grub-core/Makefile.core.def |   5 +
 grub-core/disk/plainmount.c | 678 ++++++++++++++++++++++++++++++++++++
 2 files changed, 683 insertions(+)
 create mode 100644 grub-core/disk/plainmount.c

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 8022e1c0a..ce8478055 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1184,6 +1184,11 @@ module =3D {
   common =3D disk/luks.c;
 };

+module =3D {
+  name =3D plainmount;
+  common =3D disk/plainmount.c;
+};
+
 module =3D {
   name =3D luks2;
   common =3D disk/luks2.c;
diff --git a/grub-core/disk/plainmount.c b/grub-core/disk/plainmount.c
new file mode 100644
index 000000000..4654cec96
--- /dev/null
+++ b/grub-core/disk/plainmount.c
@@ -0,0 +1,678 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2003,2007,2010,2011,2019  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#include <grub/cryptodisk.h>
+#include <grub/dl.h>
+#include <grub/err.h>
+#include <grub/extcmd.h>
+#include <grub/partition.h>
+#include <grub/file.h>
+#include <grub/gpt_partition.h>
+
+GRUB_MOD_LICENSE ("GPLv3+");
+
+#define GRUB_PLAINMOUNT_UUID        "00000000000000000000000000000000"
+#define GRUB_PLAINMOUNT_CIPHER      "aes-cbc-essiv:sha256"
+#define GRUB_PLAINMOUNT_DIGEST      "ripemd160"
+#define GRUB_PLAINMOUNT_KEY_SIZE    256
+#define GRUB_PLAINMOUNT_SECTOR_SIZE 512
+
+static const struct grub_arg_option options[] =3D
+  {
+    /* TRANSLATORS: It's still restricted to this module only.  */
+    {"hash", 'h', 0, N_("Password hash."), 0, ARG_TYPE_STRING},
+    {"cipher", 'c', 0, N_("Password cipher."), 0, ARG_TYPE_STRING},
+    {"offset", 'o', 0, N_("Device offset (512 bit blocks)."), 0, ARG_TYPE_=
INT},
+    {"size", 'b', 0, N_("Size of device (512 byte blocks)."), 0, ARG_TYPE_=
INT},
+    {"key-size", 's', 0, N_("Key size (in bits)."), 0, ARG_TYPE_INT},
+    {"sector-size", 'z', 0, N_("Device sector size."), 0, ARG_TYPE_INT},
+    {"keyfile", 'd', 0, N_("Keyfile/disk path."), 0, ARG_TYPE_STRING},
+    {"keyfile-offset", 'O', 0, N_("Keyfile offset (512 bit blocks)."), 0, =
ARG_TYPE_INT},
+    {"keyfile-size", 'l', 0, N_("Keyfile data size (in bits)."), 0, ARG_TY=
PE_INT},
+    {0, 0, 0, 0, 0, 0}
+  };
+
+struct grub_plainmount_args
+{
+  char *key_data, *cipher, *mode, *hash, *keyfile;
+  grub_size_t offset, size, key_size, sector_size, keyfile_offset, keyfile=
_size;
+  grub_disk_t disk;
+};
+typedef struct grub_plainmount_args *grub_plainmount_args_t;
+
+struct grub_plainmount_iterate_args
+{
+  char *uuid, *diskname;
+};
+
+
+/* Disk iterate callback */
+static int grub_plainmount_scan_real (const char *name, void *data)
+{
+  int ret =3D 0;
+  struct grub_plainmount_iterate_args *args =3D data;
+  grub_disk_t source =3D NULL, disk =3D NULL;
+  struct grub_partition *partition;
+  struct grub_gpt_partentry entry;
+  grub_gpt_part_guid_t *guid;
+  /* UUID format: AAAABBBB-CCCC-DDDD-EEEE-FFFFFFFFFFFF + '\0' */
+  char uuid[37] =3D "";
+
+  source =3D grub_disk_open (name);
+  if (!source)
+      goto exit;
+  if (!source->partition)
+      goto exit;
+  partition =3D source->partition;
+  if (grub_strcmp (partition->partmap->name, "gpt") !=3D 0)
+      goto exit;
+  disk =3D grub_disk_open (source->name);
+  if (!disk)
+      goto exit;
+  if (grub_disk_read (disk, partition->offset, partition->index,
+                      sizeof(entry), &entry) !=3D GRUB_ERR_NONE)
+      goto exit;
+  guid =3D &entry.guid;
+  grub_snprintf (uuid, sizeof(uuid),
+                 "%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
+                 grub_le_to_cpu32 (guid->data1),
+                 grub_le_to_cpu16 (guid->data2),
+                 grub_le_to_cpu16 (guid->data3),
+                 guid->data4[0], guid->data4[1], guid->data4[2],
+                 guid->data4[3], guid->data4[4], guid->data4[5],
+                 guid->data4[6], guid->data4[7]);
+  if (grub_strcasecmp (args->uuid, uuid) =3D=3D 0)
+    {
+       args->diskname =3D grub_strdup (name);
+       ret =3D 1;
+    }
+
+exit:
+  if (source)
+    grub_disk_close (source);
+  if (disk)
+    grub_disk_close (disk);
+  return ret;
+}
+
+
+/* Get partition name from UUID */
+static char* plainmount_get_diskname_from_uuid (char *uuid)
+{
+  struct grub_plainmount_iterate_args args =3D {uuid, NULL};
+  if (grub_device_iterate (&grub_plainmount_scan_real, &args) =3D=3D 1
+      && args.diskname)
+    return args.diskname;
+  else
+    return NULL;
+}
+
+
+/* Support use case: -d <UUID>/dir/keyfile */
+static char*
+plainmount_uuid_path_to_disk_path (char *uuid_path)
+{
+  char *slash =3D grub_strchr (uuid_path, '/');
+  if (slash)
+    {
+      *slash =3D '\0';
+      char *diskname =3D plainmount_get_diskname_from_uuid (uuid_path);
+      if (!diskname)
+      {
+        *slash =3D '/';
+        return NULL;
+      }
+
+      /* "(" + diskname + ")/" + path_after_first_slash + '\0' */
+      int str_size =3D grub_strlen ("(")      +
+                     grub_strlen (diskname) +
+                     grub_strlen (")/")     +
+                     grub_strlen (slash+1)  + 1; /* "some/path" */
+      char *new_diskname =3D grub_zalloc (str_size);
+      if (!new_diskname)
+      {
+        grub_free (diskname);
+        *slash =3D '/';
+        return NULL;
+      }
+      grub_snprintf (new_diskname, str_size, "(%s)/%s", diskname, slash+1)=
;
+      *slash =3D '/';
+      return new_diskname;
+    }
+  else
+      return plainmount_get_diskname_from_uuid (uuid_path);
+}
+
+
+/* Configure cryptodevice sector size (-z option), default - 512 byte */
+static grub_err_t
+plainmount_configure_sectors (grub_cryptodisk_t dev, grub_plainmount_args_=
t cargs)
+{
+  grub_disk_addr_t total_sectors;
+
+  /* Check whether disk can be accessed */
+  if (!cargs->size &&
+        grub_disk_native_sectors (cargs->disk) =3D=3D GRUB_DISK_SIZE_UNKNO=
WN)
+      return grub_error (GRUB_ERR_BAD_DEVICE,
+                         N_("cannot determine disk %s size"),
+                         cargs->disk->name);
+
+  /* cryptsetup allows only 512/1024/2048/4096 byte sectors */
+  switch (cargs->sector_size)
+    {
+      case 512:
+        dev->log_sector_size =3D 9;
+        break;
+      case 1024:
+        dev->log_sector_size =3D 10;
+        break;
+      case 2048:
+        dev->log_sector_size =3D 11;
+        break;
+      case 4096:
+        dev->log_sector_size =3D 12;
+        break;
+      default:
+        grub_error (GRUB_ERR_BAD_ARGUMENT,
+                    N_("invalid sector size -z %"PRIuGRUB_SIZE
+                       ", only 512/1024/2048/4096 are allowed"),
+                    cargs->sector_size);
+        grub_print_error ();
+        return GRUB_ERR_BAD_ARGUMENT;
+    }
+
+  /* Offset is always given in terms of number of 512 byte sectors. */
+  dev->offset_sectors =3D grub_divmod64 (cargs->offset*512,
+                                       cargs->sector_size, NULL);
+
+  if (cargs->size)
+    total_sectors =3D cargs->size;
+  else
+    total_sectors =3D grub_disk_native_sectors (cargs->disk);
+
+  /* Calculate disk sectors in terms of log_sector_size */
+  total_sectors =3D grub_convert_sector (total_sectors, GRUB_DISK_SECTOR_B=
ITS,
+                                       dev->log_sector_size);
+  dev->total_sectors =3D total_sectors - dev->offset_sectors;
+  grub_dprintf ("plainmount", "log_sector_size=3D%d, total_sectors=3D%"PRI=
uGRUB_SIZE
+                ", offset_sectors=3D%"PRIuGRUB_SIZE"\n", dev->log_sector_s=
ize,
+                dev->total_sectors, dev->offset_sectors);
+  return GRUB_ERR_NONE;
+}
+
+
+/* Hashes a password into a key and stores it with cipher. */
+static grub_err_t
+plainmount_configure_password (grub_cryptodisk_t dev, grub_plainmount_args=
_t cargs)
+{
+  const gcry_md_spec_t *hash =3D NULL;
+  grub_uint8_t derived_hash[GRUB_CRYPTODISK_MAX_KEYLEN * 2], *dh =3D deriv=
ed_hash;
+  char *p;
+  unsigned int round, i;
+  unsigned int len, size;
+  char *part =3D NULL;
+  gcry_err_code_t code;
+
+  /* Check hash */
+  hash =3D grub_crypto_lookup_md_by_name (cargs->hash);
+  if (!hash)
+    return grub_error (GRUB_ERR_FILE_NOT_FOUND,
+                       N_("couldn't load %s hash (perhaps a typo?)"),
+                       cargs->hash);
+
+  /* Check key size */
+  if (cargs->key_size > GRUB_CRYPTODISK_MAX_KEYLEN ||
+        hash->mdlen > GRUB_CRYPTODISK_MAX_KEYLEN)
+          return grub_error (GRUB_ERR_BAD_ARGUMENT,
+                             N_("invalid key size %"PRIuGRUB_SIZE
+                                " (exceeds maximum %d bits)"),
+                             cargs->key_size, GRUB_CRYPTODISK_MAX_KEYLEN *=
 8);
+  dev->hash =3D hash;
+
+  grub_disk_t source =3D cargs->disk;
+  part =3D grub_partition_get_name (source->partition);
+  grub_printf_ (N_("Enter passphrase for %s%s%s: "), source->name,
+=09=09    source->partition !=3D NULL ? "," : "",
+=09=09    part !=3D NULL ? part : N_("UNKNOWN"));
+  grub_free (part);
+
+  if (!grub_password_get (cargs->key_data, GRUB_CRYPTODISK_MAX_PASSPHRASE)=
)
+      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("password not supplied"));
+
+  /* Hack to support the "none" hash */
+  if (dev->hash)
+    len =3D dev->hash->mdlen;
+  else
+    len =3D cargs->key_size;
+
+  p =3D grub_malloc (cargs->key_size + 2 + cargs->key_size / len);
+  if (!p)
+    return GRUB_ERR_OUT_OF_MEMORY;
+
+  for (round =3D 0, size =3D cargs->key_size; size; round++, dh +=3D len, =
size -=3D len)
+    {
+      for (i =3D 0; i < round; i++)
+=09p[i] =3D 'A';
+
+      grub_strcpy (p + i, cargs->key_data);
+
+      if (len > size)
+=09len =3D size;
+
+      grub_crypto_hash (dev->hash, dh, p, grub_strlen (p));
+    }
+  grub_free (p);
+  code =3D grub_cryptodisk_setkey (dev, derived_hash, cargs->key_size);
+  grub_dprintf ("plainmount", "password crypto status is %d\n", code);
+  if (code !=3D GPG_ERR_NO_ERROR)
+       return grub_error (GRUB_ERR_BAD_ARGUMENT,
+                          N_("cannot set key from password. "
+                             "Check keysize/hash/cipher options."));
+  else
+    return GRUB_ERR_NONE;
+}
+
+
+/* Read keyfile as a file */
+static grub_err_t
+plainmount_configure_keyfile (grub_cryptodisk_t dev, grub_plainmount_args_=
t cargs)
+{
+  grub_file_t keyfile;
+  grub_err_t err;
+  gcry_err_code_t code;
+
+  keyfile =3D grub_file_open (cargs->keyfile, GRUB_FILE_TYPE_NONE);
+  if (!keyfile)
+    {
+      /* Try to parse keyfile path as UUID path */
+      char *real_path =3D plainmount_uuid_path_to_disk_path (cargs->keyfil=
e);
+      if (!real_path)
+        {
+          err =3D grub_error (GRUB_ERR_FILE_NOT_FOUND,
+                            N_("cannot open keyfile %s as UUID or real pat=
h"),
+                            cargs->keyfile);
+          goto error;
+        }
+      grub_dprintf ("plainmount", "UUID %s converted to %s\n",
+                    cargs->keyfile, real_path);
+      keyfile =3D grub_file_open (real_path, GRUB_FILE_TYPE_NONE);
+      if (!keyfile)
+        {
+          err =3D grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("cannot open key=
file %s"),
+                            real_path);
+          goto error;
+        }
+    }
+
+  if (grub_file_seek (keyfile, cargs->keyfile_offset) =3D=3D (grub_off_t)-=
1)
+    {
+      err =3D grub_error (GRUB_ERR_FILE_READ_ERROR,
+                        N_("cannot seek keyfile at offset %"PRIuGRUB_SIZE)=
,
+                        cargs->keyfile_offset);
+      goto error;
+    }
+
+  if (cargs->keyfile_size)
+    {
+      if (cargs->keyfile_size > (keyfile->size - cargs->keyfile_offset))
+        {
+          err =3D grub_error (GRUB_ERR_BAD_ARGUMENT,
+                            N_("Specified key size (%"PRIuGRUB_SIZE") is t=
oo small "
+                               "for keyfile size (%"PRIuGRUB_SIZE") and of=
fset (%"
+                               PRIuGRUB_SIZE")"),
+                            cargs->keyfile_size, keyfile->size,
+                            cargs->keyfile_offset);
+          goto error;
+        }
+
+      cargs->key_size =3D cargs->keyfile_size;
+    }
+  else
+    cargs->key_size =3D keyfile->size - cargs->keyfile_offset;
+
+  if (grub_file_read (keyfile, cargs->key_data, cargs->key_size) !=3D
+       (grub_ssize_t) cargs->key_size)
+     {
+       err =3D grub_error (GRUB_ERR_FILE_READ_ERROR, N_("error reading key=
 file"));
+       goto error;
+     }
+
+  code =3D grub_cryptodisk_setkey (dev, (grub_uint8_t*) cargs->key_data,
+                                 cargs->key_size);
+  grub_dprintf ("plainmount", "keyfile: setkey() status %d\n", code);
+  if (code !=3D GPG_ERR_NO_ERROR)
+    {
+      err =3D grub_error (GRUB_ERR_BAD_ARGUMENT,
+                        N_("cannot set key from keyfile %s. "
+                           "Check keysize/cipher/hash options."),
+                        cargs->keyfile);
+      goto error;
+    }
+  else
+    return GRUB_ERR_NONE;
+
+error:
+  grub_print_error ();
+  return err;
+}
+
+
+/* Read keyfile as a disk segment */
+static grub_err_t
+plainmount_configure_keydisk (grub_cryptodisk_t dev, grub_plainmount_args_=
t cargs)
+{
+  grub_err_t err;
+  grub_disk_t keydisk =3D NULL;
+  char* keydisk_name =3D NULL;
+  gcry_err_code_t code;
+  grub_uint64_t total_sectors;
+
+  keydisk_name =3D grub_file_get_device_name (cargs->keyfile);
+  keydisk =3D keydisk_name ? grub_disk_open (keydisk_name) : NULL;
+  if (!keydisk)
+    {
+      /* Try to parse keyfile path as UUID path */
+      keydisk_name =3D plainmount_uuid_path_to_disk_path (cargs->keyfile);
+      if (!keydisk_name)
+      {
+        err =3D grub_error (GRUB_ERR_BAD_ARGUMENT,
+                          N_("unable to open disk %s as UUID or real path"=
),
+                          cargs->keyfile);
+        goto error;
+      }
+      keydisk =3D grub_disk_open (keydisk_name);
+      if (!keydisk)
+      {
+        err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unable to open disk=
 %s"),
+                         keydisk_name);
+        goto error;
+      }
+    }
+
+  total_sectors =3D grub_disk_native_sectors (keydisk);
+  if (total_sectors =3D=3D GRUB_DISK_SIZE_UNKNOWN)
+    {
+      err =3D grub_error (GRUB_ERR_BAD_DEVICE,
+                        N_("unable to determine size of disk %s"),
+                        keydisk_name);
+      goto error;
+    }
+  total_sectors =3D grub_convert_sector (total_sectors, GRUB_DISK_SECTOR_B=
ITS,
+                                       keydisk->log_sector_size);
+
+  if (GRUB_ERR_NONE !=3D grub_disk_read (keydisk, 0, cargs->keyfile_offset=
,
+                                       cargs->keyfile_size, cargs->key_dat=
a))
+    {
+      err =3D grub_error (GRUB_ERR_READ_ERROR, N_("failed to read from dis=
k %s"),
+                        keydisk_name);
+      goto error;
+    }
+  code =3D grub_cryptodisk_setkey (dev, (grub_uint8_t*) cargs->key_data,
+                                 cargs->key_size);
+  grub_dprintf ("plainmount", "keydisk: setkey() status %d\n", code);
+  if (code !=3D GPG_ERR_NO_ERROR)
+    {
+      grub_error (GRUB_ERR_BAD_ARGUMENT,
+                  N_("cannot set key from keydisk %s. "
+                     "Check keysize/cipher/hash options."),
+                  cargs->keyfile);
+      goto error;
+    }
+  err =3D GRUB_ERR_NONE;
+  goto cleanup;
+
+error:
+  grub_print_error ();
+
+cleanup:
+  grub_free (keydisk_name);
+  if (keydisk)
+    grub_disk_close (keydisk);
+  return err;
+}
+
+
+/* Plainmount command entry point */
+static grub_err_t
+grub_cmd_plainmount (grub_extcmd_context_t ctxt, int argc, char **args)
+{
+  struct grub_arg_list *state =3D ctxt->state;
+  struct grub_plainmount_args cargs =3D {0};
+  grub_cryptodisk_t dev =3D NULL;
+  char *diskname =3D NULL, *disklast =3D NULL;
+  grub_size_t len;
+  grub_err_t err =3D GRUB_ERR_BUG;
+  const char *p =3D NULL;
+
+  if (argc < 1)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("device name required"));
+
+  /* Open SOURCE disk */
+  diskname =3D args[0];
+  len =3D grub_strlen (diskname);
+  if (len && diskname[0] =3D=3D '(' && diskname[len - 1] =3D=3D ')')
+    {
+      disklast =3D &diskname[len - 1];
+      *disklast =3D '\0';
+      diskname++;
+    }
+  cargs.disk =3D grub_disk_open (diskname);
+  if (!cargs.disk)
+    {
+      if (disklast)
+        *disklast =3D ')';
+      char *real_name =3D plainmount_get_diskname_from_uuid (diskname);
+      if (real_name)
+        {
+          /* diskname must point to hdX,gptY, not to UUID */
+          diskname =3D real_name;
+          grub_dprintf ("plainmount", "deduced partition %s from UUID %s\n=
",
+                        real_name, args[0]);
+          cargs.disk =3D grub_disk_open (diskname);
+          if (!cargs.disk)
+            {
+              err =3D grub_error (GRUB_ERR_BAD_ARGUMENT,
+                                N_("cannot open disk %s specified as UUID =
%s"),
+                                diskname, args[0]);
+              goto error;
+            }
+        }
+      else
+        {
+          err =3D grub_error (GRUB_ERR_BAD_ARGUMENT,
+                            N_("cannot open disk %s by name or by UUID"), =
diskname);
+          goto error;
+        }
+    }
+
+  /* Process plainmount command arguments */
+  cargs.hash =3D grub_strdup (state[0].set ? state[0].arg : GRUB_PLAINMOUN=
T_DIGEST);
+  cargs.cipher =3D grub_strdup (state[1].set ? state[1].arg : GRUB_PLAINMO=
UNT_CIPHER);
+  cargs.keyfile =3D state[6].set ? grub_strdup (state[6].arg) : NULL;
+  if (!cargs.hash || !cargs.cipher || (!cargs.keyfile && state[6].set))
+    {
+      err =3D grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
+      goto error;
+    }
+  cargs.offset =3D state[2].set ? grub_strtoul (state[2].arg, &p, 0) : 0;
+  if (state[2].set && (*p !=3D '\0' || grub_errno !=3D GRUB_ERR_NONE))
+   {
+     err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unrecognized disk offs=
et"));
+     goto error;
+   }
+  cargs.size =3D (state[3].set ? grub_strtoul (state[3].arg, &p, 0) : 0) *=
 512;
+  if (state[3].set && (*p !=3D '\0' || grub_errno !=3D GRUB_ERR_NONE))
+   {
+     err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unrecognized disk size=
"));
+     goto error;
+   }
+  cargs.key_size =3D (state[4].set ? grub_strtoul (state[4].arg, &p, 0) :
+                                  GRUB_PLAINMOUNT_KEY_SIZE) / 8;
+  if (state[4].set && (*p !=3D '\0' || grub_errno !=3D GRUB_ERR_NONE))
+   {
+     err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unrecognized key size"=
));
+     goto error;
+   }
+  cargs.sector_size =3D state[5].set ? grub_strtoul (state[5].arg, &p, 0) =
:
+                                     GRUB_PLAINMOUNT_SECTOR_SIZE;
+  if (state[5].set && (*p !=3D '\0' || grub_errno !=3D GRUB_ERR_NONE))
+   {
+     err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unrecognized sector si=
ze"));
+     goto error;
+   }
+  cargs.keyfile_offset =3D (state[7].set ? grub_strtoul (state[7].arg, &p,=
 0) : 0) * 512;
+  if (state[7].set && (*p !=3D '\0' || grub_errno !=3D GRUB_ERR_NONE))
+   {
+     err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unrecognized keyfile o=
ffset"));
+     goto error;
+   }
+  cargs.keyfile_size =3D (state[8].set ? grub_strtoul (state[8].arg, &p, 0=
) : 0) / 8;
+  if (state[8].set && (*p !=3D '\0' || grub_errno !=3D GRUB_ERR_NONE))
+   {
+     err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unrecognized keyfile s=
ize"));
+     goto error;
+   }
+
+  /* Check cipher mode */
+  cargs.mode =3D grub_strchr (cargs.cipher,'-');
+  if (!cargs.mode)
+    {
+      err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid cipher mode")=
);
+      goto error;
+    }
+  else
+    *cargs.mode++ =3D 0;
+
+  /* Check keyfile size */
+  if (cargs.keyfile && cargs.keyfile_size > GRUB_CRYPTODISK_MAX_KEYLEN)
+    {
+      err =3D grub_error (GRUB_ERR_OUT_OF_RANGE,
+                        N_("key file size exceeds maximum size (%d)"),
+                        GRUB_CRYPTODISK_MAX_KEYLEN);
+      goto error;
+    }
+
+  /* Create cryptodisk object and test cipher */
+  dev =3D grub_zalloc (sizeof *dev);
+  if (!dev)
+    {
+      err =3D grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
+      goto error;
+    }
+
+  /* Check cipher */
+  if (grub_cryptodisk_setcipher (dev, cargs.cipher, cargs.mode) !=3D GRUB_=
ERR_NONE)
+    {
+      err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid cipher %s"), =
cargs.cipher);
+      goto error;
+    }
+
+  /* Warn if hash and keyfile are both provided */
+  if (cargs.keyfile && state[0].arg)
+    grub_printf_ (N_("warning: hash parameter is ignored if keyfile is spe=
cified\n"));
+
+  /* Warn if key file args are provided without key file */
+  if (!state[6].set && (state[7].set || state[8].set))
+    grub_printf_ (N_("warning: keyfile offset (-O) and size (-l) arguments=
 "
+                     "are ignored without keyfile (-d)\n"));
+
+  /* Warn if hash was not set */
+  if (!state[0].set && !cargs.keyfile)
+    grub_printf_ (N_("warning: using password and hash is not set, using d=
efault %s\n"),
+                  cargs.hash);
+
+  /* Warn if cipher was not set */
+  if (!state[1].set)
+    grub_printf_ (N_("warning: cipher not set, using default %s\n"),
+                  GRUB_PLAINMOUNT_CIPHER);
+
+  /* Warn if key size was not set */
+  if (!state[4].set)
+    grub_printf_ (N_("warning: key size not set, using default %"PRIuGRUB_=
SIZE" bits\n"),
+                  cargs.key_size * 8);
+
+  err =3D plainmount_configure_sectors (dev, &cargs);
+  if (err !=3D GRUB_ERR_NONE)
+    goto error;
+
+  grub_dprintf ("plainmount",
+              "parameters: cipher=3D%s, hash=3D%s, key_size=3D%"PRIuGRUB_S=
IZE", keyfile=3D%s, "
+              "keyfile offset=3D%"PRIuGRUB_SIZE", key file size=3D%"PRIuGR=
UB_SIZE"\n",
+              cargs.cipher, cargs.hash, cargs.key_size,
+              cargs.keyfile ? cargs.keyfile : NULL,
+              cargs.keyfile_offset, cargs.keyfile_size);
+
+  dev->modname =3D "plainmount";
+  dev->source_disk =3D cargs.disk;
+  grub_memcpy (dev->uuid, GRUB_PLAINMOUNT_UUID, sizeof (dev->uuid));
+  COMPILE_TIME_ASSERT (sizeof (dev->uuid) >=3D sizeof (GRUB_PLAINMOUNT_UUI=
D));
+
+  /* For password or keyfile */
+  cargs.key_data =3D grub_zalloc (GRUB_CRYPTODISK_MAX_PASSPHRASE);
+  if (!cargs.key_data)
+    {
+      err =3D grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
+      goto error;
+    }
+
+  /* Configure keyfile/keydisk/password */
+  if (cargs.keyfile)
+    if (grub_strchr (cargs.keyfile, '/'))
+      err =3D plainmount_configure_keyfile (dev, &cargs);
+    else
+      err =3D plainmount_configure_keydisk (dev, &cargs);
+  else /* password */
+    err =3D plainmount_configure_password (dev, &cargs);
+  if (err !=3D GRUB_ERR_NONE)
+    goto error;
+
+  err =3D grub_cryptodisk_insert (dev, diskname, cargs.disk);
+  if (err =3D=3D GRUB_ERR_NONE)
+    {
+      grub_printf_ ("disk %s mounted as crypto%"PRIuGRUB_SIZE" in plain mo=
de.\n",
+                     dev->source, dev->id);
+      return err;
+    }
+  else
+      grub_printf_ (N_("cannot initialize cryptodisk. "
+                    "Check cipher/key size/hash arguments\n"));
+
+error:
+  grub_free (cargs.hash);
+  grub_free (cargs.cipher);
+  grub_free (cargs.keyfile);
+  grub_free (cargs.key_data);
+  if (cargs.disk)
+    grub_disk_close (cargs.disk);
+  return err;
+}
+
+static grub_extcmd_t cmd;
+GRUB_MOD_INIT (plainmount)
+{
+  cmd =3D grub_register_extcmd ("plainmount", grub_cmd_plainmount, 0,
+=09=09=09      N_("[-h hash] [-c cipher] [-o offset] [-s size] "
+=09=09=09      "[-k key-size] [-z sector-size] [-d keyfile] "
+=09=09=09      "[-O keyfile offset] [-l keyfile-size] <SOURCE>"),
+=09=09=09      N_("Open partition encrypted in plain mode."), options);
+}
+
+GRUB_MOD_FINI (plainmount)
+{
+  grub_unregister_extcmd (cmd);
+}
--
2.35.1




