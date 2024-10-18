Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 14820D3DEA0
	for <grub-devel@archiver.kernel.org>; Fri, 18 Oct 2024 17:39:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t1qwd-0000RD-3c; Fri, 18 Oct 2024 13:39:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t1qwa-0000R5-V9
 for grub-devel@gnu.org; Fri, 18 Oct 2024 13:39:21 -0400
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t1qwW-0004tm-Hr
 for grub-devel@gnu.org; Fri, 18 Oct 2024 13:39:20 -0400
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-2fb3debdc09so20876061fa.3
 for <grub-devel@gnu.org>; Fri, 18 Oct 2024 10:39:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729273154; x=1729877954; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Ywmq57MA1fMckh+Y9AX47VVVx20iQO/0JlmrwC0I3Uw=;
 b=mYOAbaAB7zx2Efj1mmV4ErXJAK/vsMKBpSOhLfeNjVfQ7YOoU7mgxB0t6aOywF7+rd
 LVFkHMxYDmcLPNLTnuIVxZa9sNRRgMW3OEgeBLgAbQnyz+DLyqkOaEN1VtAPFml9lfRy
 RrF9cDgmRaXoQbIvOVDCpqgtt8USx/aHRKDRWIy7cset6HwTJoJKQyScry5lVQXQMTCP
 1iASHspT0Lzd83o8c8Txw5VChMg5kb43VuFxQqeCkiBxbe+ciZQRv6Zwm8ENgN7JW4+l
 AdgIfT0GOf+TRs+u+tVgVZVCqeJQ6s1T77vFhraqubiyhwNyDzwAeqMexS36cSxiL2rF
 EhNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729273154; x=1729877954;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Ywmq57MA1fMckh+Y9AX47VVVx20iQO/0JlmrwC0I3Uw=;
 b=OdfaWYvwAvdcBEdFFVr1adfRsOSMwrHkObe63MsTKK8lRBQeF7LFBlYd17H+YqdoCe
 eaCMUBV0tHJtkTLVDWQxAHVP7Jvbg3xw99oC6Dy8gg/ryB2KlgI3WZONbPsfSafuWuNd
 mqtqWAegr+E/i9uuRsxHyKdFlyVBarrzyhrOuCjqU0Q+QYihLpZwAkTNW2e2MgO1bDpt
 bVwh/YIClXFfSg4Z3a+iQKGV0NarcSYEvF1P76brmOwOv8KThqh48u4uyyww+PRmumkR
 oQ54vfk+Z9ThVpDWAdGvbGSf9cmLRz2tNds04wgo6oFT+KIpP8MSTBFaCSmZP+TgEkRt
 T5Fg==
X-Gm-Message-State: AOJu0YxhbcY9wydbMv3vi+5P5/PfUjCltSzAj1bkx5aNnebizKDyODAC
 vNF1/wMRXkxhIeLgV3wtFJUvruL5VySbmW0Z938t385JmhU6ZqANBsF89BvS+hlmCb0aDeYil37
 XPl004tixY5mr+mfT4Jie7AHyio2fi7f8
X-Google-Smtp-Source: AGHT+IHs6D2kwyjpeMOICRR8Y9YptRkPIIVQryxXnIhsmA/4rdYGNQvQz5ftSAZkric7mL2AVhk9Z6N5rQjMkBkCfZg=
X-Received: by 2002:a05:651c:2106:b0:2fb:5014:8eb9 with SMTP id
 38308e7fff4ca-2fb82e98345mr18525711fa.10.1729273153631; Fri, 18 Oct 2024
 10:39:13 -0700 (PDT)
MIME-Version: 1.0
References: <20241014170815.419662-1-lsandova@redhat.com>
 <20241014170815.419662-7-lsandova@redhat.com>
In-Reply-To: <20241014170815.419662-7-lsandova@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 18 Oct 2024 20:39:01 +0300
Message-ID: <CAEaD8JP3qateZVK-gnRGGnfBd0vgoXmE7deo_dsro_58oofnNw@mail.gmail.com>
Subject: Re: [PATCH v3 22/29] btrfs: Add ability to boot from subvolumes
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22e;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============6573355080902333459=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6573355080902333459==
Content-Type: multipart/alternative; boundary="0000000000000abe520624c3c869"

--0000000000000abe520624c3c869
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 14 oct. 2024, 20:10, Leo Sandoval <lsandova@redhat.com> a =C3=A9cri=
t :

> From: Jeff Mahoney <jeffm@suse.com>
>
> This patch adds the ability to specify a different root on a btrfs
> filesystem too boot from other than the default one.
>
Does it make available some files that are currentl y unavailable? Do you
have an example?

