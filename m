Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o7hBJ-0003ZM-TO
	for mharc-grub-devel@gnu.org; Sat, 02 Jul 2022 13:45:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51108)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1o7hBI-0003ZD-Iv
 for grub-devel@gnu.org; Sat, 02 Jul 2022 13:45:20 -0400
Received: from mail-4018.proton.ch ([185.70.40.18]:42473)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1o7hBD-00075V-Ck
 for grub-devel@gnu.org; Sat, 02 Jul 2022 13:45:20 -0400
Date: Sat, 02 Jul 2022 17:44:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail; t=1656783883; x=1657043083;
 bh=zJARhP7wykCMx+YOvL7lyUb0I0KqcMCcgrxy8ymkn3A=;
 h=Date:To:From:Cc:Reply-To:Subject:Message-ID:Feedback-ID:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID;
 b=mwRfwSpjgHBdkzzqE1Y1yWiozPocG29qXxws7oweEj69kQvBFj+3guTj5iFOQIU+q
 nl3NhTgbkiKsG6BKEyXl20E3YKyp17XWy5KtexVHZiG1ZQcx8i7S5kDLRatzfCtRYD
 MC9ZmifpFIcQnhNsSFEHcAUxLQO8J8Umm8pdNg1tJGAX+7AVvib1V38mq5+XZjS3e4
 /JZ9fyTA5YH0UYjZ1mOeDAoRrXbw7jcR0mwD7RTgHwVEd+jpp2tt87dSSLBOMQsfT8
 xI5eBm6OZ7RK3pmDFO4I5oUr7oM6Zef/Pbbw0G1+B4PsyyhUpn4pBOBF1kOx33cL6m
 pEpHHeI6Ja3Ng==
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Cc: "development@efficientek.com" <development@efficientek.com>,
 "ps@pks.im" <ps@pks.im>
Reply-To: Maxim Fomin <maxim@fomin.one>
Subject: [PATCH v4 1/1] plainmount: Support plain encryption mode
Message-ID: <mAa5F5ttTvw3qHB4UM8vhRKYYxveJRHjHhha2kcReKDsKDUwDmlQQ6Fe2DIVgiDlKfFW5PiBKyfaeCB0fa2SDqyrto-WAKgs93siVUgv-os=@fomin.one>
Feedback-ID: 10594471:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.40.18; envelope-from=maxim@fomin.one;
 helo=mail-4018.proton.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sat, 02 Jul 2022 17:45:20 -0000

From 109488f1aa001682b7184ae830a785ee13b92cce Mon Sep 17 00:00:00 2001
From: Maxim Fomin <maxim@fomin.one>
Date: Sat, 2 Jul 2022 18:32:48 +0100
Subject: [PATCH v4 1/1] plainmount: Support plain encryption mode

This patch adds support for plain encryption mode (plain dm-crypt) via
new module/command named 'plainmount'.
---
 docs/grub.texi              |  78 +++++++
 grub-core/Makefile.core.def |   5 +
 grub-core/disk/plainmount.c | 408 ++++++++++++++++++++++++++++++++++++
 3 files changed, 491 insertions(+)
 create mode 100644 grub-core/disk/plainmount.c

diff --git a/docs/grub.texi b/docs/grub.texi
index 9b902273c..27887b083 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -4229,6 +4229,7 @@ you forget a command, you can run the command @comman=
d{help}
 * parttool::                    Modify partition table entries
 * password::                    Set a clear-text password
 * password_pbkdf2::             Set a hashed password
+* plainmount::                  Open device encrypted in plain mode.
 * play::                        Play a tune
 * probe::                       Retrieve device info
 * rdmsr::                       Read values from model-specific registers
@@ -4509,6 +4510,9 @@ function is supported, as Argon2 is not yet supported=
.

 Also, note that, unlike filesystem UUIDs, UUIDs for encrypted devices must=
 be
 specified without dash separators.
+
+Support for plain encryption mode (plain dm-crypt) is provided via separat=
e
+plainmount command.
 @end deffn

 @node cutmem
@@ -5017,6 +5021,80 @@ to generate password hashes.  @xref{Security}.
 @end deffn


+@node plainmount
+@subsection plainmount
+
+@deffn Command plainmount device @option{-c} cipher @option{-s} key size [=
@option{-h} hash]
+[@option{-S} sector size] [@option{-o} offset] [@option{-p} password] [@op=
tion{-d} keyfile] [@option{-O} keyfile offset]
+[@option{-u} uuid]
+
+Setup access to the encrypted device in plain mode. The device argument ca=
n point
+to a disk, partition or to a loopback file. Offset of the encrypted data a=
t the
+device can be specified in terms of 512 byte sectors with the blocklist sy=
ntax and
+loopback file or in terms of arbitrary number of bytes with the option @op=
tion{o}.
+Example:
+
+
+loopback node (hd0,gpt1)2048+
+
+plainmount node
+
+plainmount hd0,gpt1 -o 1048576
+
+
+both create virtual devices with 1MiB offset on top of the specified parti=
tion. The
+option @option{-o} is useful to specify offset which is not aligned to 512=
 byte
+sector size. Note: current cryptsetup implementation of plain mode and LUK=
S v1 restricts
+alignment to 512 byte sector size. Specifying arbitrary byte alignment is =
useful only to
+open LUKS v2 volume if master key is known or to open the volume encrypted=
 by other