>
> btrfs-list-snapshots <dev> will list the subvolumes available on the
> filesystem.
>
> set btrfs_subvol=3D<path> and set btrfs_subvolid=3D<subvolid> will specif=
y
> which subvolume to use and any pathnames provided with either of those
> variables set will start using that root. If the subvolume or subvolume i=
d
> doesn't exist, then an error case will result.
>
> It is possible to boot into a separate GRUB instance by exporting the
> variable and loading the config file from the subvolume.
>
> Signed-off-by: Jeff Mahoney <jeffm@suse.com>
> ---
>  grub-core/fs/btrfs.c | 554 +++++++++++++++++++++++++++++++++++++++++--
>  include/grub/btrfs.h |   1 +
>  2 files changed, 534 insertions(+), 21 deletions(-)
>
> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
> index ba0c58352..f14fe9c1b 100644
> --- a/grub-core/fs/btrfs.c
> +++ b/grub-core/fs/btrfs.c
> @@ -38,6 +38,9 @@
>  #include <zstd.h>
>  #include <grub/i18n.h>
>  #include <grub/btrfs.h>
> +#include <grub/command.h>
> +#include <grub/env.h>
> +#include <grub/extcmd.h>
>  #include <grub/crypto.h>
>  #include <grub/diskfilter.h>
>  #include <grub/safemath.h>
> @@ -79,9 +82,11 @@ struct grub_btrfs_superblock
>    grub_uint64_t generation;
>    grub_uint64_t root_tree;
>    grub_uint64_t chunk_tree;
> -  grub_uint8_t dummy2[0x20];
> +  grub_uint8_t dummy2[0x18];
> +  grub_uint64_t bytes_used;
>    grub_uint64_t root_dir_objectid;
> -  grub_uint8_t dummy3[0x41];
> +  grub_uint64_t num_devices;
> +  grub_uint8_t dummy3[0x39];
>    struct grub_btrfs_device this_device;
>    char label[0x100];
>    grub_uint8_t dummy4[0x100];
> @@ -121,6 +126,7 @@ struct grub_btrfs_data
>    grub_uint64_t exttree;
>    grub_size_t extsize;
>    struct grub_btrfs_extent_data *extent;
> +  grub_uint64_t fs_tree;
>  };
>
>  struct grub_btrfs_chunk_item
> @@ -191,6 +197,14 @@ struct grub_btrfs_leaf_descriptor
>    } *data;
>  };
>
> +struct grub_btrfs_root_ref
> +{
> +  grub_uint64_t dirid;
> +  grub_uint64_t sequence;
> +  grub_uint16_t name_len;
> +  const char name[0];
> +} __attribute__ ((packed));
> +
>  struct grub_btrfs_time
>  {
>    grub_int64_t sec;
> @@ -236,6 +250,14 @@ struct grub_btrfs_extent_data
>
>  #define GRUB_BTRFS_OBJECT_ID_CHUNK 0x100
>
> +#define GRUB_BTRFS_ROOT_TREE_OBJECTID 1ULL
> +#define GRUB_BTRFS_FS_TREE_OBJECTID 5ULL
> +#define GRUB_BTRFS_ROOT_REF_KEY     156
> +#define GRUB_BTRFS_ROOT_ITEM_KEY     132
> +
> +static grub_uint64_t btrfs_default_subvolid =3D 0;
> +static char *btrfs_default_subvol =3D NULL;
> +
>  static grub_disk_addr_t superblock_sectors[] =3D { 64 * 2, 64 * 1024 * 2=
,
>    256 * 1048576 * 2, 1048576ULL * 1048576ULL * 2
>  };
> @@ -1252,6 +1274,62 @@ grub_btrfs_read_logical (struct grub_btrfs_data
> *data, grub_disk_addr_t addr,
>    return GRUB_ERR_NONE;
>  }
>
> +static grub_err_t
> +get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tree,
> +            grub_uint64_t objectid, grub_uint64_t offset,
> +            grub_uint64_t *fs_root);
> +
> +static grub_err_t
> +lookup_root_by_id(struct grub_btrfs_data *data, grub_uint64_t id)
> +{
> +  grub_err_t err;
> +  grub_uint64_t tree;
> +
> +  err =3D get_fs_root(data, data->sblock.root_tree, id, -1, &tree);
> +  if (!err)
> +    data->fs_tree =3D tree;
> +  return err;
> +}
> +
> +static grub_err_t
> +find_path (struct grub_btrfs_data *data,
> +          const char *path, struct grub_btrfs_key *key,
> +          grub_uint64_t *tree, grub_uint8_t *type);
> +
> +static grub_err_t
> +lookup_root_by_name(struct grub_btrfs_data *data, const char *path)
> +{
> +  grub_err_t err;
> +  grub_uint64_t tree =3D 0;
> +  grub_uint8_t type;
> +  struct grub_btrfs_key key;
> +
> +  err =3D find_path (data, path, &key, &tree, &type);
> +  if (err)
> +      return grub_error(GRUB_ERR_FILE_NOT_FOUND, "couldn't locate %s\n",
> path);
> +
> +  if (key.object_id !=3D grub_cpu_to_le64_compile_time
> (GRUB_BTRFS_OBJECT_ID_CHUNK) || tree =3D=3D 0)
> +    return grub_error(GRUB_ERR_BAD_FILE_TYPE, "%s: not a subvolume\n",
> path);
> +
> +  data->fs_tree =3D tree;
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +btrfs_handle_subvol(struct grub_btrfs_data *data __attribute__ ((unused)=
))
> +{
> +  if (btrfs_default_subvol)
> +    return lookup_root_by_name(data, btrfs_default_subvol);
> +
> +  if (btrfs_default_subvolid)
> +    return lookup_root_by_id(data, btrfs_default_subvolid);
> +
> +  data->fs_tree =3D 0;
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> +
>  static struct grub_btrfs_data *
>  grub_btrfs_mount (grub_device_t dev)
>  {
> @@ -1287,6 +1365,13 @@ grub_btrfs_mount (grub_device_t dev)
>    data->devices_attached[0].dev =3D dev;
>    data->devices_attached[0].id =3D data->sblock.this_device.device_id;
>
> +  err =3D btrfs_handle_subvol (data);
> +  if (err)
> +    {
> +      grub_free (data);
> +      return NULL;
> +    }
> +
>    return data;
>  }
>
> @@ -1784,6 +1869,91 @@ get_root (struct grub_btrfs_data *data, struct
> grub_btrfs_key *key,
>    return GRUB_ERR_NONE;
>  }
>
> +static grub_err_t
> +find_pathname(struct grub_btrfs_data *data, grub_uint64_t objectid,
> +              grub_uint64_t fs_root, const char *name, char **pathname)
> +{
> +  grub_err_t err;
> +  struct grub_btrfs_key key =3D {
> +    .object_id =3D objectid,
> +    .type =3D GRUB_BTRFS_ITEM_TYPE_INODE_REF,
> +    .offset =3D 0,
> +  };
> +  struct grub_btrfs_key key_out;
> +  struct grub_btrfs_leaf_descriptor desc;
> +  char *p =3D grub_strdup (name);
> +  grub_disk_addr_t elemaddr;
> +  grub_size_t elemsize;
> +  grub_size_t alloc =3D grub_strlen(name) + 1;
> +
> +  err =3D lower_bound(data, &key, &key_out, fs_root,
> +                    &elemaddr, &elemsize, &desc, 0);
> +  if (err)
> +    return grub_error(err, "lower_bound caught %d\n", err);
> +
> +  if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF)
> +    next(data, &desc, &elemaddr, &elemsize, &key_out);
> +
> +  if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF)
> +    {
> +      return grub_error(GRUB_ERR_FILE_NOT_FOUND,
> +                        "Can't find inode ref for {%"PRIuGRUB_UINT64_T
> +                        ", %u, %"PRIuGRUB_UINT64_T"} %"PRIuGRUB_UINT64_T
> +                        "/%"PRIuGRUB_SIZE"\n",
> +                        key_out.object_id, key_out.type,
> +                        key_out.offset, elemaddr, elemsize);
> +    }
> +
> +
> +  while (key_out.type =3D=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF &&
> +         key_out.object_id !=3D key_out.offset) {
> +    struct grub_btrfs_inode_ref *inode_ref;
> +    char *new;
> +
> +    inode_ref =3D grub_malloc(elemsize + 1);
> +    if (!inode_ref)
> +      return grub_error(GRUB_ERR_OUT_OF_MEMORY,
> +                        "couldn't allocate memory for inode_ref
> (%"PRIuGRUB_SIZE")\n", elemsize);
> +
> +    err =3D grub_btrfs_read_logical(data, elemaddr, inode_ref, elemsize,=
 0);
> +    if (err)
> +      return grub_error(err, "read_logical caught %d\n", err);
> +
> +    alloc +=3D grub_le_to_cpu16 (inode_ref->n) + 2;
> +    new =3D grub_malloc(alloc);
> +    if (!new)
> +      return grub_error(GRUB_ERR_OUT_OF_MEMORY,
> +                        "couldn't allocate memory for name
> (%"PRIuGRUB_SIZE")\n", alloc);
> +
> +    grub_memcpy(new, inode_ref->name, grub_le_to_cpu16 (inode_ref->n));
> +    if (p)
> +      {
> +        new[grub_le_to_cpu16 (inode_ref->n)] =3D '/';
> +        grub_strcpy (new + grub_le_to_cpu16 (inode_ref->n) + 1, p);
> +        grub_free(p);
> +      }
> +    else
> +      new[grub_le_to_cpu16 (inode_ref->n)] =3D 0;
> +    grub_free(inode_ref);
> +
> +    p =3D new;
> +
> +    key.object_id =3D key_out.offset;
> +
> +    err =3D lower_bound(data, &key, &key_out, fs_root, &elemaddr,
> +                      &elemsize, &desc, 0);
> +    if (err)
> +      return grub_error(err, "lower_bound caught %d\n", err);
> +
> +    if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF)
> +      next(data, &desc, &elemaddr, &elemsize, &key_out);
> +
> +  }
> +
> +  *pathname =3D p;
> +  return 0;
> +}
> +
>  static grub_err_t
>  find_path (struct grub_btrfs_data *data,
>            const char *path, struct grub_btrfs_key *key,
> @@ -1802,14 +1972,26 @@ find_path (struct grub_btrfs_data *data,
>    char *origpath =3D NULL;
>    unsigned symlinks_max =3D 32;
>
> -  err =3D get_root (data, key, tree, type);
> -  if (err)
> -    return err;
> -
>    origpath =3D grub_strdup (path);
>    if (!origpath)
>      return grub_errno;
>
> +  if (data->fs_tree)
> +    {
> +      *type =3D GRUB_BTRFS_DIR_ITEM_TYPE_DIRECTORY;
> +      *tree =3D data->fs_tree;
> +      /* This is a tree root, so everything starts at objectid 256 */
> +      key->object_id =3D grub_cpu_to_le64_compile_time
> (GRUB_BTRFS_OBJECT_ID_CHUNK);
> +      key->type =3D GRUB_BTRFS_ITEM_TYPE_DIR_ITEM;
> +      key->offset =3D 0;
> +    }
> +  else
> +    {
> +      err =3D get_root (data, key, tree, type);
> +      if (err)
> +       return err;
> +    }
> +
>    while (1)
>      {
>        while (path[0] =3D=3D '/')
> @@ -1982,13 +2164,25 @@ find_path (struct grub_btrfs_data *data,
>           path =3D path_alloc =3D tmp;
>           if (path[0] =3D=3D '/')
>             {
> -             err =3D get_root (data, key, tree, type);
> -             if (err)
> +             if (data->fs_tree)
> +               {
> +                 *type =3D GRUB_BTRFS_DIR_ITEM_TYPE_DIRECTORY;
> +                 *tree =3D data->fs_tree;
> +                 /* This is a tree root, so everything starts at objecti=
d
> 256 */
> +                 key->object_id =3D grub_cpu_to_le64_compile_time
> (GRUB_BTRFS_OBJECT_ID_CHUNK);
> +                 key->type =3D GRUB_BTRFS_ITEM_TYPE_DIR_ITEM;
> +                 key->offset =3D 0;
> +               }
> +             else
>                 {
> -                 grub_free (direl);
> -                 grub_free (path_alloc);
> -                 grub_free (origpath);
> -                 return err;
> +                 err =3D get_root (data, key, tree, type);
> +                 if (err)
> +                    {
> +                      grub_free (direl);
> +                      grub_free (path_alloc);
> +                      grub_free (origpath);
> +                      return err;
> +                    }
>                 }
>             }
>           continue;
> @@ -2256,6 +2450,20 @@ grub_btrfs_read (grub_file_t file, char *buf,
> grub_size_t len)
>                                  data->tree, file->offset, buf, len);
>  }
>
> +static char *
> +btrfs_unparse_uuid(struct grub_btrfs_data *data)
> +{
> +  return  grub_xasprintf ("%04x%04x-%04x-%04x-%04x-%04x%04x%04x",
> +                         grub_be_to_cpu16 (data->sblock.uuid[0]),
> +                         grub_be_to_cpu16 (data->sblock.uuid[1]),
> +                         grub_be_to_cpu16 (data->sblock.uuid[2]),
> +                         grub_be_to_cpu16 (data->sblock.uuid[3]),
> +                         grub_be_to_cpu16 (data->sblock.uuid[4]),
> +                         grub_be_to_cpu16 (data->sblock.uuid[5]),
> +                         grub_be_to_cpu16 (data->sblock.uuid[6]),
> +                         grub_be_to_cpu16 (data->sblock.uuid[7]));
> +}
> +
>  static grub_err_t
>  grub_btrfs_uuid (grub_device_t device, char **uuid)
>  {
> @@ -2267,15 +2475,7 @@ grub_btrfs_uuid (grub_device_t device, char **uuid=
)
>    if (!data)
>      return grub_errno;
>
> -  *uuid =3D grub_xasprintf ("%04x%04x-%04x-%04x-%04x-%04x%04x%04x",
> -                         grub_be_to_cpu16 (data->sblock.uuid[0]),
> -                         grub_be_to_cpu16 (data->sblock.uuid[1]),
> -                         grub_be_to_cpu16 (data->sblock.uuid[2]),
> -                         grub_be_to_cpu16 (data->sblock.uuid[3]),
> -                         grub_be_to_cpu16 (data->sblock.uuid[4]),
> -                         grub_be_to_cpu16 (data->sblock.uuid[5]),
> -                         grub_be_to_cpu16 (data->sblock.uuid[6]),
> -                         grub_be_to_cpu16 (data->sblock.uuid[7]));
> +  *uuid =3D btrfs_unparse_uuid(data);
>
>    grub_btrfs_unmount (data);
>
> @@ -2396,6 +2596,242 @@ grub_btrfs_embed (grub_device_t device
> __attribute__ ((unused)),
>  }
>  #endif
>
> +static grub_err_t
> +grub_cmd_btrfs_info (grub_command_t cmd __attribute__ ((unused)), int
> argc,
> +                    char **argv)
> +{
> +  grub_device_t dev;
> +  char *devname;
> +  struct grub_btrfs_data *data;
> +  char *uuid;
> +
> +  if (argc < 1)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name required");
> +
> +  devname =3D grub_file_get_device_name(argv[0]);
> +
> +  if (!devname)
> +    return grub_errno;
> +
> +  dev =3D grub_device_open (devname);
> +  grub_free (devname);
> +  if (!dev)
> +    return grub_errno;
> +
> +  data =3D grub_btrfs_mount (dev);
> +  if (!data)
> +    {
> +      grub_device_close(dev);
> +      return grub_error (GRUB_ERR_BAD_ARGUMENT, "failed to open fs");
> +    }
> +
> +  if (data->sblock.label)
> +    grub_printf("Label: '%s' ", data->sblock.label);
> +  else
> +    grub_printf("Label: none ");
> +
> +  uuid =3D btrfs_unparse_uuid(data);
> +
> +  grub_printf(" uuid: %s\n\tTotal devices %" PRIuGRUB_UINT64_T
> +              " FS bytes used %" PRIuGRUB_UINT64_T "\n",
> +             uuid, grub_cpu_to_le64(data->sblock.num_devices),
> +             grub_cpu_to_le64(data->sblock.bytes_used));
> +
> +  grub_btrfs_unmount (data);
> +
> +  return 0;
> +}
> +
> +static grub_err_t
> +get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tree,
> +            grub_uint64_t objectid, grub_uint64_t offset,
> +            grub_uint64_t *fs_root)
> +{
> +  grub_err_t err;
> +  struct grub_btrfs_key key_in =3D {
> +    .object_id =3D objectid,
> +    .type =3D GRUB_BTRFS_ROOT_ITEM_KEY,
> +    .offset =3D offset,
> +  }, key_out;
> +  struct grub_btrfs_leaf_descriptor desc;
> +  grub_disk_addr_t elemaddr;
> +  grub_size_t elemsize;
> +  struct grub_btrfs_root_item ri;
> +
> +  err =3D lower_bound(data, &key_in, &key_out, tree,
> +                    &elemaddr, &elemsize, &desc, 0);
> +
> +  if (err)
> +    return err;
> +
> +  if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_ITEM || elemaddr =3D=
=3D 0)
> +    return grub_error(GRUB_ERR_FILE_NOT_FOUND,
> +                    N_("can't find fs root for subvol
> %"PRIuGRUB_UINT64_T"\n"),
> +                    key_in.object_id);
> +
> +  err =3D grub_btrfs_read_logical (data, elemaddr, &ri, sizeof (ri), 0);
> +  if (err)
> +    return err;
> +
> +  *fs_root =3D ri.tree;
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> +static const struct grub_arg_option options[] =3D {
> +  {"output", 'o', 0, N_("Output to a variable instead of the console."),
> +   N_("VARNAME"), ARG_TYPE_STRING},
> +  {"path-only", 'p', 0, N_("Show only the path of the subvolume."), 0, 0=
},
> +  {"id-only", 'i', 0, N_("Show only the id of the subvolume."), 0, 0},
> +  {0, 0, 0, 0, 0, 0}
> +};
> +
> +static grub_err_t
> +grub_cmd_btrfs_list_subvols (struct grub_extcmd_context *ctxt,
> +                            int argc, char **argv)
> +{
> +  struct grub_btrfs_data *data;
> +  grub_device_t dev;
> +  char *devname;
> +  grub_uint64_t tree;
> +  struct grub_btrfs_key key_in =3D {
> +    .object_id =3D grub_cpu_to_le64_compile_time
> (GRUB_BTRFS_FS_TREE_OBJECTID),
> +    .type =3D GRUB_BTRFS_ROOT_REF_KEY,
> +    .offset =3D 0,
> +  }, key_out;
> +  struct grub_btrfs_leaf_descriptor desc;
> +  grub_disk_addr_t elemaddr;
> +  grub_uint64_t fs_root =3D 0;
> +  grub_size_t elemsize;
> +  grub_size_t allocated =3D 0;
> +  int r =3D 0;
> +  grub_err_t err;
> +  char *buf =3D NULL;
> +  int print =3D 1;
> +  int path_only =3D ctxt->state[1].set;
> +  int num_only =3D ctxt->state[2].set;
> +  char *varname =3D NULL;
> +  char *output =3D NULL;
> +
> +  if (ctxt->state[0].set) {
> +    varname =3D ctxt->state[0].arg;
> +    print =3D 0;
> +  }
> +
> +  if (argc < 1)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name required");
> +
> +  devname =3D grub_file_get_device_name(argv[0]);
> +  if (!devname)
> +    return grub_errno;
> +
> +  dev =3D grub_device_open (devname);
> +  grub_free (devname);
> +  if (!dev)
> +    return grub_errno;
> +
> +  data =3D grub_btrfs_mount(dev);
> +  if (!data)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "could not open device");
> +
> +  tree =3D data->sblock.root_tree;
> +  err =3D get_fs_root(data, tree, grub_cpu_to_le64_compile_time
> (GRUB_BTRFS_FS_TREE_OBJECTID),
> +                    0, &fs_root);
> +  if (err)
> +    goto out;
> +
> +  err =3D lower_bound(data, &key_in, &key_out, tree,
> +                    &elemaddr, &elemsize, &desc, 0);
> +
> +  if (err)
> +    {
> +      grub_btrfs_unmount(data);
> +      return err;
> +    }
> +
> +  if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_REF || elemaddr =3D=3D=
 0)
> +    {
> +      r =3D next(data, &desc, &elemaddr, &elemsize, &key_out);
> +    }
> +
> +  if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_REF) {
> +    err =3D GRUB_ERR_FILE_NOT_FOUND;
> +    grub_error(GRUB_ERR_FILE_NOT_FOUND, N_("can't find root refs"));
> +    goto out;
> +  }
> +
> +  do
> +    {
> +      struct grub_btrfs_root_ref *ref;
> +      char *p =3D NULL;
> +
> +      if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_REF)
> +        {
> +          r =3D 0;
> +          break;
> +        }
> +
> +      if (elemsize > allocated)
> +        {
> +          grub_free(buf);
> +          allocated =3D 2 * elemsize;
> +          buf =3D grub_malloc(allocated + 1);
> +          if (!buf)
> +            {
> +              r =3D -grub_errno;
> +              break;
> +            }
> +        }
> +      ref =3D (struct grub_btrfs_root_ref *)buf;
> +
> +      err =3D grub_btrfs_read_logical(data, elemaddr, buf, elemsize, 0);
> +      if (err)
> +        {
> +          r =3D -err;
> +          break;
> +        }
> +        buf[elemsize] =3D 0;
> +
> +      find_pathname(data, ref->dirid, fs_root, ref->name, &p);
> +
> +      if (print)
> +        {
> +          if (num_only)
> +            grub_printf("ID %"PRIuGRUB_UINT64_T"\n", key_out.offset);
> +          else if (path_only)
> +            grub_printf("%s\n", p);
> +          else
> +            grub_printf("ID %"PRIuGRUB_UINT64_T" path %s\n",
> key_out.offset, p);
> +        } else {
> +          char *old =3D output;
> +          if (num_only)
> +            output =3D grub_xasprintf("%s%"PRIuGRUB_UINT64_T"\n",
> +                                    old ?: "", key_out.offset);
> +          else if (path_only)
> +            output =3D grub_xasprintf("%s%s\n", old ?: "", p);
> +          else
> +            output =3D grub_xasprintf("%sID %"PRIuGRUB_UINT64_T" path %s=
\n",
> +                                    old ?: "", key_out.offset, p);
> +
> +          if (old)
> +            grub_free(old);
> +        }
> +
> +      r =3D next(data, &desc, &elemaddr, &elemsize, &key_out);
> +  } while(r > 0);
> +
> +  if (output)
> +    grub_env_set(varname, output);
> +
> +out:
> +  free_iterator(&desc);
> +  grub_btrfs_unmount(data);
> +
> +  grub_device_close (dev);
> +
> +  return 0;
> +}
> +
>  static struct grub_fs grub_btrfs_fs =3D {
>    .name =3D "btrfs",
>    .fs_dir =3D grub_btrfs_dir,
> @@ -2411,12 +2847,88 @@ static struct grub_fs grub_btrfs_fs =3D {
>  #endif
>  };
>
> +static grub_command_t cmd_info;
> +static grub_extcmd_t cmd_list_subvols;
> +
> +static char *
> +subvolid_set_env (struct grub_env_var *var __attribute__ ((unused)),
> +                  const char *val)
> +{
> +  unsigned long long result =3D 0;
> +
> +  grub_errno =3D GRUB_ERR_NONE;
> +  if (*val)
> +    {
> +      result =3D grub_strtoull(val, NULL, 10);
> +      if (grub_errno)
> +        return NULL;
> +    }
> +
> +  grub_free (btrfs_default_subvol);
> +  btrfs_default_subvol =3D NULL;
> +  btrfs_default_subvolid =3D result;
> +  return grub_strdup(val);
> +}
> +
> +static const char *
> +subvolid_get_env (struct grub_env_var *var __attribute__ ((unused)),
> +                  const char *val __attribute__ ((unused)))
> +{
> +  if (btrfs_default_subvol)
> +    return grub_xasprintf("subvol:%s", btrfs_default_subvol);
> +  else if (btrfs_default_subvolid)
> +    return grub_xasprintf("%"PRIuGRUB_UINT64_T, btrfs_default_subvolid);
> +  else
> +    return "";
> +}
> +
> +static char *
> +subvol_set_env (struct grub_env_var *var __attribute__ ((unused)),
> +                const char *val)
> +{
> +  grub_free (btrfs_default_subvol);
> +  btrfs_default_subvol =3D grub_strdup (val);
> +  btrfs_default_subvolid =3D 0;
> +  return grub_strdup(val);
> +}
> +
> +static const char *
> +subvol_get_env (struct grub_env_var *var __attribute__ ((unused)),
> +                const char *val __attribute__ ((unused)))
> +{
> +  if (btrfs_default_subvol)
> +    return btrfs_default_subvol;
> +  else if (btrfs_default_subvolid)
> +    return grub_xasprintf("subvolid:%" PRIuGRUB_UINT64_T,
> +                          btrfs_default_subvolid);
> +  else
> +    return "";
> +}
> +
>  GRUB_MOD_INIT (btrfs)
>  {
>    grub_fs_register (&grub_btrfs_fs);
> +  cmd_info =3D grub_register_command("btrfs-info", grub_cmd_btrfs_info,
> +                                  "DEVICE",
> +                                  "Print BtrFS info about DEVICE.");
> +  cmd_list_subvols =3D grub_register_extcmd("btrfs-list-subvols",
> +                                        grub_cmd_btrfs_list_subvols, 0,
> +                                        "[-p|-n] [-o var] DEVICE",
> +                                        "Print list of BtrFS subvolumes
> on "
> +                                        "DEVICE.", options);
> +  grub_register_variable_hook ("btrfs_subvol", subvol_get_env,
> +                               subvol_set_env);
> +  grub_register_variable_hook ("btrfs_subvolid", subvolid_get_env,
> +                               subvolid_set_env);
>  }
>
>  GRUB_MOD_FINI (btrfs)
>  {
> +  grub_register_variable_hook ("btrfs_subvol", NULL, NULL);
> +  grub_register_variable_hook ("btrfs_subvolid", NULL, NULL);
> +  grub_unregister_command (cmd_info);
> +  grub_unregister_extcmd (cmd_list_subvols);
>    grub_fs_unregister (&grub_btrfs_fs);
>  }
> +
> +// vim: si et sw=3D2:
> diff --git a/include/grub/btrfs.h b/include/grub/btrfs.h
> index 9d93fb6c1..234ad9767 100644
> --- a/include/grub/btrfs.h
> +++ b/include/grub/btrfs.h
> @@ -29,6 +29,7 @@ enum
>      GRUB_BTRFS_ITEM_TYPE_ROOT_ITEM =3D 0x84,
>      GRUB_BTRFS_ITEM_TYPE_ROOT_BACKREF =3D 0x90,
>      GRUB_BTRFS_ITEM_TYPE_DEVICE =3D 0xd8,
> +    GRUB_BTRFS_ITEM_TYPE_ROOT_REF =3D 0x9c,
>      GRUB_BTRFS_ITEM_TYPE_CHUNK =3D 0xe4
>    };
>
> --
> 2.46.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000000abe520624c3c869
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le lun. 14 oct. 2024, 20:10, Leo Sandoval &lt;<a href=
=3D"mailto:lsandova@redhat.com">lsandova@redhat.com</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">From: Jeff Mahoney &lt;<a href=
=3D"mailto:jeffm@suse.com" target=3D"_blank" rel=3D"noreferrer">jeffm@suse.=
com</a>&gt;<br>
<br>
This patch adds the ability to specify a different root on a btrfs<br>
filesystem too boot from other than the default one.<br></blockquote></div>=
</div><div dir=3D"auto">Does it make available some files that are currentl=
 y unavailable? Do you have an example?</div><div dir=3D"auto"><div class=