+cryptographic implementation. Note: in LUKS revealing master key is not re=
commended
+because it allows to open encrypted device directly bypassing the header a=
nd LUKS
+security features.
+
+Password can be specified in two ways: as a password data from a keyfile o=
r as a secret
+passphrase. The keyfile parameter @option{-d} specifies path to the keyfil=
e containing
+password data and has higher priority than the other password method. Spec=
ified password
+data in this mode is not hashed. The option @option{-O} specifies offset i=
n terms of bytes
+of the password data from the start of the keyfile. This option has no eff=
ect without the
+option @option{-d}. Offset of password data in the keyfile can be specifie=
d directly with
+option @option{-d} and GRUB blocklist syntax (for example: '-d (hd0,gpt1)2=
048+').
+
+If no keyfile specified then the password supplied with the option @option=
{-p} is used or
+the password is requested interactively from the console. In both cases pr=
ovided password
+is hashed with the algorithm specified by the option @option{-h}. This opt=
ion is
+mandatory if no keyfile is specified, but it can be set to 'plain' which m=
eans that no
+hashing is done.
+
+Cipher @option{-c} and keysize @option{-s} options specify the cipher algo=
rithm and the
+key size respectively and are mandatory options (apply to all three method=
s to specify the
+password). Cipher must be specified with the mode (for example, 'aes-xts-p=
lain64'). Key size
+must not exceed 128 bytes and must be specified in bits (for example, -s 2=
56 or -s 512).
+
+The optional parameter @option{-S} specifies encrypted device sector size.=
 It must be
+at least 512 bytes long (default value) and a power of 2. Note: current im=
plementation
+of cryptsetup supports only 512/1024/2048/4096 byte sectors. Disk sector s=
ize is
+configured when creating the encrypted volume. Attempting to decrypt such =
volume with
+different sector size than it was created with will not result in an error=
, but will
+decrypt to random bytes and thus prevent accessing the volume.
+
+By default new cryptodisk node will have uuid '109fea84-a6b7-34a8-4bd1-1c5=
06305a401'
+where last digits are incremented for each subsequently created node. Cust=
om
+uuid can be specified with the option @option{-u}.
+
+Successfully decrypted disks are named as (cryptoX) and have linear numera=
tion
+with other decrypted by cryptodisk devices. If the encrypted disk hosts so=
me higher
+level abstraction (like LVM2 or MDRAID) it will be created under a separat=
e device
+namespace in addition to the cryptodisk namespace.
+
+Note, all encryption arguments (cipher, hash, key size, disk offset and di=
sk sector
+size) must match the parameters used to create the volume. If any of them =
does not
+match the actual arguments used during the initial encryption, plainmount =
will create
+virtual device with the garbage data and GRUB will report unknown filesyst=
em for such
+device. Note, writing data to such virtual device will result in the data =
loss if the
+underlying partition contained desired data.
+@end deffn
+
+
 @node play
 @subsection play

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 715994872..3910b7670 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1174,6 +1174,11 @@ module =3D {
   common =3D disk/cryptodisk.c;
 };

+module =3D {
+  name =3D plainmount;
+  common =3D disk/plainmount.c;
+};
+
 module =3D {
   name =3D json;
   common =3D lib/json/json.c;
diff --git a/grub-core/disk/plainmount.c b/grub-core/disk/plainmount.c
new file mode 100644
index 000000000..ca92f1ee6
--- /dev/null
+++ b/grub-core/disk/plainmount.c
@@ -0,0 +1,408 @@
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
+
+#include <grub/cryptodisk.h>
+#include <grub/dl.h>
+#include <grub/err.h>
+#include <grub/extcmd.h>
+#include <grub/partition.h>
+#include <grub/file.h>
+
+
+GRUB_MOD_LICENSE ("GPLv3+");
+char PLAINMOUNT_DEFAULT_UUID[] =3D       "109fea84-a6b7-34a8-4bd1-1c506305=
a400";
+#define BITS_PER_BYTE                  8
+#define PLAINMOUNT_DEFAULT_SECTOR_SIZE 512
+
+enum PLAINMOUNT_OPTION
+  {
+    OPTION_HASH,
+    OPTION_CIPHER,
+    OPTION_KEY_SIZE,
+    OPTION_SECTOR_SIZE,
+    OPTION_OFFSET,
+    OPTION_PASSWORD,
+    OPTION_KEYFILE,
+    OPTION_KEYFILE_OFFSET,
+    OPTION_UUID
+  };
+
+static const struct grub_arg_option options[] =3D
+  {
+    /* TRANSLATORS: It's still restricted to this module only.  */
+    {"hash", 'h', 0, N_("Password hash"), 0, ARG_TYPE_STRING},
+    {"cipher", 'c', 0, N_("Password cipher"), 0, ARG_TYPE_STRING},
+    {"key-size", 's', 0, N_("Key size (in bits)"), 0, ARG_TYPE_INT},
+    {"sector-size", 'S', 0, N_("Device sector size"), 0, ARG_TYPE_INT},
+    {"offset", 'o', 0, N_("Device offset"), 0, ARG_TYPE_INT},
+    {"password", 'p', 0, N_("Password (key)"), 0, ARG_TYPE_STRING},
+    {"keyfile", 'd', 0, N_("Keyfile path"), 0, ARG_TYPE_STRING},
+    {"keyfile-offset", 'O', 0, N_("Keyfile offset"), 0, ARG_TYPE_INT},
+    {"uuid", 'u', 0, N_("Set device UUID"), 0, ARG_TYPE_STRING},
+    {0, 0, 0, 0, 0, 0}
+  };
+
+
+/* Cryptodisk setkey() function wrapper */
+static grub_err_t
+plainmount_setkey (grub_cryptodisk_t dev, grub_uint8_t *data,
+                   grub_size_t size)
+{
+  gcry_err_code_t code =3D grub_cryptodisk_setkey (dev, data, size);
+  if (code !=3D GPG_ERR_NO_ERROR)
+    {
+      grub_dprintf ("plainmount", "password crypto status is %d\n", code);
+      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("cannot set specified k=
ey"));
+    }
+  return GRUB_ERR_NONE;
+}
+
+
+/* Configure cryptodisk uuid */
+static void plainmount_set_uuid (grub_cryptodisk_t dev, char *user_uuid)
+{
+  grub_size_t pos =3D 0;
+
+  /* Size of user_uuid is checked in main func */
+  if (user_uuid)
+      grub_memcpy (dev->uuid, user_uuid, grub_strlen (user_uuid));
+  else
+    {
+      /*
+       * Set default UUID. Last digits start from 1 and are incremented fo=
r
+       * each new plainmount device.
+       * snprintf() sets uuid to '     ...x' where x starts from 1.
+       */
+      grub_snprintf (dev->uuid, sizeof (dev->uuid)-1, "%36lx", dev->id+1);
+      while (dev->uuid[pos++] =3D=3D ' ');
+      grub_memcpy (dev->uuid, PLAINMOUNT_DEFAULT_UUID, pos-1);
+    }
+  COMPILE_TIME_ASSERT (sizeof (dev->uuid) >=3D sizeof (PLAINMOUNT_DEFAULT_=
UUID));
+}
+
+
+/* Configure cryptodevice sector size (-S option) */
+static grub_err_t
+plainmount_configure_sectors (grub_cryptodisk_t dev, grub_disk_t disk, gru=
b_size_t offset,
+                              grub_size_t sector_size)
+{
+  dev->total_sectors =3D grub_disk_native_sectors (disk);
+  if (dev->total_sectors =3D=3D GRUB_DISK_SIZE_UNKNOWN)
+    return grub_error (GRUB_ERR_BAD_DEVICE, N_("cannot determine disk %s s=
ize"), disk->name);
+
+  /* Convert size to sectors */
+  dev->log_sector_size =3D grub_log2ull (sector_size);
+  dev->total_sectors =3D grub_convert_sector (dev->total_sectors, GRUB_DIS=
K_SECTOR_BITS,
+                                       dev->log_sector_size);
+  if (dev->total_sectors =3D=3D 0)
+    return grub_error (GRUB_ERR_BAD_DEVICE, N_("cannot set specified secto=
r size on disk %s"),
+                       disk->name);
+
+  /* Configure device offset */
+  dev->offset_sectors =3D grub_divmod64 (offset, sector_size, NULL);
+  if (dev->total_sectors <=3D dev->offset_sectors)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("specified disk offset is=
 larger than disk size"));
+  dev->total_sectors =3D dev->total_sectors - dev->offset_sectors;
+
+  grub_dprintf ("plainmount", "log_sector_size=3D%d, total_sectors=3D%"PRI=
uGRUB_SIZE"\n",
+                dev->log_sector_size, dev->total_sectors);
+  return GRUB_ERR_NONE;
+}
+
+
+/* Hashes a password into a key and stores it with cipher. */
+static grub_err_t
+plainmount_configure_password (grub_cryptodisk_t dev, grub_disk_t disk, ch=
ar *hash,
+                               grub_uint8_t *key_data, grub_size_t key_siz=
e)
+{
+  const gcry_md_spec_t *gcry_hash;
+  grub_uint8_t derived_hash[GRUB_CRYPTODISK_MAX_KEYLEN * 2], *dh =3D deriv=
ed_hash;
+  char *p;
+  unsigned int round, i;
+  unsigned int len, size;
+
+  /* Option -p was not set */
+  if (key_data[0] =3D=3D '\0')
+  {
+    char *part =3D grub_partition_get_name (disk->partition);
+    grub_printf_ (N_("Enter passphrase for %s%s%s: "), disk->name,
+                  disk->partition !=3D NULL ? "," : "",
+                  part !=3D NULL ? part : N_("UNKNOWN"));
+    grub_free (part);
+
+    if (!grub_password_get ((char*)key_data, GRUB_CRYPTODISK_MAX_PASSPHRAS=
E-1))
+        grub_error (GRUB_ERR_BAD_ARGUMENT, N_("error reading password"));
+  }
+
+  /* Support none (plain) hash */
+  if (grub_strcmp (hash, "plain") =3D=3D 0)
+    {
+      dev->hash =3D NULL;
+      return plainmount_setkey (dev, key_data, key_size);
+    }
+
+  /* Check hash */
+  gcry_hash =3D grub_crypto_lookup_md_by_name (hash);
+  if (!gcry_hash)
+    return grub_error (GRUB_ERR_FILE_NOT_FOUND,
+                       N_("couldn't load %s hash"),
+                       hash);
+
+  if (gcry_hash->mdlen > GRUB_CRYPTODISK_MAX_KEYLEN)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT,
+                       N_("hash length %"PRIuGRUB_SIZE" exceeds maximum %d=
 bits"),
+                       gcry_hash->mdlen * BITS_PER_BYTE, GRUB_CRYPTODISK_M=
AX_KEYLEN * BITS_PER_BYTE);
+
+  dev->hash =3D gcry_hash;
+  len =3D dev->hash->mdlen;
+  p =3D grub_malloc (key_size + 2 + (key_size / len));
+  if (!p)
+    return GRUB_ERR_OUT_OF_MEMORY;
+
+  /*
+   * Hash password. Adapted from cryptsetup.
+   * https://gitlab.com/cryptsetup/cryptsetup/-/blob/main/lib/crypt_plain.=
c
+   */
+  for (round =3D 0, size =3D key_size; size; round++, dh +=3D len, size -=
=3D len)
+    {
+      for (i =3D 0; i < round; i++)
+=09p[i] =3D 'A';
+
+      grub_strcpy (p + i, (char*)key_data);
+
+      if (len > size)
+=09len =3D size;
+
+      grub_crypto_hash (dev->hash, dh, p, grub_strlen (p));
+    }
+  grub_free (p);
+  return plainmount_setkey (dev, derived_hash, key_size);
+}
+
+
+/* Read key material from keyfile */
+static grub_err_t
+plainmount_configure_keyfile (grub_cryptodisk_t dev, char *keyfile, grub_u=
int8_t *key_data,
+                              grub_size_t key_size, grub_size_t keyfile_of=
fset)
+{
+  grub_file_t g_keyfile =3D grub_file_open (keyfile, GRUB_FILE_TYPE_NONE);
+  if (!g_keyfile)
+    return grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("cannot open keyfile %s=
"), keyfile);
+
+  if (grub_file_seek (g_keyfile, keyfile_offset) =3D=3D (grub_off_t)-1)
+    return grub_error (GRUB_ERR_FILE_READ_ERROR,
+                       N_("cannot seek keyfile at offset %"PRIuGRUB_SIZE),=
 keyfile_offset);
+
+  if (key_size > (g_keyfile->size - keyfile_offset))
+    return grub_error (GRUB_ERR_BAD_ARGUMENT,
+                       N_("Specified key size (%"PRIuGRUB_SIZE") is too sm=
all"
+                          " for keyfile size (%"PRIuGRUB_SIZE") and offset=
 (%"
+                          PRIuGRUB_SIZE")"), key_size, g_keyfile->size, ke=
yfile_offset);
+
+  if (grub_file_read (g_keyfile, key_data, key_size) !=3D (grub_ssize_t) k=
ey_size)
+    return grub_error (GRUB_ERR_FILE_READ_ERROR, N_("error reading key fil=
e"));
+  return plainmount_setkey (dev, key_data, key_size);
+}
+
+
+/* Plainmount command entry point */
+static grub_err_t
+grub_cmd_plainmount (grub_extcmd_context_t ctxt, int argc, char **args)
+{
+  struct grub_arg_list *state =3D ctxt->state;
+  grub_cryptodisk_t dev =3D NULL;
+  grub_disk_t disk =3D NULL;
+  char *diskname, *disklast =3D NULL, *cipher, *mode, *hash, *keyfile, *uu=
id;
+  grub_size_t len, key_size, offset, sector_size, keyfile_offset =3D 0;
+  grub_err_t err;
+  const char *p;
+  grub_uint8_t *key_data;
+
+  if (argc < 1)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("device name required"));
+
+  /* Check whether required arguments are specified */
+  if (!state[OPTION_CIPHER].set || !state[OPTION_KEY_SIZE].set)
+      return grub_error (GRUB_ERR_BAD_ARGUMENT, "cipher and key size must =
be set");
+  if (!state[OPTION_HASH].set && !state[OPTION_KEYFILE].set)
+      return grub_error (GRUB_ERR_BAD_ARGUMENT, "hash algorithm must be se=
t");
+
+  /* Check cipher mode */
+  if (!grub_strchr (state[OPTION_CIPHER].arg,'-'))
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid cipher mode, mus=
t be of format cipher-mode"));
+
+  /* Check password size */
+  if (state[OPTION_PASSWORD].set && grub_strlen (state[OPTION_PASSWORD].ar=
g) + 1 > GRUB_CRYPTODISK_MAX_PASSPHRASE)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("password exceeds maximiu=
m size"));
+
+  /* Check uuid length */
+  if (state[OPTION_UUID].set && grub_strlen (state[OPTION_UUID].arg) > siz=
eof (PLAINMOUNT_DEFAULT_UUID))
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("specified UUID exceeds m=
aximum size"));
+
+  /* Parse plainmount arguments */
+  grub_errno =3D GRUB_ERR_NONE;
+  keyfile_offset =3D state[OPTION_KEYFILE_OFFSET].set ?
+                   grub_strtoull (state[OPTION_KEYFILE_OFFSET].arg, &p, 0)=
 : 0;
+  if (state[OPTION_KEYFILE_OFFSET].set &&
+     (state[OPTION_KEYFILE_OFFSET].arg[0] =3D=3D '\0' || *p !=3D '\0' || g=
rub_errno !=3D GRUB_ERR_NONE))
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unrecognized keyfile off=
set"));
+
+  sector_size =3D state[OPTION_SECTOR_SIZE].set ?
+    grub_strtoull (state[OPTION_SECTOR_SIZE].arg, &p, 0) : PLAINMOUNT_DEFA=
ULT_SECTOR_SIZE;
+  if (state[OPTION_SECTOR_SIZE].set && (state[OPTION_SECTOR_SIZE].arg[0] =
=3D=3D '\0' || *p !=3D '\0' ||
+                                        grub_errno !=3D GRUB_ERR_NONE))
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unrecognized sector size=
"));
+
+  key_size =3D grub_strtoull (state[OPTION_KEY_SIZE].arg, &p, 0) / BITS_PE=
R_BYTE;
+  if (state[OPTION_KEY_SIZE].arg[0] =3D=3D '\0' || *p !=3D '\0' || grub_er=
rno !=3D GRUB_ERR_NONE)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unrecognized key size"))=
;
+
+  offset =3D state[OPTION_OFFSET].set ? grub_strtoull (state[OPTION_OFFSET=
].arg, &p, 0) : 0;
+  if (state[OPTION_OFFSET].arg[0] =3D=3D '\0' || *p !=3D '\0' || grub_errn=
o !=3D GRUB_ERR_NONE)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unrecognized offset"));
+
+  /* Check key size */
+  if (key_size > GRUB_CRYPTODISK_MAX_KEYLEN)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("key size %"PRIuGRUB_SIZE=
" exceeds maximum %d bits"),
+                       key_size * BITS_PER_BYTE, GRUB_CRYPTODISK_MAX_KEYLE=
N * BITS_PER_BYTE);
+
+  /* Check disk sector size */
+  if (sector_size < GRUB_DISK_SECTOR_SIZE)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("sector size -S must be a=
t least %d"), GRUB_DISK_SECTOR_SIZE);
+  if ((sector_size & (sector_size - 1)) !=3D 0)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("sector size -S %"PRIuGRU=
B_SIZE" is not power of 2"), sector_size);
+
+  /* Allocate all stuff here */
+  hash =3D  state[OPTION_HASH].set ? grub_strdup (state[OPTION_HASH].arg) =
: NULL;
+  cipher =3D grub_strdup (state[OPTION_CIPHER].arg);
+  keyfile =3D state[OPTION_KEYFILE].set ? grub_strdup (state[OPTION_KEYFIL=
E].arg) : NULL;
+  dev =3D grub_zalloc (sizeof *dev);
+  key_data =3D grub_zalloc (GRUB_CRYPTODISK_MAX_PASSPHRASE);
+  uuid =3D state[OPTION_UUID].set ? grub_strdup (state[OPTION_UUID].arg) :=
 NULL;
+  if ((!hash && state[OPTION_HASH].set) || !cipher ||
+      (!keyfile && state[OPTION_KEYFILE].set) || !dev || !key_data ||
+      (!uuid && state[OPTION_UUID].set))
+    {
+      err =3D grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
+      goto exit;
+    }
+
+  /* Copy user password from -p option */
+  if (state[OPTION_PASSWORD].set)
+    grub_memcpy (key_data, state[OPTION_PASSWORD].arg, grub_strlen (state[=
OPTION_PASSWORD].arg));
+
+  /* Copy user UUID from -u option */
+  if (state[OPTION_UUID].set)
+    grub_memcpy (uuid, state[OPTION_UUID].arg, grub_strlen (state[OPTION_U=
UID].arg));
+
+  /* Set cipher mode (tested above) */
+  mode =3D grub_strchr (cipher,'-');
+  *mode++ =3D '\0';
+
+  /* Check cipher */
+  if (grub_cryptodisk_setcipher (dev, cipher, mode) !=3D GRUB_ERR_NONE)
+    {
+      err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid cipher %s"), =
cipher);
+      goto exit;
+    }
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
+  disk =3D grub_disk_open (diskname);
+  if (!disk)
+    {
+      if (disklast)
+        *disklast =3D ')';
+      err =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("cannot open disk %s")=
, diskname);
+      goto exit;
+    }
+
+  /* Warn if hash and keyfile are both provided */
+  if (keyfile && state[OPTION_HASH].arg)
+    grub_printf_ (N_("warning: hash is ignored if keyfile is specified\n")=
);
+
+  /* Warn if -p option is specified with keyfile */
+  if (state[OPTION_PASSWORD].set && state[OPTION_KEYFILE].set)
+    grub_printf_ (N_("warning: password specified with -p option "
+                     "is ignored if keyfile is provided\n"));
+
+  /* Warn of -O is provided without keyfile */
+  if (state[OPTION_KEYFILE_OFFSET].set && !state[OPTION_KEYFILE].set)
+    grub_printf_ (N_("warning: keyfile offset option -O "
+                     "specified without keyfile option -d\n"));
+
+  grub_dprintf ("plainmount", "parameters: cipher=3D%s, hash=3D%s, key_siz=
e=3D%"PRIuGRUB_SIZE
+                ", keyfile=3D%s, keyfile offset=3D%"PRIuGRUB_SIZE"\n",
+                cipher, hash, key_size, keyfile, keyfile_offset);
+
+  err =3D plainmount_configure_sectors (dev, disk, offset, sector_size);
+  if (err !=3D GRUB_ERR_NONE)
+    goto exit;
+
+  /* Configure keyfile or password */
+  if (keyfile)
+    err =3D plainmount_configure_keyfile (dev, keyfile, key_data, key_size=
, keyfile_offset);
+  else
+    err =3D plainmount_configure_password (dev, disk, hash, key_data, key_=
size);
+  if (err !=3D GRUB_ERR_NONE)
+    goto exit;
+
+  err =3D grub_cryptodisk_insert (dev, diskname, disk);
+  if (err !=3D GRUB_ERR_NONE)
+    goto exit;
+
+  dev->modname =3D "plainmount";
+  dev->source_disk =3D disk;
+  plainmount_set_uuid (dev, uuid);
+
+exit:
+  grub_free (hash);
+  grub_free (cipher);
+  grub_free (keyfile);
+  grub_free (key_data);
+  grub_free (uuid);
+  if (err !=3D GRUB_ERR_NONE && disk)
+    grub_disk_close (disk);
+  if (err !=3D GRUB_ERR_NONE && dev)
+    grub_free (dev);
+  return err;
+}
+
+static grub_extcmd_t cmd;
+GRUB_MOD_INIT (plainmount)
+{
+  cmd =3D grub_register_extcmd ("plainmount", grub_cmd_plainmount, 0,
+=09=09=09      N_("-c cipher -s key-size [-h hash] [-S sector-size]"
+=09=09=09      " [-o offset] [-p password] [-u uuid] "
+=09=09=09      " [-d keyfile] [-O keyfile offset] <SOURCE>"),
+=09=09=09      N_("Open partition encrypted in plain mode."),
+=09=09=09      options);
+}
+
+GRUB_MOD_FINI (plainmount)
+{
+  grub_unregister_extcmd (cmd);
+}
--
2.37.0