=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
btrfs-list-snapshots &lt;dev&gt; will list the subvolumes available on the<=
br>
filesystem.<br>
<br>
set btrfs_subvol=3D&lt;path&gt; and set btrfs_subvolid=3D&lt;subvolid&gt; w=
ill specify<br>
which subvolume to use and any pathnames provided with either of those<br>
variables set will start using that root. If the subvolume or subvolume id<=
br>
doesn&#39;t exist, then an error case will result.<br>
<br>
It is possible to boot into a separate GRUB instance by exporting the<br>
variable and loading the config file from the subvolume.<br>
<br>
Signed-off-by: Jeff Mahoney &lt;<a href=3D"mailto:jeffm@suse.com" target=3D=
"_blank" rel=3D"noreferrer">jeffm@suse.com</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/btrfs.c | 554 +++++++++++++++++++++++++++++++++++++++++-=
-<br>
=C2=A0include/grub/btrfs.h |=C2=A0 =C2=A01 +<br>
=C2=A02 files changed, 534 insertions(+), 21 deletions(-)<br>
<br>
diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c<br>
index ba0c58352..f14fe9c1b 100644<br>
--- a/grub-core/fs/btrfs.c<br>
+++ b/grub-core/fs/btrfs.c<br>
@@ -38,6 +38,9 @@<br>
=C2=A0#include &lt;zstd.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
=C2=A0#include &lt;grub/btrfs.h&gt;<br>
+#include &lt;grub/command.h&gt;<br>
+#include &lt;grub/env.h&gt;<br>
+#include &lt;grub/extcmd.h&gt;<br>
=C2=A0#include &lt;grub/crypto.h&gt;<br>
=C2=A0#include &lt;grub/diskfilter.h&gt;<br>
=C2=A0#include &lt;grub/safemath.h&gt;<br>
@@ -79,9 +82,11 @@ struct grub_btrfs_superblock<br>
=C2=A0 =C2=A0grub_uint64_t generation;<br>
=C2=A0 =C2=A0grub_uint64_t root_tree;<br>
=C2=A0 =C2=A0grub_uint64_t chunk_tree;<br>
-=C2=A0 grub_uint8_t dummy2[0x20];<br>
+=C2=A0 grub_uint8_t dummy2[0x18];<br>
+=C2=A0 grub_uint64_t bytes_used;<br>
=C2=A0 =C2=A0grub_uint64_t root_dir_objectid;<br>
-=C2=A0 grub_uint8_t dummy3[0x41];<br>
+=C2=A0 grub_uint64_t num_devices;<br>
+=C2=A0 grub_uint8_t dummy3[0x39];<br>
=C2=A0 =C2=A0struct grub_btrfs_device this_device;<br>
=C2=A0 =C2=A0char label[0x100];<br>
=C2=A0 =C2=A0grub_uint8_t dummy4[0x100];<br>
@@ -121,6 +126,7 @@ struct grub_btrfs_data<br>
=C2=A0 =C2=A0grub_uint64_t exttree;<br>
=C2=A0 =C2=A0grub_size_t extsize;<br>
=C2=A0 =C2=A0struct grub_btrfs_extent_data *extent;<br>
+=C2=A0 grub_uint64_t fs_tree;<br>
=C2=A0};<br>
<br>
=C2=A0struct grub_btrfs_chunk_item<br>
@@ -191,6 +197,14 @@ struct grub_btrfs_leaf_descriptor<br>
=C2=A0 =C2=A0} *data;<br>
=C2=A0};<br>
<br>
+struct grub_btrfs_root_ref<br>
+{<br>
+=C2=A0 grub_uint64_t dirid;<br>
+=C2=A0 grub_uint64_t sequence;<br>
+=C2=A0 grub_uint16_t name_len;<br>
+=C2=A0 const char name[0];<br>
+} __attribute__ ((packed));<br>
+<br>
=C2=A0struct grub_btrfs_time<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_int64_t sec;<br>
@@ -236,6 +250,14 @@ struct grub_btrfs_extent_data<br>
<br>
=C2=A0#define GRUB_BTRFS_OBJECT_ID_CHUNK 0x100<br>
<br>
+#define GRUB_BTRFS_ROOT_TREE_OBJECTID 1ULL<br>
+#define GRUB_BTRFS_FS_TREE_OBJECTID 5ULL<br>
+#define GRUB_BTRFS_ROOT_REF_KEY=C2=A0 =C2=A0 =C2=A0156<br>
+#define GRUB_BTRFS_ROOT_ITEM_KEY=C2=A0 =C2=A0 =C2=A0132<br>
+<br>
+static grub_uint64_t btrfs_default_subvolid =3D 0;<br>
+static char *btrfs_default_subvol =3D NULL;<br>
+<br>
=C2=A0static grub_disk_addr_t superblock_sectors[] =3D { 64 * 2, 64 * 1024 =
* 2,<br>
=C2=A0 =C2=A0256 * 1048576 * 2, 1048576ULL * 1048576ULL * 2<br>
=C2=A0};<br>
@@ -1252,6 +1274,62 @@ grub_btrfs_read_logical (struct grub_btrfs_data *dat=
a, grub_disk_addr_t addr,<br>
=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
=C2=A0}<br>
<br>
+static grub_err_t<br>
+get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tree,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t objectid, grub_uin=
t64_t offset,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t *fs_root);<br>
+<br>
+static grub_err_t<br>
+lookup_root_by_id(struct grub_btrfs_data *data, grub_uint64_t id)<br>
+{<br>
+=C2=A0 grub_err_t err;<br>
+=C2=A0 grub_uint64_t tree;<br>
+<br>
+=C2=A0 err =3D get_fs_root(data, data-&gt;sblock.root_tree, id, -1, &amp;t=
ree);<br>
+=C2=A0 if (!err)<br>
+=C2=A0 =C2=A0 data-&gt;fs_tree =3D tree;<br>
+=C2=A0 return err;<br>
+}<br>
+<br>
+static grub_err_t<br>
+find_path (struct grub_btrfs_data *data,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *path, struct grub_btrfs_key=
 *key,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t *tree, grub_uint8_t *type=
);<br>
+<br>
+static grub_err_t<br>
+lookup_root_by_name(struct grub_btrfs_data *data, const char *path)<br>
+{<br>
+=C2=A0 grub_err_t err;<br>
+=C2=A0 grub_uint64_t tree =3D 0;<br>
+=C2=A0 grub_uint8_t type;<br>
+=C2=A0 struct grub_btrfs_key key;<br>
+<br>
+=C2=A0 err =3D find_path (data, path, &amp;key, &amp;tree, &amp;type);<br>
+=C2=A0 if (err)<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_error(GRUB_ERR_FILE_NOT_FOUND, &quot;coul=
dn&#39;t locate %s\n&quot;, path);<br>
+<br>
+=C2=A0 if (key.object_id !=3D grub_cpu_to_le64_compile_time (GRUB_BTRFS_OB=
JECT_ID_CHUNK) || tree =3D=3D 0)<br>
+=C2=A0 =C2=A0 return grub_error(GRUB_ERR_BAD_FILE_TYPE, &quot;%s: not a su=
bvolume\n&quot;, path);<br>
+<br>
+=C2=A0 data-&gt;fs_tree =3D tree;<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_err_t<br>
+btrfs_handle_subvol(struct grub_btrfs_data *data __attribute__ ((unused)))=
<br>
+{<br>
+=C2=A0 if (btrfs_default_subvol)<br>
+=C2=A0 =C2=A0 return lookup_root_by_name(data, btrfs_default_subvol);<br>
+<br>
+=C2=A0 if (btrfs_default_subvolid)<br>
+=C2=A0 =C2=A0 return lookup_root_by_id(data, btrfs_default_subvolid);<br>
+<br>
+=C2=A0 data-&gt;fs_tree =3D 0;<br>
+<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+<br>
=C2=A0static struct grub_btrfs_data *<br>
=C2=A0grub_btrfs_mount (grub_device_t dev)<br>
=C2=A0{<br>
@@ -1287,6 +1365,13 @@ grub_btrfs_mount (grub_device_t dev)<br>
=C2=A0 =C2=A0data-&gt;devices_attached[0].dev =3D dev;<br>
=C2=A0 =C2=A0data-&gt;devices_attached[0].id =3D data-&gt;sblock.this_devic=
e.device_id;<br>
<br>
+=C2=A0 err =3D btrfs_handle_subvol (data);<br>
+=C2=A0 if (err)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (data);<br>
+=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0return data;<br>
=C2=A0}<br>
<br>
@@ -1784,6 +1869,91 @@ get_root (struct grub_btrfs_data *data, struct grub_=
btrfs_key *key,<br>
=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
=C2=A0}<br>
<br>
+static grub_err_t<br>
+find_pathname(struct grub_btrfs_data *data, grub_uint64_t objectid,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t fs_root, co=
nst char *name, char **pathname)<br>
+{<br>
+=C2=A0 grub_err_t err;<br>
+=C2=A0 struct grub_btrfs_key key =3D {<br>
+=C2=A0 =C2=A0 .object_id =3D objectid,<br>
+=C2=A0 =C2=A0 .type =3D GRUB_BTRFS_ITEM_TYPE_INODE_REF,<br>
+=C2=A0 =C2=A0 .offset =3D 0,<br>
+=C2=A0 };<br>
+=C2=A0 struct grub_btrfs_key key_out;<br>
+=C2=A0 struct grub_btrfs_leaf_descriptor desc;<br>
+=C2=A0 char *p =3D grub_strdup (name);<br>
+=C2=A0 grub_disk_addr_t elemaddr;<br>
+=C2=A0 grub_size_t elemsize;<br>
+=C2=A0 grub_size_t alloc =3D grub_strlen(name) + 1;<br>
+<br>
+=C2=A0 err =3D lower_bound(data, &amp;key, &amp;key_out, fs_root,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp=
;elemaddr, &amp;elemsize, &amp;desc, 0);<br>
+=C2=A0 if (err)<br>
+=C2=A0 =C2=A0 return grub_error(err, &quot;lower_bound caught %d\n&quot;, =
err);<br>
+<br>
+=C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF)<br>
+=C2=A0 =C2=A0 next(data, &amp;desc, &amp;elemaddr, &amp;elemsize, &amp;key=
_out);<br>
+<br>
+=C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_error(GRUB_ERR_FILE_NOT_FOUND,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &quot;Can&#39;t find inode ref for {%&quot;PRIuGRUB_UINT64_T<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &quot;, %u, %&quot;PRIuGRUB_UINT64_T&quot;} %&quot;PRIuGRUB_UINT=
64_T<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &quot;/%&quot;PRIuGRUB_SIZE&quot;\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 key_out.object_id, key_out.type,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 key_out.offset, elemaddr, elemsize);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+<br>
+=C2=A0 while (key_out.type =3D=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF &amp;&amp=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0key_out.object_id !=3D key_out.offset) {=
<br>
+=C2=A0 =C2=A0 struct grub_btrfs_inode_ref *inode_ref;<br>
+=C2=A0 =C2=A0 char *new;<br>
+<br>
+=C2=A0 =C2=A0 inode_ref =3D grub_malloc(elemsize + 1);<br>
+=C2=A0 =C2=A0 if (!inode_ref)<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_error(GRUB_ERR_OUT_OF_MEMORY,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &quot;couldn&#39;t allocate memory for inode_ref (%&quot;PRIuGRU=
B_SIZE&quot;)\n&quot;, elemsize);<br>
+<br>
+=C2=A0 =C2=A0 err =3D grub_btrfs_read_logical(data, elemaddr, inode_ref, e=
lemsize, 0);<br>
+=C2=A0 =C2=A0 if (err)<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_error(err, &quot;read_logical caught %d\n=
&quot;, err);<br>
+<br>
+=C2=A0 =C2=A0 alloc +=3D grub_le_to_cpu16 (inode_ref-&gt;n) + 2;<br>
+=C2=A0 =C2=A0 new =3D grub_malloc(alloc);<br>
+=C2=A0 =C2=A0 if (!new)<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_error(GRUB_ERR_OUT_OF_MEMORY,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &quot;couldn&#39;t allocate memory for name (%&quot;PRIuGRUB_SIZ=
E&quot;)\n&quot;, alloc);<br>
+<br>
+=C2=A0 =C2=A0 grub_memcpy(new, inode_ref-&gt;name, grub_le_to_cpu16 (inode=
_ref-&gt;n));<br>
+=C2=A0 =C2=A0 if (p)<br>
+=C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 new[grub_le_to_cpu16 (inode_ref-&gt;n)] =3D &#=
39;/&#39;;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_strcpy (new + grub_le_to_cpu16 (inode_ref=
-&gt;n) + 1, p);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free(p);<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 new[grub_le_to_cpu16 (inode_ref-&gt;n)] =3D 0;<br>
+=C2=A0 =C2=A0 grub_free(inode_ref);<br>
+<br>
+=C2=A0 =C2=A0 p =3D new;<br>
+<br>
+=C2=A0 =C2=A0 key.object_id =3D key_out.offset;<br>
+<br>
+=C2=A0 =C2=A0 err =3D lower_bound(data, &amp;key, &amp;key_out, fs_root, &=
amp;elemaddr,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &amp;elemsize, &amp;desc, 0);<br>
+=C2=A0 =C2=A0 if (err)<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_error(err, &quot;lower_bound caught %d\n&=
quot;, err);<br>
+<br>
+=C2=A0 =C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF)<br>
+=C2=A0 =C2=A0 =C2=A0 next(data, &amp;desc, &amp;elemaddr, &amp;elemsize, &=
amp;key_out);<br>
+<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 *pathname =3D p;<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
=C2=A0static grub_err_t<br>
=C2=A0find_path (struct grub_btrfs_data *data,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *path, struct grub_btrf=
s_key *key,<br>
@@ -1802,14 +1972,26 @@ find_path (struct grub_btrfs_data *data,<br>
=C2=A0 =C2=A0char *origpath =3D NULL;<br>
=C2=A0 =C2=A0unsigned symlinks_max =3D 32;<br>
<br>
-=C2=A0 err =3D get_root (data, key, tree, type);<br>
-=C2=A0 if (err)<br>
-=C2=A0 =C2=A0 return err;<br>
-<br>
=C2=A0 =C2=A0origpath =3D grub_strdup (path);<br>
=C2=A0 =C2=A0if (!origpath)<br>
=C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
<br>
+=C2=A0 if (data-&gt;fs_tree)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 *type =3D GRUB_BTRFS_DIR_ITEM_TYPE_DIRECTORY;<br>
+=C2=A0 =C2=A0 =C2=A0 *tree =3D data-&gt;fs_tree;<br>
+=C2=A0 =C2=A0 =C2=A0 /* This is a tree root, so everything starts at objec=
tid 256 */<br>
+=C2=A0 =C2=A0 =C2=A0 key-&gt;object_id =3D grub_cpu_to_le64_compile_time (=
GRUB_BTRFS_OBJECT_ID_CHUNK);<br>
+=C2=A0 =C2=A0 =C2=A0 key-&gt;type =3D GRUB_BTRFS_ITEM_TYPE_DIR_ITEM;<br>
+=C2=A0 =C2=A0 =C2=A0 key-&gt;offset =3D 0;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D get_root (data, key, tree, type);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0while (1)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0while (path[0] =3D=3D &#39;/&#39;)<br>
@@ -1982,13 +2164,25 @@ find_path (struct grub_btrfs_data *data,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 path =3D path_alloc =3D tmp;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (path[0] =3D=3D &#39;/&#39;)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D get_root (data, ke=
y, tree, type);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (data-&gt;fs_tree)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*type =3D GR=
UB_BTRFS_DIR_ITEM_TYPE_DIRECTORY;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*tree =3D da=
ta-&gt;fs_tree;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* This is a=
 tree root, so everything starts at objectid 256 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0key-&gt;obje=
ct_id =3D grub_cpu_to_le64_compile_time (GRUB_BTRFS_OBJECT_ID_CHUNK);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0key-&gt;type=
 =3D GRUB_BTRFS_ITEM_TYPE_DIR_ITEM;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0key-&gt;offs=
et =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (d=
irel);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (p=
ath_alloc);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (o=
rigpath);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D get_=
root (data, key, tree, type);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 grub_free (direl);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 grub_free (path_alloc);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 grub_free (origpath);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 return err;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
@@ -2256,6 +2450,20 @@ grub_btrfs_read (grub_file_t file, char *buf, grub_s=
ize_t len)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0data-&gt;tree, file-&gt;offset=
, buf, len);<br>
=C2=A0}<br>
<br>
+static char *<br>
+btrfs_unparse_uuid(struct grub_btrfs_data *data)<br>
+{<br>
+=C2=A0 return=C2=A0 grub_xasprintf (&quot;%04x%04x-%04x-%04x-%04x-%04x%04x=
%04x&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[0]),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[1]),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[2]),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[3]),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[4]),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[5]),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[6]),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[7]));<br>
+}<br>
+<br>
=C2=A0static grub_err_t<br>
=C2=A0grub_btrfs_uuid (grub_device_t device, char **uuid)<br>
=C2=A0{<br>
@@ -2267,15 +2475,7 @@ grub_btrfs_uuid (grub_device_t device, char **uuid)<=
br>
=C2=A0 =C2=A0if (!data)<br>
=C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
<br>
-=C2=A0 *uuid =3D grub_xasprintf (&quot;%04x%04x-%04x-%04x-%04x-%04x%04x%04=
x&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[0]),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[1]),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[2]),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[3]),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[4]),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[5]),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[6]),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[7]));<br>
+=C2=A0 *uuid =3D btrfs_unparse_uuid(data);<br>
<br>
=C2=A0 =C2=A0grub_btrfs_unmount (data);<br>
<br>
@@ -2396,6 +2596,242 @@ grub_btrfs_embed (grub_device_t device __attribute_=
_ ((unused)),<br>
=C2=A0}<br>
=C2=A0#endif<br>
<br>
+static grub_err_t<br>
+grub_cmd_btrfs_info (grub_command_t cmd __attribute__ ((unused)), int argc=
,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 char=
 **argv)<br>
+{<br>
+=C2=A0 grub_device_t dev;<br>
+=C2=A0 char *devname;<br>
+=C2=A0 struct grub_btrfs_data *data;<br>
+=C2=A0 char *uuid;<br>
+<br>
+=C2=A0 if (argc &lt; 1)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;device name =
required&quot;);<br>
+<br>
+=C2=A0 devname =3D grub_file_get_device_name(argv[0]);<br>
+<br>
+=C2=A0 if (!devname)<br>
+=C2=A0 =C2=A0 return grub_errno;<br>
+<br>
+=C2=A0 dev =3D grub_device_open (devname);<br>
+=C2=A0 grub_free (devname);<br>
+=C2=A0 if (!dev)<br>
+=C2=A0 =C2=A0 return grub_errno;<br>
+<br>
+=C2=A0 data =3D grub_btrfs_mount (dev);<br>
+=C2=A0 if (!data)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_device_close(dev);<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;faile=
d to open fs&quot;);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (data-&gt;sblock.label)<br>
+=C2=A0 =C2=A0 grub_printf(&quot;Label: &#39;%s&#39; &quot;, data-&gt;sbloc=
k.label);<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 grub_printf(&quot;Label: none &quot;);<br>
+<br>
+=C2=A0 uuid =3D btrfs_unparse_uuid(data);<br>
+<br>
+=C2=A0 grub_printf(&quot; uuid: %s\n\tTotal devices %&quot; PRIuGRUB_UINT6=
4_T<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot; FS bytes used %&qu=
ot; PRIuGRUB_UINT64_T &quot;\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0uuid, grub_cpu_to_le64(dat=
a-&gt;sblock.num_devices),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_cpu_to_le64(data-&gt;=
sblock.bytes_used));<br>
+<br>
+=C2=A0 grub_btrfs_unmount (data);<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static grub_err_t<br>
+get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tree,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t objectid, grub_uin=
t64_t offset,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t *fs_root)<br>
+{<br>
+=C2=A0 grub_err_t err;<br>
+=C2=A0 struct grub_btrfs_key key_in =3D {<br>
+=C2=A0 =C2=A0 .object_id =3D objectid,<br>
+=C2=A0 =C2=A0 .type =3D GRUB_BTRFS_ROOT_ITEM_KEY,<br>
+=C2=A0 =C2=A0 .offset =3D offset,<br>
+=C2=A0 }, key_out;<br>
+=C2=A0 struct grub_btrfs_leaf_descriptor desc;<br>
+=C2=A0 grub_disk_addr_t elemaddr;<br>
+=C2=A0 grub_size_t elemsize;<br>
+=C2=A0 struct grub_btrfs_root_item ri;<br>
+<br>
+=C2=A0 err =3D lower_bound(data, &amp;key_in, &amp;key_out, tree,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp=
;elemaddr, &amp;elemsize, &amp;desc, 0);<br>
+<br>
+=C2=A0 if (err)<br>
+=C2=A0 =C2=A0 return err;<br>
+<br>
+=C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_ITEM || elemaddr =
=3D=3D 0)<br>
+=C2=A0 =C2=A0 return grub_error(GRUB_ERR_FILE_NOT_FOUND,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&=
quot;can&#39;t find fs root for subvol %&quot;PRIuGRUB_UINT64_T&quot;\n&quo=
t;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 key_=
in.object_id);<br>
+<br>
+=C2=A0 err =3D grub_btrfs_read_logical (data, elemaddr, &amp;ri, sizeof (r=
i), 0);<br>
+=C2=A0 if (err)<br>
+=C2=A0 =C2=A0 return err;<br>
+<br>
+=C2=A0 *fs_root =3D ri.tree;<br>
+<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static const struct grub_arg_option options[] =3D {<br>
+=C2=A0 {&quot;output&quot;, &#39;o&#39;, 0, N_(&quot;Output to a variable =
instead of the console.&quot;),<br>
+=C2=A0 =C2=A0N_(&quot;VARNAME&quot;), ARG_TYPE_STRING},<br>
+=C2=A0 {&quot;path-only&quot;, &#39;p&#39;, 0, N_(&quot;Show only the path=
 of the subvolume.&quot;), 0, 0},<br>
+=C2=A0 {&quot;id-only&quot;, &#39;i&#39;, 0, N_(&quot;Show only the id of =
the subvolume.&quot;), 0, 0},<br>
+=C2=A0 {0, 0, 0, 0, 0, 0}<br>
+};<br>
+<br>
+static grub_err_t<br>
+grub_cmd_btrfs_list_subvols (struct grub_extcmd_context *ctxt,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 int argc, char **argv)<br>
+{<br>
+=C2=A0 struct grub_btrfs_data *data;<br>
+=C2=A0 grub_device_t dev;<br>
+=C2=A0 char *devname;<br>
+=C2=A0 grub_uint64_t tree;<br>
+=C2=A0 struct grub_btrfs_key key_in =3D {<br>
+=C2=A0 =C2=A0 .object_id =3D grub_cpu_to_le64_compile_time (GRUB_BTRFS_FS_=
TREE_OBJECTID),<br>
+=C2=A0 =C2=A0 .type =3D GRUB_BTRFS_ROOT_REF_KEY,<br>
+=C2=A0 =C2=A0 .offset =3D 0,<br>
+=C2=A0 }, key_out;<br>
+=C2=A0 struct grub_btrfs_leaf_descriptor desc;<br>
+=C2=A0 grub_disk_addr_t elemaddr;<br>
+=C2=A0 grub_uint64_t fs_root =3D 0;<br>
+=C2=A0 grub_size_t elemsize;<br>
+=C2=A0 grub_size_t allocated =3D 0;<br>
+=C2=A0 int r =3D 0;<br>
+=C2=A0 grub_err_t err;<br>
+=C2=A0 char *buf =3D NULL;<br>
+=C2=A0 int print =3D 1;<br>
+=C2=A0 int path_only =3D ctxt-&gt;state[1].set;<br>
+=C2=A0 int num_only =3D ctxt-&gt;state[2].set;<br>
+=C2=A0 char *varname =3D NULL;<br>
+=C2=A0 char *output =3D NULL;<br>
+<br>
+=C2=A0 if (ctxt-&gt;state[0].set) {<br>
+=C2=A0 =C2=A0 varname =3D ctxt-&gt;state[0].arg;<br>
+=C2=A0 =C2=A0 print =3D 0;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 if (argc &lt; 1)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;device name =
required&quot;);<br>
+<br>
+=C2=A0 devname =3D grub_file_get_device_name(argv[0]);<br>
+=C2=A0 if (!devname)<br>
+=C2=A0 =C2=A0 return grub_errno;<br>
+<br>
+=C2=A0 dev =3D grub_device_open (devname);<br>
+=C2=A0 grub_free (devname);<br>
+=C2=A0 if (!dev)<br>
+=C2=A0 =C2=A0 return grub_errno;<br>
+<br>
+=C2=A0 data =3D grub_btrfs_mount(dev);<br>
+=C2=A0 if (!data)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;could not op=
en device&quot;);<br>
+<br>
+=C2=A0 tree =3D data-&gt;sblock.root_tree;<br>
+=C2=A0 err =3D get_fs_root(data, tree, grub_cpu_to_le64_compile_time (GRUB=
_BTRFS_FS_TREE_OBJECTID),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0, &=
amp;fs_root);<br>
+=C2=A0 if (err)<br>
+=C2=A0 =C2=A0 goto out;<br>
+<br>
+=C2=A0 err =3D lower_bound(data, &amp;key_in, &amp;key_out, tree,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp=
;elemaddr, &amp;elemsize, &amp;desc, 0);<br>
+<br>
+=C2=A0 if (err)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_btrfs_unmount(data);<br>
+=C2=A0 =C2=A0 =C2=A0 return err;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_REF || elemaddr =3D=
=3D 0)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 r =3D next(data, &amp;desc, &amp;elemaddr, &amp;elems=
ize, &amp;key_out);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_REF) {<br>
+=C2=A0 =C2=A0 err =3D GRUB_ERR_FILE_NOT_FOUND;<br>
+=C2=A0 =C2=A0 grub_error(GRUB_ERR_FILE_NOT_FOUND, N_(&quot;can&#39;t find =
root refs&quot;));<br>
+=C2=A0 =C2=A0 goto out;<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 do<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 struct grub_btrfs_root_ref *ref;<br>
+=C2=A0 =C2=A0 =C2=A0 char *p =3D NULL;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_REF)<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (elemsize &gt; allocated)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free(buf);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 allocated =3D 2 * elemsize;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buf =3D grub_malloc(allocated + 1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!buf)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D -grub_errno;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 ref =3D (struct grub_btrfs_root_ref *)buf;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_btrfs_read_logical(data, elemaddr, buf, =
elemsize, 0);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D -err;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 buf[elemsize] =3D 0;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 find_pathname(data, ref-&gt;dirid, fs_root, ref-&gt;n=
ame, &amp;p);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (print)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (num_only)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf(&quot;ID %&quot;PRIu=
GRUB_UINT64_T&quot;\n&quot;, key_out.offset);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else if (path_only)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf(&quot;%s\n&quot;, p)=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf(&quot;ID %&quot;PRIu=
GRUB_UINT64_T&quot; path %s\n&quot;, key_out.offset, p);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 } else {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 char *old =3D output;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (num_only)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 output =3D grub_xasprintf(&quot;=
%s%&quot;PRIuGRUB_UINT64_T&quot;\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 old ?: &quot;&quot;, k=
ey_out.offset);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else if (path_only)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 output =3D grub_xasprintf(&quot;=
%s%s\n&quot;, old ?: &quot;&quot;, p);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 output =3D grub_xasprintf(&quot;=
%sID %&quot;PRIuGRUB_UINT64_T&quot; path %s\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 old ?: &quot;&quot;, k=
ey_out.offset, p);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (old)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free(old);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 r =3D next(data, &amp;desc, &amp;elemaddr, &amp;elems=
ize, &amp;key_out);<br>
+=C2=A0 } while(r &gt; 0);<br>
+<br>
+=C2=A0 if (output)<br>
+=C2=A0 =C2=A0 grub_env_set(varname, output);<br>
+<br>
+out:<br>
+=C2=A0 free_iterator(&amp;desc);<br>
+=C2=A0 grub_btrfs_unmount(data);<br>
+<br>
+=C2=A0 grub_device_close (dev);<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
=C2=A0static struct grub_fs grub_btrfs_fs =3D {<br>
=C2=A0 =C2=A0.name =3D &quot;btrfs&quot;,<br>
=C2=A0 =C2=A0.fs_dir =3D grub_btrfs_dir,<br>
@@ -2411,12 +2847,88 @@ static struct grub_fs grub_btrfs_fs =3D {<br>
=C2=A0#endif<br>
=C2=A0};<br>
<br>
+static grub_command_t cmd_info;<br>
+static grub_extcmd_t cmd_list_subvols;<br>
+<br>
+static char *<br>
+subvolid_set_env (struct grub_env_var *var __attribute__ ((unused)),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char =
*val)<br>
+{<br>
+=C2=A0 unsigned long long result =3D 0;<br>
+<br>
+=C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
+=C2=A0 if (*val)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 result =3D grub_strtoull(val, NULL, 10);<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_errno)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_free (btrfs_default_subvol);<br>
+=C2=A0 btrfs_default_subvol =3D NULL;<br>
+=C2=A0 btrfs_default_subvolid =3D result;<br>
+=C2=A0 return grub_strdup(val);<br>
+}<br>
+<br>
+static const char *<br>
+subvolid_get_env (struct grub_env_var *var __attribute__ ((unused)),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char =
*val __attribute__ ((unused)))<br>
+{<br>
+=C2=A0 if (btrfs_default_subvol)<br>
+=C2=A0 =C2=A0 return grub_xasprintf(&quot;subvol:%s&quot;, btrfs_default_s=
ubvol);<br>
+=C2=A0 else if (btrfs_default_subvolid)<br>
+=C2=A0 =C2=A0 return grub_xasprintf(&quot;%&quot;PRIuGRUB_UINT64_T, btrfs_=
default_subvolid);<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 return &quot;&quot;;<br>
+}<br>
+<br>
+static char *<br>
+subvol_set_env (struct grub_env_var *var __attribute__ ((unused)),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *val)<b=
r>
+{<br>
+=C2=A0 grub_free (btrfs_default_subvol);<br>
+=C2=A0 btrfs_default_subvol =3D grub_strdup (val);<br>
+=C2=A0 btrfs_default_subvolid =3D 0;<br>
+=C2=A0 return grub_strdup(val);<br>
+}<br>
+<br>
+static const char *<br>
+subvol_get_env (struct grub_env_var *var __attribute__ ((unused)),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *val __=
attribute__ ((unused)))<br>
+{<br>
+=C2=A0 if (btrfs_default_subvol)<br>
+=C2=A0 =C2=A0 return btrfs_default_subvol;<br>
+=C2=A0 else if (btrfs_default_subvolid)<br>
+=C2=A0 =C2=A0 return grub_xasprintf(&quot;subvolid:%&quot; PRIuGRUB_UINT64=
_T,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 btrfs_default_subvolid);<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 return &quot;&quot;;<br>
+}<br>
+<br>
=C2=A0GRUB_MOD_INIT (btrfs)<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_fs_register (&amp;grub_btrfs_fs);<br>
+=C2=A0 cmd_info =3D grub_register_command(&quot;btrfs-info&quot;, grub_cmd=
_btrfs_info,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;DEVICE&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Print BtrFS info about =
DEVICE.&quot;);<br>
+=C2=A0 cmd_list_subvols =3D grub_register_extcmd(&quot;btrfs-list-subvols&=
quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_cmd=
_btrfs_list_subvols, 0,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;[-=
p|-n] [-o var] DEVICE&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Pr=
int list of BtrFS subvolumes on &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;DE=
VICE.&quot;, options);<br>
+=C2=A0 grub_register_variable_hook (&quot;btrfs_subvol&quot;, subvol_get_e=
nv,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0subvol_set_env);<br>
+=C2=A0 grub_register_variable_hook (&quot;btrfs_subvolid&quot;, subvolid_g=
et_env,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0subvolid_set_env);<br>
=C2=A0}<br>
<br>
=C2=A0GRUB_MOD_FINI (btrfs)<br>
=C2=A0{<br>
+=C2=A0 grub_register_variable_hook (&quot;btrfs_subvol&quot;, NULL, NULL);=
<br>
+=C2=A0 grub_register_variable_hook (&quot;btrfs_subvolid&quot;, NULL, NULL=
);<br>
+=C2=A0 grub_unregister_command (cmd_info);<br>
+=C2=A0 grub_unregister_extcmd (cmd_list_subvols);<br>
=C2=A0 =C2=A0grub_fs_unregister (&amp;grub_btrfs_fs);<br>
=C2=A0}<br>
+<br>
+// vim: si et sw=3D2:<br>
diff --git a/include/grub/btrfs.h b/include/grub/btrfs.h<br>
index 9d93fb6c1..234ad9767 100644<br>
--- a/include/grub/btrfs.h<br>
+++ b/include/grub/btrfs.h<br>
@@ -29,6 +29,7 @@ enum<br>
=C2=A0 =C2=A0 =C2=A0GRUB_BTRFS_ITEM_TYPE_ROOT_ITEM =3D 0x84,<br>
=C2=A0 =C2=A0 =C2=A0GRUB_BTRFS_ITEM_TYPE_ROOT_BACKREF =3D 0x90,<br>
=C2=A0 =C2=A0 =C2=A0GRUB_BTRFS_ITEM_TYPE_DEVICE =3D 0xd8,<br>
+=C2=A0 =C2=A0 GRUB_BTRFS_ITEM_TYPE_ROOT_REF =3D 0x9c,<br>
=C2=A0 =C2=A0 =C2=A0GRUB_BTRFS_ITEM_TYPE_CHUNK =3D 0xe4<br>
=C2=A0 =C2=A0};<br>
<br>
-- <br>
2.46.2<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000000abe520624c3c869--


--===============6573355080902333459==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6573355080902333459==--

