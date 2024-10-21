Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 43C33D0E6C9
	for <grub-devel@archiver.kernel.org>; Mon, 21 Oct 2024 08:29:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t2nmt-000617-CW; Mon, 21 Oct 2024 04:29:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t2nmq-0005xL-7r
 for grub-devel@gnu.org; Mon, 21 Oct 2024 04:29:12 -0400
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t2nml-0004j7-85
 for grub-devel@gnu.org; Mon, 21 Oct 2024 04:29:12 -0400
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2fb4fa17044so41658461fa.3
 for <grub-devel@gnu.org>; Mon, 21 Oct 2024 01:29:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729499345; x=1730104145; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=OMjtLVKXlJpool5PKlX8LJyzhA76hMwwxbu9EER+3jI=;
 b=g8QkWUIIJi4NrxvMU8I65PtSuIL+xFKoZjl/7Xx2T14vYKAwD2PrUigu/a4GeoQ4Qv
 DN+TOz4HUPsTiSXfSkzbZszD3eTCg0ZBTU4NKkiFuqPnuu/gXTMvDtdZhZetKydcvKum
 SUD2P3q70zLcWmXM7nCzZeS43F6XjjHpDbCYI96+jlJDKnQ3aYIN+aBq+XVJRgx8pf3q
 rKK0MUU0pogl42l7mOKaI91po/2XR+T6wfQtghdK8l6TIOacPKRQ0hygFV259fTMX8W2
 /V5peZiJ6K9TWqvXVUDbo1Wc36QLNQuT7NFOLsC6ct8GbyL4bocwVUirWIjk/Qk63+WO
 j9Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729499345; x=1730104145;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=OMjtLVKXlJpool5PKlX8LJyzhA76hMwwxbu9EER+3jI=;
 b=Waj2BQwOhSAx7BUUIgFZvSxRhASvdaVCSLb1/a0DX581hpMtAgc35062JiDlm0HJTw
 y3F4F/wc9OYYC9rJISctVMBxJrntA7j+Wftqh2m38/P9SfjTSEjtNje2y4Kjt1G+EzWr
 hu13Z0E+R4JF2QdNzhqix5ddJjuL9sqFUxXWXkEapziXEpdvyaUQvYwSEbInhjDo05cA
 HB8VKDeroJ3JUIKTWLxmLFoDw+hs6BlP8HiM7uurXdCWLYHwURk1sGummDIRDGGlcerj
 ONjbs7B3Wd3U/ItrfWXCp+4TSPKTgQNdYyWhzr/BNzLBZwGRyF8BLTJmkvgtxzFKCEd8
 XLhw==
X-Gm-Message-State: AOJu0YwuF3rGbcDtepPB/q0vw2aoIwdMRuSWKC8SVyX8XACqDOAH95ne
 5LAO+CRgeabZ1GK1kNl3q0xwRC0gGTdga9sliSV+1wR8WDaq5vg+j9uR2t9I1HgW3eb0aCB1/AR
 XK1D1DBlJQiUZ14AwLlTMCyYCW5nM72Kw
X-Google-Smtp-Source: AGHT+IGNXBcc5v8LQWKryrjf0onoHBrUyRnX8HP+5aTKHWC8RCscyGfUYm/vYPbGJVgY8LmLb1/GbC5qWmv4rtewgeg=
X-Received: by 2002:a2e:be9f:0:b0:2ef:243b:6dce with SMTP id
 38308e7fff4ca-2fb82e9f13emr40049461fa.10.1729499344132; Mon, 21 Oct 2024
 01:29:04 -0700 (PDT)
MIME-Version: 1.0
References: <20241014170815.419662-1-lsandova@redhat.com>
 <20241014170815.419662-7-lsandova@redhat.com>
 <CAEaD8JP3qateZVK-gnRGGnfBd0vgoXmE7deo_dsro_58oofnNw@mail.gmail.com>
 <mynl6fpwmuynnpedvux3leh4n6kbfloh2xgqzfu4qlztsqepyf@i7kecgocma4r>
In-Reply-To: <mynl6fpwmuynnpedvux3leh4n6kbfloh2xgqzfu4qlztsqepyf@i7kecgocma4r>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 21 Oct 2024 11:28:51 +0300
Message-ID: <CAEaD8JMiyEHcp52E=zoohnDxdhTdFJeo8qmucL8rv8Nd0hOOnA@mail.gmail.com>
Subject: Re: [PATCH v3 22/29] btrfs: Add ability to boot from subvolumes
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::235;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x235.google.com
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
Content-Type: multipart/mixed; boundary="===============6927292456594220127=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6927292456594220127==
Content-Type: multipart/alternative; boundary="0000000000000be3f40624f872d1"

--0000000000000be3f40624f872d1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 21 oct. 2024, 06:49, Michael Chang via Grub-devel <
grub-devel@gnu.org> a =C3=A9crit :

> On Fri, Oct 18, 2024 at 08:39:01PM GMT, Vladimir 'phcoder' Serbinenko
> wrote:
> > Le lun. 14 oct. 2024, 20:10, Leo Sandoval <lsandova@redhat.com> a =C3=
=A9crit
> :
> >
> > > From: Jeff Mahoney <jeffm@suse.com>
> > >
> > > This patch adds the ability to specify a different root on a btrfs
> > > filesystem too boot from other than the default one.
> > >
> > Does it make available some files that are currentl y unavailable? Do y=
ou
> > have an example?
>
> Say, if we want to boot snapshot "foo" via it's grub.cfg, the config can
> be written as:
>
>   menuentry "boot snapshot foo" {
>     saved_subvol=3D$btrfs_subvol
>     btrfs_subvol=3Dfoo
>     configfile /boot/grub/grub.cfg
>     btrfs_subvol=3D$saved_subvol
>   }
>
> In combination with relative path, the grub.cfg executed from foo
> snapshot is also set to use files from foo snapshots explicitly. rather
> than default or other sources.
>
It's not the question I asked

>
> Thanks,
> Michael
>
> >
> > >
> > > btrfs-list-snapshots <dev> will list the subvolumes available on the
> > > filesystem.
> > >
> > > set btrfs_subvol=3D<path> and set btrfs_subvolid=3D<subvolid> will sp=
ecify
> > > which subvolume to use and any pathnames provided with either of thos=
e
> > > variables set will start using that root. If the subvolume or
> subvolume id
> > > doesn't exist, then an error case will result.
> > >
> > > It is possible to boot into a separate GRUB instance by exporting the
> > > variable and loading the config file from the subvolume.
> > >
> > > Signed-off-by: Jeff Mahoney <jeffm@suse.com>
> > > ---
> > >  grub-core/fs/btrfs.c | 554 +++++++++++++++++++++++++++++++++++++++++=
--
> > >  include/grub/btrfs.h |   1 +
> > >  2 files changed, 534 insertions(+), 21 deletions(-)
> > >
> > > diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
> > > index ba0c58352..f14fe9c1b 100644
> > > --- a/grub-core/fs/btrfs.c
> > > +++ b/grub-core/fs/btrfs.c
> > > @@ -38,6 +38,9 @@
> > >  #include <zstd.h>
> > >  #include <grub/i18n.h>
> > >  #include <grub/btrfs.h>
> > > +#include <grub/command.h>
> > > +#include <grub/env.h>
> > > +#include <grub/extcmd.h>
> > >  #include <grub/crypto.h>
> > >  #include <grub/diskfilter.h>
> > >  #include <grub/safemath.h>
> > > @@ -79,9 +82,11 @@ struct grub_btrfs_superblock
> > >    grub_uint64_t generation;
> > >    grub_uint64_t root_tree;
> > >    grub_uint64_t chunk_tree;
> > > -  grub_uint8_t dummy2[0x20];
> > > +  grub_uint8_t dummy2[0x18];
> > > +  grub_uint64_t bytes_used;
> > >    grub_uint64_t root_dir_objectid;
> > > -  grub_uint8_t dummy3[0x41];
> > > +  grub_uint64_t num_devices;
> > > +  grub_uint8_t dummy3[0x39];
> > >    struct grub_btrfs_device this_device;
> > >    char label[0x100];
> > >    grub_uint8_t dummy4[0x100];
> > > @@ -121,6 +126,7 @@ struct grub_btrfs_data
> > >    grub_uint64_t exttree;
> > >    grub_size_t extsize;
> > >    struct grub_btrfs_extent_data *extent;
> > > +  grub_uint64_t fs_tree;
> > >  };
> > >
> > >  struct grub_btrfs_chunk_item
> > > @@ -191,6 +197,14 @@ struct grub_btrfs_leaf_descriptor
> > >    } *data;
> > >  };
> > >
> > > +struct grub_btrfs_root_ref
> > > +{
> > > +  grub_uint64_t dirid;
> > > +  grub_uint64_t sequence;
> > > +  grub_uint16_t name_len;
> > > +  const char name[0];
> > > +} __attribute__ ((packed));
> > > +
> > >  struct grub_btrfs_time
> > >  {
> > >    grub_int64_t sec;
> > > @@ -236,6 +250,14 @@ struct grub_btrfs_extent_data
> > >
> > >  #define GRUB_BTRFS_OBJECT_ID_CHUNK 0x100
> > >
> > > +#define GRUB_BTRFS_ROOT_TREE_OBJECTID 1ULL
> > > +#define GRUB_BTRFS_FS_TREE_OBJECTID 5ULL
> > > +#define GRUB_BTRFS_ROOT_REF_KEY     156
> > > +#define GRUB_BTRFS_ROOT_ITEM_KEY     132
> > > +
> > > +static grub_uint64_t btrfs_default_subvolid =3D 0;
> > > +static char *btrfs_default_subvol =3D NULL;
> > > +
> > >  static grub_disk_addr_t superblock_sectors[] =3D { 64 * 2, 64 * 1024=
 *
> 2,
> > >    256 * 1048576 * 2, 1048576ULL * 1048576ULL * 2
> > >  };
> > > @@ -1252,6 +1274,62 @@ grub_btrfs_read_logical (struct grub_btrfs_dat=
a
> > > *data, grub_disk_addr_t addr,
> > >    return GRUB_ERR_NONE;
> > >  }
> > >
> > > +static grub_err_t
> > > +get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tree,
> > > +            grub_uint64_t objectid, grub_uint64_t offset,
> > > +            grub_uint64_t *fs_root);
> > > +
> > > +static grub_err_t
> > > +lookup_root_by_id(struct grub_btrfs_data *data, grub_uint64_t id)
> > > +{
> > > +  grub_err_t err;
> > > +  grub_uint64_t tree;
> > > +
> > > +  err =3D get_fs_root(data, data->sblock.root_tree, id, -1, &tree);
> > > +  if (!err)
> > > +    data->fs_tree =3D tree;
> > > +  return err;
> > > +}
> > > +
> > > +static grub_err_t
> > > +find_path (struct grub_btrfs_data *data,
> > > +          const char *path, struct grub_btrfs_key *key,
> > > +          grub_uint64_t *tree, grub_uint8_t *type);
> > > +
> > > +static grub_err_t
> > > +lookup_root_by_name(struct grub_btrfs_data *data, const char *path)
> > > +{
> > > +  grub_err_t err;
> > > +  grub_uint64_t tree =3D 0;
> > > +  grub_uint8_t type;
> > > +  struct grub_btrfs_key key;
> > > +
> > > +  err =3D find_path (data, path, &key, &tree, &type);
> > > +  if (err)
> > > +      return grub_error(GRUB_ERR_FILE_NOT_FOUND, "couldn't locate
> %s\n",
> > > path);
> > > +
> > > +  if (key.object_id !=3D grub_cpu_to_le64_compile_time
> > > (GRUB_BTRFS_OBJECT_ID_CHUNK) || tree =3D=3D 0)
> > > +    return grub_error(GRUB_ERR_BAD_FILE_TYPE, "%s: not a subvolume\n=
",
> > > path);
> > > +
> > > +  data->fs_tree =3D tree;
> > > +  return GRUB_ERR_NONE;
> > > +}
> > > +
> > > +static grub_err_t
> > > +btrfs_handle_subvol(struct grub_btrfs_data *data __attribute__
> ((unused)))
> > > +{
> > > +  if (btrfs_default_subvol)
> > > +    return lookup_root_by_name(data, btrfs_default_subvol);
> > > +
> > > +  if (btrfs_default_subvolid)
> > > +    return lookup_root_by_id(data, btrfs_default_subvolid);
> > > +
> > > +  data->fs_tree =3D 0;
> > > +
> > > +  return GRUB_ERR_NONE;
> > > +}
> > > +
> > > +
> > >  static struct grub_btrfs_data *
> > >  grub_btrfs_mount (grub_device_t dev)
> > >  {
> > > @@ -1287,6 +1365,13 @@ grub_btrfs_mount (grub_device_t dev)
> > >    data->devices_attached[0].dev =3D dev;
> > >    data->devices_attached[0].id =3D data->sblock.this_device.device_i=
d;
> > >
> > > +  err =3D btrfs_handle_subvol (data);
> > > +  if (err)
> > > +    {
> > > +      grub_free (data);
> > > +      return NULL;
> > > +    }
> > > +
> > >    return data;
> > >  }
> > >
> > > @@ -1784,6 +1869,91 @@ get_root (struct grub_btrfs_data *data, struct
> > > grub_btrfs_key *key,
> > >    return GRUB_ERR_NONE;
> > >  }
> > >
> > > +static grub_err_t
> > > +find_pathname(struct grub_btrfs_data *data, grub_uint64_t objectid,
> > > +              grub_uint64_t fs_root, const char *name, char
> **pathname)
> > > +{
> > > +  grub_err_t err;
> > > +  struct grub_btrfs_key key =3D {
> > > +    .object_id =3D objectid,
> > > +    .type =3D GRUB_BTRFS_ITEM_TYPE_INODE_REF,
> > > +    .offset =3D 0,
> > > +  };
> > > +  struct grub_btrfs_key key_out;
> > > +  struct grub_btrfs_leaf_descriptor desc;
> > > +  char *p =3D grub_strdup (name);
> > > +  grub_disk_addr_t elemaddr;
> > > +  grub_size_t elemsize;
> > > +  grub_size_t alloc =3D grub_strlen(name) + 1;
> > > +
> > > +  err =3D lower_bound(data, &key, &key_out, fs_root,
> > > +                    &elemaddr, &elemsize, &desc, 0);
> > > +  if (err)
> > > +    return grub_error(err, "lower_bound caught %d\n", err);
> > > +
> > > +  if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF)
> > > +    next(data, &desc, &elemaddr, &elemsize, &key_out);
> > > +
> > > +  if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF)
> > > +    {
> > > +      return grub_error(GRUB_ERR_FILE_NOT_FOUND,
> > > +                        "Can't find inode ref for {%"PRIuGRUB_UINT64=
_T
> > > +                        ", %u, %"PRIuGRUB_UINT64_T"}
> %"PRIuGRUB_UINT64_T
> > > +                        "/%"PRIuGRUB_SIZE"\n",
> > > +                        key_out.object_id, key_out.type,
> > > +                        key_out.offset, elemaddr, elemsize);
> > > +    }
> > > +
> > > +
> > > +  while (key_out.type =3D=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF &&
> > > +         key_out.object_id !=3D key_out.offset) {
> > > +    struct grub_btrfs_inode_ref *inode_ref;
> > > +    char *new;
> > > +
> > > +    inode_ref =3D grub_malloc(elemsize + 1);
> > > +    if (!inode_ref)
> > > +      return grub_error(GRUB_ERR_OUT_OF_MEMORY,
> > > +                        "couldn't allocate memory for inode_ref
> > > (%"PRIuGRUB_SIZE")\n", elemsize);
> > > +
> > > +    err =3D grub_btrfs_read_logical(data, elemaddr, inode_ref,
> elemsize, 0);
> > > +    if (err)
> > > +      return grub_error(err, "read_logical caught %d\n", err);
> > > +
> > > +    alloc +=3D grub_le_to_cpu16 (inode_ref->n) + 2;
> > > +    new =3D grub_malloc(alloc);
> > > +    if (!new)
> > > +      return grub_error(GRUB_ERR_OUT_OF_MEMORY,
> > > +                        "couldn't allocate memory for name
> > > (%"PRIuGRUB_SIZE")\n", alloc);
> > > +
> > > +    grub_memcpy(new, inode_ref->name, grub_le_to_cpu16
> (inode_ref->n));
> > > +    if (p)
> > > +      {
> > > +        new[grub_le_to_cpu16 (inode_ref->n)] =3D '/';
> > > +        grub_strcpy (new + grub_le_to_cpu16 (inode_ref->n) + 1, p);
> > > +        grub_free(p);
> > > +      }
> > > +    else
> > > +      new[grub_le_to_cpu16 (inode_ref->n)] =3D 0;
> > > +    grub_free(inode_ref);
> > > +
> > > +    p =3D new;
> > > +
> > > +    key.object_id =3D key_out.offset;
> > > +
> > > +    err =3D lower_bound(data, &key, &key_out, fs_root, &elemaddr,
> > > +                      &elemsize, &desc, 0);
> > > +    if (err)
> > > +      return grub_error(err, "lower_bound caught %d\n", err);
> > > +
> > > +    if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF)
> > > +      next(data, &desc, &elemaddr, &elemsize, &key_out);
> > > +
> > > +  }
> > > +
> > > +  *pathname =3D p;
> > > +  return 0;
> > > +}
> > > +
> > >  static grub_err_t
> > >  find_path (struct grub_btrfs_data *data,
> > >            const char *path, struct grub_btrfs_key *key,
> > > @@ -1802,14 +1972,26 @@ find_path (struct grub_btrfs_data *data,
> > >    char *origpath =3D NULL;
> > >    unsigned symlinks_max =3D 32;
> > >
> > > -  err =3D get_root (data, key, tree, type);
> > > -  if (err)
> > > -    return err;
> > > -
> > >    origpath =3D grub_strdup (path);
> > >    if (!origpath)
> > >      return grub_errno;
> > >
> > > +  if (data->fs_tree)
> > > +    {
> > > +      *type =3D GRUB_BTRFS_DIR_ITEM_TYPE_DIRECTORY;
> > > +      *tree =3D data->fs_tree;
> > > +      /* This is a tree root, so everything starts at objectid 256 *=
/
> > > +      key->object_id =3D grub_cpu_to_le64_compile_time
> > > (GRUB_BTRFS_OBJECT_ID_CHUNK);
> > > +      key->type =3D GRUB_BTRFS_ITEM_TYPE_DIR_ITEM;
> > > +      key->offset =3D 0;
> > > +    }
> > > +  else
> > > +    {
> > > +      err =3D get_root (data, key, tree, type);
> > > +      if (err)
> > > +       return err;
> > > +    }
> > > +
> > >    while (1)
> > >      {
> > >        while (path[0] =3D=3D '/')
> > > @@ -1982,13 +2164,25 @@ find_path (struct grub_btrfs_data *data,
> > >           path =3D path_alloc =3D tmp;
> > >           if (path[0] =3D=3D '/')
> > >             {
> > > -             err =3D get_root (data, key, tree, type);
> > > -             if (err)
> > > +             if (data->fs_tree)
> > > +               {
> > > +                 *type =3D GRUB_BTRFS_DIR_ITEM_TYPE_DIRECTORY;
> > > +                 *tree =3D data->fs_tree;
> > > +                 /* This is a tree root, so everything starts at
> objectid
> > > 256 */
> > > +                 key->object_id =3D grub_cpu_to_le64_compile_time
> > > (GRUB_BTRFS_OBJECT_ID_CHUNK);
> > > +                 key->type =3D GRUB_BTRFS_ITEM_TYPE_DIR_ITEM;
> > > +                 key->offset =3D 0;
> > > +               }
> > > +             else
> > >                 {
> > > -                 grub_free (direl);
> > > -                 grub_free (path_alloc);
> > > -                 grub_free (origpath);
> > > -                 return err;
> > > +                 err =3D get_root (data, key, tree, type);
> > > +                 if (err)
> > > +                    {
> > > +                      grub_free (direl);
> > > +                      grub_free (path_alloc);
> > > +                      grub_free (origpath);
> > > +                      return err;
> > > +                    }
> > >                 }
> > >             }
> > >           continue;
> > > @@ -2256,6 +2450,20 @@ grub_btrfs_read (grub_file_t file, char *buf,
> > > grub_size_t len)
> > >                                  data->tree, file->offset, buf, len);
> > >  }
> > >
> > > +static char *
> > > +btrfs_unparse_uuid(struct grub_btrfs_data *data)
> > > +{
> > > +  return  grub_xasprintf ("%04x%04x-%04x-%04x-%04x-%04x%04x%04x",
> > > +                         grub_be_to_cpu16 (data->sblock.uuid[0]),
> > > +                         grub_be_to_cpu16 (data->sblock.uuid[1]),
> > > +                         grub_be_to_cpu16 (data->sblock.uuid[2]),
> > > +                         grub_be_to_cpu16 (data->sblock.uuid[3]),
> > > +                         grub_be_to_cpu16 (data->sblock.uuid[4]),
> > > +                         grub_be_to_cpu16 (data->sblock.uuid[5]),
> > > +                         grub_be_to_cpu16 (data->sblock.uuid[6]),
> > > +                         grub_be_to_cpu16 (data->sblock.uuid[7]));
> > > +}
> > > +
> > >  static grub_err_t
> > >  grub_btrfs_uuid (grub_device_t device, char **uuid)
> > >  {
> > > @@ -2267,15 +2475,7 @@ grub_btrfs_uuid (grub_device_t device, char
> **uuid)
> > >    if (!data)
> > >      return grub_errno;
> > >
> > > -  *uuid =3D grub_xasprintf ("%04x%04x-%04x-%04x-%04x-%04x%04x%04x",
> > > -                         grub_be_to_cpu16 (data->sblock.uuid[0]),
> > > -                         grub_be_to_cpu16 (data->sblock.uuid[1]),
> > > -                         grub_be_to_cpu16 (data->sblock.uuid[2]),
> > > -                         grub_be_to_cpu16 (data->sblock.uuid[3]),
> > > -                         grub_be_to_cpu16 (data->sblock.uuid[4]),
> > > -                         grub_be_to_cpu16 (data->sblock.uuid[5]),
> > > -                         grub_be_to_cpu16 (data->sblock.uuid[6]),
> > > -                         grub_be_to_cpu16 (data->sblock.uuid[7]));
> > > +  *uuid =3D btrfs_unparse_uuid(data);
> > >
> > >    grub_btrfs_unmount (data);
> > >
> > > @@ -2396,6 +2596,242 @@ grub_btrfs_embed (grub_device_t device
> > > __attribute__ ((unused)),
> > >  }
> > >  #endif
> > >
> > > +static grub_err_t
> > > +grub_cmd_btrfs_info (grub_command_t cmd __attribute__ ((unused)), in=
t
> > > argc,
> > > +                    char **argv)
> > > +{
> > > +  grub_device_t dev;
> > > +  char *devname;
> > > +  struct grub_btrfs_data *data;
> > > +  char *uuid;
> > > +
> > > +  if (argc < 1)
> > > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name required"=
);
> > > +
> > > +  devname =3D grub_file_get_device_name(argv[0]);
> > > +
> > > +  if (!devname)
> > > +    return grub_errno;
> > > +
> > > +  dev =3D grub_device_open (devname);
> > > +  grub_free (devname);
> > > +  if (!dev)
> > > +    return grub_errno;
> > > +
> > > +  data =3D grub_btrfs_mount (dev);
> > > +  if (!data)
> > > +    {
> > > +      grub_device_close(dev);
> > > +      return grub_error (GRUB_ERR_BAD_ARGUMENT, "failed to open fs")=
;
> > > +    }
> > > +
> > > +  if (data->sblock.label)
> > > +    grub_printf("Label: '%s' ", data->sblock.label);
> > > +  else
> > > +    grub_printf("Label: none ");
> > > +
> > > +  uuid =3D btrfs_unparse_uuid(data);
> > > +
> > > +  grub_printf(" uuid: %s\n\tTotal devices %" PRIuGRUB_UINT64_T
> > > +              " FS bytes used %" PRIuGRUB_UINT64_T "\n",
> > > +             uuid, grub_cpu_to_le64(data->sblock.num_devices),
> > > +             grub_cpu_to_le64(data->sblock.bytes_used));
> > > +
> > > +  grub_btrfs_unmount (data);
> > > +
> > > +  return 0;
> > > +}
> > > +
> > > +static grub_err_t
> > > +get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tree,
> > > +            grub_uint64_t objectid, grub_uint64_t offset,
> > > +            grub_uint64_t *fs_root)
> > > +{
> > > +  grub_err_t err;
> > > +  struct grub_btrfs_key key_in =3D {
> > > +    .object_id =3D objectid,
> > > +    .type =3D GRUB_BTRFS_ROOT_ITEM_KEY,
> > > +    .offset =3D offset,
> > > +  }, key_out;
> > > +  struct grub_btrfs_leaf_descriptor desc;
> > > +  grub_disk_addr_t elemaddr;
> > > +  grub_size_t elemsize;
> > > +  struct grub_btrfs_root_item ri;
> > > +
> > > +  err =3D lower_bound(data, &key_in, &key_out, tree,
> > > +                    &elemaddr, &elemsize, &desc, 0);
> > > +
> > > +  if (err)
> > > +    return err;
> > > +
> > > +  if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_ITEM || elemaddr =
=3D=3D 0)
> > > +    return grub_error(GRUB_ERR_FILE_NOT_FOUND,
> > > +                    N_("can't find fs root for subvol
> > > %"PRIuGRUB_UINT64_T"\n"),
> > > +                    key_in.object_id);
> > > +
> > > +  err =3D grub_btrfs_read_logical (data, elemaddr, &ri, sizeof (ri),=
 0);
> > > +  if (err)
> > > +    return err;
> > > +
> > > +  *fs_root =3D ri.tree;
> > > +
> > > +  return GRUB_ERR_NONE;
> > > +}
> > > +
> > > +static const struct grub_arg_option options[] =3D {
> > > +  {"output", 'o', 0, N_("Output to a variable instead of the
> console."),
> > > +   N_("VARNAME"), ARG_TYPE_STRING},
> > > +  {"path-only", 'p', 0, N_("Show only the path of the subvolume."),
> 0, 0},
> > > +  {"id-only", 'i', 0, N_("Show only the id of the subvolume."), 0, 0=
},
> > > +  {0, 0, 0, 0, 0, 0}
> > > +};
> > > +
> > > +static grub_err_t
> > > +grub_cmd_btrfs_list_subvols (struct grub_extcmd_context *ctxt,
> > > +                            int argc, char **argv)
> > > +{
> > > +  struct grub_btrfs_data *data;
> > > +  grub_device_t dev;
> > > +  char *devname;
> > > +  grub_uint64_t tree;
> > > +  struct grub_btrfs_key key_in =3D {
> > > +    .object_id =3D grub_cpu_to_le64_compile_time
> > > (GRUB_BTRFS_FS_TREE_OBJECTID),
> > > +    .type =3D GRUB_BTRFS_ROOT_REF_KEY,
> > > +    .offset =3D 0,
> > > +  }, key_out;
> > > +  struct grub_btrfs_leaf_descriptor desc;
> > > +  grub_disk_addr_t elemaddr;
> > > +  grub_uint64_t fs_root =3D 0;
> > > +  grub_size_t elemsize;
> > > +  grub_size_t allocated =3D 0;
> > > +  int r =3D 0;
> > > +  grub_err_t err;
> > > +  char *buf =3D NULL;
> > > +  int print =3D 1;
> > > +  int path_only =3D ctxt->state[1].set;
> > > +  int num_only =3D ctxt->state[2].set;
> > > +  char *varname =3D NULL;
> > > +  char *output =3D NULL;
> > > +
> > > +  if (ctxt->state[0].set) {
> > > +    varname =3D ctxt->state[0].arg;
> > > +    print =3D 0;
> > > +  }
> > > +
> > > +  if (argc < 1)
> > > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name required"=
);
> > > +
> > > +  devname =3D grub_file_get_device_name(argv[0]);
> > > +  if (!devname)
> > > +    return grub_errno;
> > > +
> > > +  dev =3D grub_device_open (devname);
> > > +  grub_free (devname);
> > > +  if (!dev)
> > > +    return grub_errno;
> > > +
> > > +  data =3D grub_btrfs_mount(dev);
> > > +  if (!data)
> > > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "could not open
> device");
> > > +
> > > +  tree =3D data->sblock.root_tree;
> > > +  err =3D get_fs_root(data, tree, grub_cpu_to_le64_compile_time
> > > (GRUB_BTRFS_FS_TREE_OBJECTID),
> > > +                    0, &fs_root);
> > > +  if (err)
> > > +    goto out;
> > > +
> > > +  err =3D lower_bound(data, &key_in, &key_out, tree,
> > > +                    &elemaddr, &elemsize, &desc, 0);
> > > +
> > > +  if (err)
> > > +    {
> > > +      grub_btrfs_unmount(data);
> > > +      return err;
> > > +    }
> > > +
> > > +  if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_REF || elemaddr =
=3D=3D 0)
> > > +    {
> > > +      r =3D next(data, &desc, &elemaddr, &elemsize, &key_out);
> > > +    }
> > > +
> > > +  if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_REF) {
> > > +    err =3D GRUB_ERR_FILE_NOT_FOUND;
> > > +    grub_error(GRUB_ERR_FILE_NOT_FOUND, N_("can't find root refs"));
> > > +    goto out;
> > > +  }
> > > +
> > > +  do
> > > +    {
> > > +      struct grub_btrfs_root_ref *ref;
> > > +      char *p =3D NULL;
> > > +
> > > +      if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_REF)
> > > +        {
> > > +          r =3D 0;
> > > +          break;
> > > +        }
> > > +
> > > +      if (elemsize > allocated)
> > > +        {
> > > +          grub_free(buf);
> > > +          allocated =3D 2 * elemsize;
> > > +          buf =3D grub_malloc(allocated + 1);
> > > +          if (!buf)
> > > +            {
> > > +              r =3D -grub_errno;
> > > +              break;
> > > +            }
> > > +        }
> > > +      ref =3D (struct grub_btrfs_root_ref *)buf;
> > > +
> > > +      err =3D grub_btrfs_read_logical(data, elemaddr, buf, elemsize,=
 0);
> > > +      if (err)
> > > +        {
> > > +          r =3D -err;
> > > +          break;
> > > +        }
> > > +        buf[elemsize] =3D 0;
> > > +
> > > +      find_pathname(data, ref->dirid, fs_root, ref->name, &p);
> > > +
> > > +      if (print)
> > > +        {
> > > +          if (num_only)
> > > +            grub_printf("ID %"PRIuGRUB_UINT64_T"\n", key_out.offset)=
;
> > > +          else if (path_only)
> > > +            grub_printf("%s\n", p);
> > > +          else
> > > +            grub_printf("ID %"PRIuGRUB_UINT64_T" path %s\n",
> > > key_out.offset, p);
> > > +        } else {
> > > +          char *old =3D output;
> > > +          if (num_only)
> > > +            output =3D grub_xasprintf("%s%"PRIuGRUB_UINT64_T"\n",
> > > +                                    old ?: "", key_out.offset);
> > > +          else if (path_only)
> > > +            output =3D grub_xasprintf("%s%s\n", old ?: "", p);
> > > +          else
> > > +            output =3D grub_xasprintf("%sID %"PRIuGRUB_UINT64_T" pat=
h
> %s\n",
> > > +                                    old ?: "", key_out.offset, p);
> > > +
> > > +          if (old)
> > > +            grub_free(old);
> > > +        }
> > > +
> > > +      r =3D next(data, &desc, &elemaddr, &elemsize, &key_out);
> > > +  } while(r > 0);
> > > +
> > > +  if (output)
> > > +    grub_env_set(varname, output);
> > > +
> > > +out:
> > > +  free_iterator(&desc);
> > > +  grub_btrfs_unmount(data);
> > > +
> > > +  grub_device_close (dev);
> > > +
> > > +  return 0;
> > > +}
> > > +
> > >  static struct grub_fs grub_btrfs_fs =3D {
> > >    .name =3D "btrfs",
> > >    .fs_dir =3D grub_btrfs_dir,
> > > @@ -2411,12 +2847,88 @@ static struct grub_fs grub_btrfs_fs =3D {
> > >  #endif
> > >  };
> > >
> > > +static grub_command_t cmd_info;
> > > +static grub_extcmd_t cmd_list_subvols;
> > > +
> > > +static char *
> > > +subvolid_set_env (struct grub_env_var *var __attribute__ ((unused)),
> > > +                  const char *val)
> > > +{
> > > +  unsigned long long result =3D 0;
> > > +
> > > +  grub_errno =3D GRUB_ERR_NONE;
> > > +  if (*val)
> > > +    {
> > > +      result =3D grub_strtoull(val, NULL, 10);
> > > +      if (grub_errno)
> > > +        return NULL;
> > > +    }
> > > +
> > > +  grub_free (btrfs_default_subvol);
> > > +  btrfs_default_subvol =3D NULL;
> > > +  btrfs_default_subvolid =3D result;
> > > +  return grub_strdup(val);
> > > +}
> > > +
> > > +static const char *
> > > +subvolid_get_env (struct grub_env_var *var __attribute__ ((unused)),
> > > +                  const char *val __attribute__ ((unused)))
> > > +{
> > > +  if (btrfs_default_subvol)
> > > +    return grub_xasprintf("subvol:%s", btrfs_default_subvol);
> > > +  else if (btrfs_default_subvolid)
> > > +    return grub_xasprintf("%"PRIuGRUB_UINT64_T,
> btrfs_default_subvolid);
> > > +  else
> > > +    return "";
> > > +}
> > > +
> > > +static char *
> > > +subvol_set_env (struct grub_env_var *var __attribute__ ((unused)),
> > > +                const char *val)
> > > +{
> > > +  grub_free (btrfs_default_subvol);
> > > +  btrfs_default_subvol =3D grub_strdup (val);
> > > +  btrfs_default_subvolid =3D 0;
> > > +  return grub_strdup(val);
> > > +}
> > > +
> > > +static const char *
> > > +subvol_get_env (struct grub_env_var *var __attribute__ ((unused)),
> > > +                const char *val __attribute__ ((unused)))
> > > +{
> > > +  if (btrfs_default_subvol)
> > > +    return btrfs_default_subvol;
> > > +  else if (btrfs_default_subvolid)
> > > +    return grub_xasprintf("subvolid:%" PRIuGRUB_UINT64_T,
> > > +                          btrfs_default_subvolid);
> > > +  else
> > > +    return "";
> > > +}
> > > +
> > >  GRUB_MOD_INIT (btrfs)
> > >  {
> > >    grub_fs_register (&grub_btrfs_fs);
> > > +  cmd_info =3D grub_register_command("btrfs-info", grub_cmd_btrfs_in=
fo,
> > > +                                  "DEVICE",
> > > +                                  "Print BtrFS info about DEVICE.");
> > > +  cmd_list_subvols =3D grub_register_extcmd("btrfs-list-subvols",
> > > +                                        grub_cmd_btrfs_list_subvols,
> 0,
> > > +                                        "[-p|-n] [-o var] DEVICE",
> > > +                                        "Print list of BtrFS
> subvolumes
> > > on "
> > > +                                        "DEVICE.", options);
> > > +  grub_register_variable_hook ("btrfs_subvol", subvol_get_env,
> > > +                               subvol_set_env);
> > > +  grub_register_variable_hook ("btrfs_subvolid", subvolid_get_env,
> > > +                               subvolid_set_env);
> > >  }
> > >
> > >  GRUB_MOD_FINI (btrfs)
> > >  {
> > > +  grub_register_variable_hook ("btrfs_subvol", NULL, NULL);
> > > +  grub_register_variable_hook ("btrfs_subvolid", NULL, NULL);
> > > +  grub_unregister_command (cmd_info);
> > > +  grub_unregister_extcmd (cmd_list_subvols);
> > >    grub_fs_unregister (&grub_btrfs_fs);
> > >  }
> > > +
> > > +// vim: si et sw=3D2:
> > > diff --git a/include/grub/btrfs.h b/include/grub/btrfs.h
> > > index 9d93fb6c1..234ad9767 100644
> > > --- a/include/grub/btrfs.h
> > > +++ b/include/grub/btrfs.h
> > > @@ -29,6 +29,7 @@ enum
> > >      GRUB_BTRFS_ITEM_TYPE_ROOT_ITEM =3D 0x84,
> > >      GRUB_BTRFS_ITEM_TYPE_ROOT_BACKREF =3D 0x90,
> > >      GRUB_BTRFS_ITEM_TYPE_DEVICE =3D 0xd8,
> > > +    GRUB_BTRFS_ITEM_TYPE_ROOT_REF =3D 0x9c,
> > >      GRUB_BTRFS_ITEM_TYPE_CHUNK =3D 0xe4
> > >    };
> > >
> > > --
> > > 2.46.2
> > >
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
> > >
>
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000000be3f40624f872d1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le lun. 21 oct. 2024, 06:49, Michael Chang via Grub-de=
vel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; a =
=C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Fri, Oct 18, 2=
024 at 08:39:01PM GMT, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; Le lun. 14 oct. 2024, 20:10, Leo Sandoval &lt;<a href=3D"mailto:lsando=
va@redhat.com" target=3D"_blank" rel=3D"noreferrer">lsandova@redhat.com</a>=
&gt; a =C3=A9crit :<br>
&gt; <br>
&gt; &gt; From: Jeff Mahoney &lt;<a href=3D"mailto:jeffm@suse.com" target=
=3D"_blank" rel=3D"noreferrer">jeffm@suse.com</a>&gt;<br>
&gt; &gt;<br>
&gt; &gt; This patch adds the ability to specify a different root on a btrf=
s<br>
&gt; &gt; filesystem too boot from other than the default one.<br>
&gt; &gt;<br>
&gt; Does it make available some files that are currentl y unavailable? Do =
you<br>
&gt; have an example?<br>
<br>
Say, if we want to boot snapshot &quot;foo&quot; via it&#39;s grub.cfg, the=
 config can<br>
be written as:<br>
<br>
=C2=A0 menuentry &quot;boot snapshot foo&quot; {<br>
=C2=A0 =C2=A0 saved_subvol=3D$btrfs_subvol<br>
=C2=A0 =C2=A0 btrfs_subvol=3Dfoo<br>
=C2=A0 =C2=A0 configfile /boot/grub/grub.cfg<br>
=C2=A0 =C2=A0 btrfs_subvol=3D$saved_subvol<br>
=C2=A0 }<br>
<br>
In combination with relative path, the grub.cfg executed from foo<br>
snapshot is also set to use files from foo snapshots explicitly. rather<br>
than default or other sources.<br></blockquote></div></div><div dir=3D"auto=
">It&#39;s not the question I asked</div><div dir=3D"auto"><div class=3D"gm=
ail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bor=
der-left:1px #ccc solid;padding-left:1ex">
<br>
Thanks,<br>
Michael<br>
<br>
&gt; <br>
&gt; &gt;<br>
&gt; &gt; btrfs-list-snapshots &lt;dev&gt; will list the subvolumes availab=
le on the<br>
&gt; &gt; filesystem.<br>
&gt; &gt;<br>
&gt; &gt; set btrfs_subvol=3D&lt;path&gt; and set btrfs_subvolid=3D&lt;subv=
olid&gt; will specify<br>
&gt; &gt; which subvolume to use and any pathnames provided with either of =
those<br>
&gt; &gt; variables set will start using that root. If the subvolume or sub=
volume id<br>
&gt; &gt; doesn&#39;t exist, then an error case will result.<br>
&gt; &gt;<br>
&gt; &gt; It is possible to boot into a separate GRUB instance by exporting=
 the<br>
&gt; &gt; variable and loading the config file from the subvolume.<br>
&gt; &gt;<br>
&gt; &gt; Signed-off-by: Jeff Mahoney &lt;<a href=3D"mailto:jeffm@suse.com"=
 target=3D"_blank" rel=3D"noreferrer">jeffm@suse.com</a>&gt;<br>
&gt; &gt; ---<br>
&gt; &gt;=C2=A0 grub-core/fs/btrfs.c | 554 ++++++++++++++++++++++++++++++++=
+++++++++--<br>
&gt; &gt;=C2=A0 include/grub/btrfs.h |=C2=A0 =C2=A01 +<br>
&gt; &gt;=C2=A0 2 files changed, 534 insertions(+), 21 deletions(-)<br>
&gt; &gt;<br>
&gt; &gt; diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c<br>
&gt; &gt; index ba0c58352..f14fe9c1b 100644<br>
&gt; &gt; --- a/grub-core/fs/btrfs.c<br>
&gt; &gt; +++ b/grub-core/fs/btrfs.c<br>
&gt; &gt; @@ -38,6 +38,9 @@<br>
&gt; &gt;=C2=A0 #include &lt;zstd.h&gt;<br>
&gt; &gt;=C2=A0 #include &lt;grub/i18n.h&gt;<br>
&gt; &gt;=C2=A0 #include &lt;grub/btrfs.h&gt;<br>
&gt; &gt; +#include &lt;grub/command.h&gt;<br>
&gt; &gt; +#include &lt;grub/env.h&gt;<br>
&gt; &gt; +#include &lt;grub/extcmd.h&gt;<br>
&gt; &gt;=C2=A0 #include &lt;grub/crypto.h&gt;<br>
&gt; &gt;=C2=A0 #include &lt;grub/diskfilter.h&gt;<br>
&gt; &gt;=C2=A0 #include &lt;grub/safemath.h&gt;<br>
&gt; &gt; @@ -79,9 +82,11 @@ struct grub_btrfs_superblock<br>
&gt; &gt;=C2=A0 =C2=A0 grub_uint64_t generation;<br>
&gt; &gt;=C2=A0 =C2=A0 grub_uint64_t root_tree;<br>
&gt; &gt;=C2=A0 =C2=A0 grub_uint64_t chunk_tree;<br>
&gt; &gt; -=C2=A0 grub_uint8_t dummy2[0x20];<br>
&gt; &gt; +=C2=A0 grub_uint8_t dummy2[0x18];<br>
&gt; &gt; +=C2=A0 grub_uint64_t bytes_used;<br>
&gt; &gt;=C2=A0 =C2=A0 grub_uint64_t root_dir_objectid;<br>
&gt; &gt; -=C2=A0 grub_uint8_t dummy3[0x41];<br>
&gt; &gt; +=C2=A0 grub_uint64_t num_devices;<br>
&gt; &gt; +=C2=A0 grub_uint8_t dummy3[0x39];<br>
&gt; &gt;=C2=A0 =C2=A0 struct grub_btrfs_device this_device;<br>
&gt; &gt;=C2=A0 =C2=A0 char label[0x100];<br>
&gt; &gt;=C2=A0 =C2=A0 grub_uint8_t dummy4[0x100];<br>
&gt; &gt; @@ -121,6 +126,7 @@ struct grub_btrfs_data<br>
&gt; &gt;=C2=A0 =C2=A0 grub_uint64_t exttree;<br>
&gt; &gt;=C2=A0 =C2=A0 grub_size_t extsize;<br>
&gt; &gt;=C2=A0 =C2=A0 struct grub_btrfs_extent_data *extent;<br>
&gt; &gt; +=C2=A0 grub_uint64_t fs_tree;<br>
&gt; &gt;=C2=A0 };<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 struct grub_btrfs_chunk_item<br>
&gt; &gt; @@ -191,6 +197,14 @@ struct grub_btrfs_leaf_descriptor<br>
&gt; &gt;=C2=A0 =C2=A0 } *data;<br>
&gt; &gt;=C2=A0 };<br>
&gt; &gt;<br>
&gt; &gt; +struct grub_btrfs_root_ref<br>
&gt; &gt; +{<br>
&gt; &gt; +=C2=A0 grub_uint64_t dirid;<br>
&gt; &gt; +=C2=A0 grub_uint64_t sequence;<br>
&gt; &gt; +=C2=A0 grub_uint16_t name_len;<br>
&gt; &gt; +=C2=A0 const char name[0];<br>
&gt; &gt; +} __attribute__ ((packed));<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 struct grub_btrfs_time<br>
&gt; &gt;=C2=A0 {<br>
&gt; &gt;=C2=A0 =C2=A0 grub_int64_t sec;<br>
&gt; &gt; @@ -236,6 +250,14 @@ struct grub_btrfs_extent_data<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 #define GRUB_BTRFS_OBJECT_ID_CHUNK 0x100<br>
&gt; &gt;<br>
&gt; &gt; +#define GRUB_BTRFS_ROOT_TREE_OBJECTID 1ULL<br>
&gt; &gt; +#define GRUB_BTRFS_FS_TREE_OBJECTID 5ULL<br>
&gt; &gt; +#define GRUB_BTRFS_ROOT_REF_KEY=C2=A0 =C2=A0 =C2=A0156<br>
&gt; &gt; +#define GRUB_BTRFS_ROOT_ITEM_KEY=C2=A0 =C2=A0 =C2=A0132<br>
&gt; &gt; +<br>
&gt; &gt; +static grub_uint64_t btrfs_default_subvolid =3D 0;<br>
&gt; &gt; +static char *btrfs_default_subvol =3D NULL;<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 static grub_disk_addr_t superblock_sectors[] =3D { 64 * 2, =
64 * 1024 * 2,<br>
&gt; &gt;=C2=A0 =C2=A0 256 * 1048576 * 2, 1048576ULL * 1048576ULL * 2<br>
&gt; &gt;=C2=A0 };<br>
&gt; &gt; @@ -1252,6 +1274,62 @@ grub_btrfs_read_logical (struct grub_btrfs=
_data<br>
&gt; &gt; *data, grub_disk_addr_t addr,<br>
&gt; &gt;=C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
&gt; &gt;=C2=A0 }<br>
&gt; &gt;<br>
&gt; &gt; +static grub_err_t<br>
&gt; &gt; +get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tree,<br=
>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t objectid=
, grub_uint64_t offset,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t *fs_root=
);<br>
&gt; &gt; +<br>
&gt; &gt; +static grub_err_t<br>
&gt; &gt; +lookup_root_by_id(struct grub_btrfs_data *data, grub_uint64_t id=
)<br>
&gt; &gt; +{<br>
&gt; &gt; +=C2=A0 grub_err_t err;<br>
&gt; &gt; +=C2=A0 grub_uint64_t tree;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 err =3D get_fs_root(data, data-&gt;sblock.root_tree, id, =
-1, &amp;tree);<br>
&gt; &gt; +=C2=A0 if (!err)<br>
&gt; &gt; +=C2=A0 =C2=A0 data-&gt;fs_tree =3D tree;<br>
&gt; &gt; +=C2=A0 return err;<br>
&gt; &gt; +}<br>
&gt; &gt; +<br>
&gt; &gt; +static grub_err_t<br>
&gt; &gt; +find_path (struct grub_btrfs_data *data,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *path, struct grub=
_btrfs_key *key,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t *tree, grub_uin=
t8_t *type);<br>
&gt; &gt; +<br>
&gt; &gt; +static grub_err_t<br>
&gt; &gt; +lookup_root_by_name(struct grub_btrfs_data *data, const char *pa=
th)<br>
&gt; &gt; +{<br>
&gt; &gt; +=C2=A0 grub_err_t err;<br>
&gt; &gt; +=C2=A0 grub_uint64_t tree =3D 0;<br>
&gt; &gt; +=C2=A0 grub_uint8_t type;<br>
&gt; &gt; +=C2=A0 struct grub_btrfs_key key;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 err =3D find_path (data, path, &amp;key, &amp;tree, &amp;=
type);<br>
&gt; &gt; +=C2=A0 if (err)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 return grub_error(GRUB_ERR_FILE_NOT_FOUND, =
&quot;couldn&#39;t locate %s\n&quot;,<br>
&gt; &gt; path);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 if (key.object_id !=3D grub_cpu_to_le64_compile_time<br>
&gt; &gt; (GRUB_BTRFS_OBJECT_ID_CHUNK) || tree =3D=3D 0)<br>
&gt; &gt; +=C2=A0 =C2=A0 return grub_error(GRUB_ERR_BAD_FILE_TYPE, &quot;%s=
: not a subvolume\n&quot;,<br>
&gt; &gt; path);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 data-&gt;fs_tree =3D tree;<br>
&gt; &gt; +=C2=A0 return GRUB_ERR_NONE;<br>
&gt; &gt; +}<br>
&gt; &gt; +<br>
&gt; &gt; +static grub_err_t<br>
&gt; &gt; +btrfs_handle_subvol(struct grub_btrfs_data *data __attribute__ (=
(unused)))<br>
&gt; &gt; +{<br>
&gt; &gt; +=C2=A0 if (btrfs_default_subvol)<br>
&gt; &gt; +=C2=A0 =C2=A0 return lookup_root_by_name(data, btrfs_default_sub=
vol);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 if (btrfs_default_subvolid)<br>
&gt; &gt; +=C2=A0 =C2=A0 return lookup_root_by_id(data, btrfs_default_subvo=
lid);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 data-&gt;fs_tree =3D 0;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 return GRUB_ERR_NONE;<br>
&gt; &gt; +}<br>
&gt; &gt; +<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 static struct grub_btrfs_data *<br>
&gt; &gt;=C2=A0 grub_btrfs_mount (grub_device_t dev)<br>
&gt; &gt;=C2=A0 {<br>
&gt; &gt; @@ -1287,6 +1365,13 @@ grub_btrfs_mount (grub_device_t dev)<br>
&gt; &gt;=C2=A0 =C2=A0 data-&gt;devices_attached[0].dev =3D dev;<br>
&gt; &gt;=C2=A0 =C2=A0 data-&gt;devices_attached[0].id =3D data-&gt;sblock.=
this_device.device_id;<br>
&gt; &gt;<br>
&gt; &gt; +=C2=A0 err =3D btrfs_handle_subvol (data);<br>
&gt; &gt; +=C2=A0 if (err)<br>
&gt; &gt; +=C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 grub_free (data);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
&gt; &gt; +=C2=A0 =C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 =C2=A0 return data;<br>
&gt; &gt;=C2=A0 }<br>
&gt; &gt;<br>
&gt; &gt; @@ -1784,6 +1869,91 @@ get_root (struct grub_btrfs_data *data, st=
ruct<br>
&gt; &gt; grub_btrfs_key *key,<br>
&gt; &gt;=C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
&gt; &gt;=C2=A0 }<br>
&gt; &gt;<br>
&gt; &gt; +static grub_err_t<br>
&gt; &gt; +find_pathname(struct grub_btrfs_data *data, grub_uint64_t object=
id,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t f=
s_root, const char *name, char **pathname)<br>
&gt; &gt; +{<br>
&gt; &gt; +=C2=A0 grub_err_t err;<br>
&gt; &gt; +=C2=A0 struct grub_btrfs_key key =3D {<br>
&gt; &gt; +=C2=A0 =C2=A0 .object_id =3D objectid,<br>
&gt; &gt; +=C2=A0 =C2=A0 .type =3D GRUB_BTRFS_ITEM_TYPE_INODE_REF,<br>
&gt; &gt; +=C2=A0 =C2=A0 .offset =3D 0,<br>
&gt; &gt; +=C2=A0 };<br>
&gt; &gt; +=C2=A0 struct grub_btrfs_key key_out;<br>
&gt; &gt; +=C2=A0 struct grub_btrfs_leaf_descriptor desc;<br>
&gt; &gt; +=C2=A0 char *p =3D grub_strdup (name);<br>
&gt; &gt; +=C2=A0 grub_disk_addr_t elemaddr;<br>
&gt; &gt; +=C2=A0 grub_size_t elemsize;<br>
&gt; &gt; +=C2=A0 grub_size_t alloc =3D grub_strlen(name) + 1;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 err =3D lower_bound(data, &amp;key, &amp;key_out, fs_root=
,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 &amp;elemaddr, &amp;elemsize, &amp;desc, 0);<br>
&gt; &gt; +=C2=A0 if (err)<br>
&gt; &gt; +=C2=A0 =C2=A0 return grub_error(err, &quot;lower_bound caught %d=
\n&quot;, err);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF)<br>
&gt; &gt; +=C2=A0 =C2=A0 next(data, &amp;desc, &amp;elemaddr, &amp;elemsize=
, &amp;key_out);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF)<br>
&gt; &gt; +=C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 return grub_error(GRUB_ERR_FILE_NOT_FOUND,<=
br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 &quot;Can&#39;t find inode ref for {%&quot;PRIuGRUB_UI=
NT64_T<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 &quot;, %u, %&quot;PRIuGRUB_UINT64_T&quot;} %&quot;PRI=
uGRUB_UINT64_T<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 &quot;/%&quot;PRIuGRUB_SIZE&quot;\n&quot;,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 key_out.object_id, key_out.type,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 key_out.offset, elemaddr, elemsize);<br>
&gt; &gt; +=C2=A0 =C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 while (key_out.type =3D=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF=
 &amp;&amp;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0key_out.object_id !=3D key_out=
.offset) {<br>
&gt; &gt; +=C2=A0 =C2=A0 struct grub_btrfs_inode_ref *inode_ref;<br>
&gt; &gt; +=C2=A0 =C2=A0 char *new;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 =C2=A0 inode_ref =3D grub_malloc(elemsize + 1);<br>
&gt; &gt; +=C2=A0 =C2=A0 if (!inode_ref)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 return grub_error(GRUB_ERR_OUT_OF_MEMORY,<b=
r>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 &quot;couldn&#39;t allocate memory for inode_ref<br>
&gt; &gt; (%&quot;PRIuGRUB_SIZE&quot;)\n&quot;, elemsize);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 =C2=A0 err =3D grub_btrfs_read_logical(data, elemaddr, in=
ode_ref, elemsize, 0);<br>
&gt; &gt; +=C2=A0 =C2=A0 if (err)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 return grub_error(err, &quot;read_logical c=
aught %d\n&quot;, err);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 =C2=A0 alloc +=3D grub_le_to_cpu16 (inode_ref-&gt;n) + 2;=
<br>
&gt; &gt; +=C2=A0 =C2=A0 new =3D grub_malloc(alloc);<br>
&gt; &gt; +=C2=A0 =C2=A0 if (!new)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 return grub_error(GRUB_ERR_OUT_OF_MEMORY,<b=
r>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 &quot;couldn&#39;t allocate memory for name<br>
&gt; &gt; (%&quot;PRIuGRUB_SIZE&quot;)\n&quot;, alloc);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 =C2=A0 grub_memcpy(new, inode_ref-&gt;name, grub_le_to_cp=
u16 (inode_ref-&gt;n));<br>
&gt; &gt; +=C2=A0 =C2=A0 if (p)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 new[grub_le_to_cpu16 (inode_ref-&gt;=
n)] =3D &#39;/&#39;;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_strcpy (new + grub_le_to_cpu16 =
(inode_ref-&gt;n) + 1, p);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free(p);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt; +=C2=A0 =C2=A0 else<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 new[grub_le_to_cpu16 (inode_ref-&gt;n)] =3D=
 0;<br>
&gt; &gt; +=C2=A0 =C2=A0 grub_free(inode_ref);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 =C2=A0 p =3D new;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 =C2=A0 key.object_id =3D key_out.offset;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 =C2=A0 err =3D lower_bound(data, &amp;key, &amp;key_out, =
fs_root, &amp;elemaddr,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 &amp;elemsize, &amp;desc, 0);<br>
&gt; &gt; +=C2=A0 =C2=A0 if (err)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 return grub_error(err, &quot;lower_bound ca=
ught %d\n&quot;, err);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 =C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_R=
EF)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 next(data, &amp;desc, &amp;elemaddr, &amp;e=
lemsize, &amp;key_out);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 *pathname =3D p;<br>
&gt; &gt; +=C2=A0 return 0;<br>
&gt; &gt; +}<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 static grub_err_t<br>
&gt; &gt;=C2=A0 find_path (struct grub_btrfs_data *data,<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *path, struct=
 grub_btrfs_key *key,<br>
&gt; &gt; @@ -1802,14 +1972,26 @@ find_path (struct grub_btrfs_data *data,<=
br>
&gt; &gt;=C2=A0 =C2=A0 char *origpath =3D NULL;<br>
&gt; &gt;=C2=A0 =C2=A0 unsigned symlinks_max =3D 32;<br>
&gt; &gt;<br>
&gt; &gt; -=C2=A0 err =3D get_root (data, key, tree, type);<br>
&gt; &gt; -=C2=A0 if (err)<br>
&gt; &gt; -=C2=A0 =C2=A0 return err;<br>
&gt; &gt; -<br>
&gt; &gt;=C2=A0 =C2=A0 origpath =3D grub_strdup (path);<br>
&gt; &gt;=C2=A0 =C2=A0 if (!origpath)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
&gt; &gt;<br>
&gt; &gt; +=C2=A0 if (data-&gt;fs_tree)<br>
&gt; &gt; +=C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 *type =3D GRUB_BTRFS_DIR_ITEM_TYPE_DIRECTOR=
Y;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 *tree =3D data-&gt;fs_tree;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 /* This is a tree root, so everything start=
s at objectid 256 */<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 key-&gt;object_id =3D grub_cpu_to_le64_comp=
ile_time<br>
&gt; &gt; (GRUB_BTRFS_OBJECT_ID_CHUNK);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 key-&gt;type =3D GRUB_BTRFS_ITEM_TYPE_DIR_I=
TEM;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 key-&gt;offset =3D 0;<br>
&gt; &gt; +=C2=A0 =C2=A0 }<br>
&gt; &gt; +=C2=A0 else<br>
&gt; &gt; +=C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 err =3D get_root (data, key, tree, type);<b=
r>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 if (err)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
&gt; &gt; +=C2=A0 =C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 =C2=A0 while (1)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 while (path[0] =3D=3D &#39;/&#39;)<br>
&gt; &gt; @@ -1982,13 +2164,25 @@ find_path (struct grub_btrfs_data *data,<=
br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0path =3D path_alloc =3D t=
mp;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (path[0] =3D=3D &#39;/=
&#39;)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D get_root=
 (data, key, tree, type);<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (data-&gt;fs_=
tree)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*t=
ype =3D GRUB_BTRFS_DIR_ITEM_TYPE_DIRECTORY;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*t=
ree =3D data-&gt;fs_tree;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/*=
 This is a tree root, so everything starts at objectid<br>
&gt; &gt; 256 */<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ke=
y-&gt;object_id =3D grub_cpu_to_le64_compile_time<br>
&gt; &gt; (GRUB_BTRFS_OBJECT_ID_CHUNK);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ke=
y-&gt;type =3D GRUB_BTRFS_ITEM_TYPE_DIR_ITEM;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ke=
y-&gt;offset =3D 0;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br=
>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0gr=
ub_free (direl);<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0gr=
ub_free (path_alloc);<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0gr=
ub_free (origpath);<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0re=
turn err;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0er=
r =3D get_root (data, key, tree, type);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if=
 (err)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 grub_free (direl);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 grub_free (path_alloc);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 grub_free (origpath);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 return err;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 }<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br=
>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt; &gt; @@ -2256,6 +2450,20 @@ grub_btrfs_read (grub_file_t file, char *b=
uf,<br>
&gt; &gt; grub_size_t len)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 data-&gt;tree, file-&g=
t;offset, buf, len);<br>
&gt; &gt;=C2=A0 }<br>
&gt; &gt;<br>
&gt; &gt; +static char *<br>
&gt; &gt; +btrfs_unparse_uuid(struct grub_btrfs_data *data)<br>
&gt; &gt; +{<br>
&gt; &gt; +=C2=A0 return=C2=A0 grub_xasprintf (&quot;%04x%04x-%04x-%04x-%04=
x-%04x%04x%04x&quot;,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[0]),<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[1]),<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[2]),<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[3]),<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[4]),<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[5]),<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[6]),<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[7]));<br>
&gt; &gt; +}<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 static grub_err_t<br>
&gt; &gt;=C2=A0 grub_btrfs_uuid (grub_device_t device, char **uuid)<br>
&gt; &gt;=C2=A0 {<br>
&gt; &gt; @@ -2267,15 +2475,7 @@ grub_btrfs_uuid (grub_device_t device, cha=
r **uuid)<br>
&gt; &gt;=C2=A0 =C2=A0 if (!data)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
&gt; &gt;<br>
&gt; &gt; -=C2=A0 *uuid =3D grub_xasprintf (&quot;%04x%04x-%04x-%04x-%04x-%=
04x%04x%04x&quot;,<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[0]),<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[1]),<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[2]),<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[3]),<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[4]),<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[5]),<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[6]),<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data-&gt;sblock.uuid[7]));<br>
&gt; &gt; +=C2=A0 *uuid =3D btrfs_unparse_uuid(data);<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 grub_btrfs_unmount (data);<br>
&gt; &gt;<br>
&gt; &gt; @@ -2396,6 +2596,242 @@ grub_btrfs_embed (grub_device_t device<br=
>
&gt; &gt; __attribute__ ((unused)),<br>
&gt; &gt;=C2=A0 }<br>
&gt; &gt;=C2=A0 #endif<br>
&gt; &gt;<br>
&gt; &gt; +static grub_err_t<br>
&gt; &gt; +grub_cmd_btrfs_info (grub_command_t cmd __attribute__ ((unused))=
, int<br>
&gt; &gt; argc,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 char **argv)<br>
&gt; &gt; +{<br>
&gt; &gt; +=C2=A0 grub_device_t dev;<br>
&gt; &gt; +=C2=A0 char *devname;<br>
&gt; &gt; +=C2=A0 struct grub_btrfs_data *data;<br>
&gt; &gt; +=C2=A0 char *uuid;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 if (argc &lt; 1)<br>
&gt; &gt; +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;de=
vice name required&quot;);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 devname =3D grub_file_get_device_name(argv[0]);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 if (!devname)<br>
&gt; &gt; +=C2=A0 =C2=A0 return grub_errno;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 dev =3D grub_device_open (devname);<br>
&gt; &gt; +=C2=A0 grub_free (devname);<br>
&gt; &gt; +=C2=A0 if (!dev)<br>
&gt; &gt; +=C2=A0 =C2=A0 return grub_errno;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 data =3D grub_btrfs_mount (dev);<br>
&gt; &gt; +=C2=A0 if (!data)<br>
&gt; &gt; +=C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 grub_device_close(dev);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &=
quot;failed to open fs&quot;);<br>
&gt; &gt; +=C2=A0 =C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 if (data-&gt;sblock.label)<br>
&gt; &gt; +=C2=A0 =C2=A0 grub_printf(&quot;Label: &#39;%s&#39; &quot;, data=
-&gt;sblock.label);<br>
&gt; &gt; +=C2=A0 else<br>
&gt; &gt; +=C2=A0 =C2=A0 grub_printf(&quot;Label: none &quot;);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 uuid =3D btrfs_unparse_uuid(data);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 grub_printf(&quot; uuid: %s\n\tTotal devices %&quot; PRIu=
GRUB_UINT64_T<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot; FS bytes=
 used %&quot; PRIuGRUB_UINT64_T &quot;\n&quot;,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0uuid, grub_cpu_t=
o_le64(data-&gt;sblock.num_devices),<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_cpu_to_le64=
(data-&gt;sblock.bytes_used));<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 grub_btrfs_unmount (data);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 return 0;<br>
&gt; &gt; +}<br>
&gt; &gt; +<br>
&gt; &gt; +static grub_err_t<br>
&gt; &gt; +get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tree,<br=
>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t objectid=
, grub_uint64_t offset,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t *fs_root=
)<br>
&gt; &gt; +{<br>
&gt; &gt; +=C2=A0 grub_err_t err;<br>
&gt; &gt; +=C2=A0 struct grub_btrfs_key key_in =3D {<br>
&gt; &gt; +=C2=A0 =C2=A0 .object_id =3D objectid,<br>
&gt; &gt; +=C2=A0 =C2=A0 .type =3D GRUB_BTRFS_ROOT_ITEM_KEY,<br>
&gt; &gt; +=C2=A0 =C2=A0 .offset =3D offset,<br>
&gt; &gt; +=C2=A0 }, key_out;<br>
&gt; &gt; +=C2=A0 struct grub_btrfs_leaf_descriptor desc;<br>
&gt; &gt; +=C2=A0 grub_disk_addr_t elemaddr;<br>
&gt; &gt; +=C2=A0 grub_size_t elemsize;<br>
&gt; &gt; +=C2=A0 struct grub_btrfs_root_item ri;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 err =3D lower_bound(data, &amp;key_in, &amp;key_out, tree=
,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 &amp;elemaddr, &amp;elemsize, &amp;desc, 0);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 if (err)<br>
&gt; &gt; +=C2=A0 =C2=A0 return err;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_ITEM || e=
lemaddr =3D=3D 0)<br>
&gt; &gt; +=C2=A0 =C2=A0 return grub_error(GRUB_ERR_FILE_NOT_FOUND,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 N_(&quot;can&#39;t find fs root for subvol<br>
&gt; &gt; %&quot;PRIuGRUB_UINT64_T&quot;\n&quot;),<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 key_in.object_id);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 err =3D grub_btrfs_read_logical (data, elemaddr, &amp;ri,=
 sizeof (ri), 0);<br>
&gt; &gt; +=C2=A0 if (err)<br>
&gt; &gt; +=C2=A0 =C2=A0 return err;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 *fs_root =3D ri.tree;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 return GRUB_ERR_NONE;<br>
&gt; &gt; +}<br>
&gt; &gt; +<br>
&gt; &gt; +static const struct grub_arg_option options[] =3D {<br>
&gt; &gt; +=C2=A0 {&quot;output&quot;, &#39;o&#39;, 0, N_(&quot;Output to a=
 variable instead of the console.&quot;),<br>
&gt; &gt; +=C2=A0 =C2=A0N_(&quot;VARNAME&quot;), ARG_TYPE_STRING},<br>
&gt; &gt; +=C2=A0 {&quot;path-only&quot;, &#39;p&#39;, 0, N_(&quot;Show onl=
y the path of the subvolume.&quot;), 0, 0},<br>
&gt; &gt; +=C2=A0 {&quot;id-only&quot;, &#39;i&#39;, 0, N_(&quot;Show only =
the id of the subvolume.&quot;), 0, 0},<br>
&gt; &gt; +=C2=A0 {0, 0, 0, 0, 0, 0}<br>
&gt; &gt; +};<br>
&gt; &gt; +<br>
&gt; &gt; +static grub_err_t<br>
&gt; &gt; +grub_cmd_btrfs_list_subvols (struct grub_extcmd_context *ctxt,<b=
r>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int argc, char **argv)<br>
&gt; &gt; +{<br>
&gt; &gt; +=C2=A0 struct grub_btrfs_data *data;<br>
&gt; &gt; +=C2=A0 grub_device_t dev;<br>
&gt; &gt; +=C2=A0 char *devname;<br>
&gt; &gt; +=C2=A0 grub_uint64_t tree;<br>
&gt; &gt; +=C2=A0 struct grub_btrfs_key key_in =3D {<br>
&gt; &gt; +=C2=A0 =C2=A0 .object_id =3D grub_cpu_to_le64_compile_time<br>
&gt; &gt; (GRUB_BTRFS_FS_TREE_OBJECTID),<br>
&gt; &gt; +=C2=A0 =C2=A0 .type =3D GRUB_BTRFS_ROOT_REF_KEY,<br>
&gt; &gt; +=C2=A0 =C2=A0 .offset =3D 0,<br>
&gt; &gt; +=C2=A0 }, key_out;<br>
&gt; &gt; +=C2=A0 struct grub_btrfs_leaf_descriptor desc;<br>
&gt; &gt; +=C2=A0 grub_disk_addr_t elemaddr;<br>
&gt; &gt; +=C2=A0 grub_uint64_t fs_root =3D 0;<br>
&gt; &gt; +=C2=A0 grub_size_t elemsize;<br>
&gt; &gt; +=C2=A0 grub_size_t allocated =3D 0;<br>
&gt; &gt; +=C2=A0 int r =3D 0;<br>
&gt; &gt; +=C2=A0 grub_err_t err;<br>
&gt; &gt; +=C2=A0 char *buf =3D NULL;<br>
&gt; &gt; +=C2=A0 int print =3D 1;<br>
&gt; &gt; +=C2=A0 int path_only =3D ctxt-&gt;state[1].set;<br>
&gt; &gt; +=C2=A0 int num_only =3D ctxt-&gt;state[2].set;<br>
&gt; &gt; +=C2=A0 char *varname =3D NULL;<br>
&gt; &gt; +=C2=A0 char *output =3D NULL;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 if (ctxt-&gt;state[0].set) {<br>
&gt; &gt; +=C2=A0 =C2=A0 varname =3D ctxt-&gt;state[0].arg;<br>
&gt; &gt; +=C2=A0 =C2=A0 print =3D 0;<br>
&gt; &gt; +=C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 if (argc &lt; 1)<br>
&gt; &gt; +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;de=
vice name required&quot;);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 devname =3D grub_file_get_device_name(argv[0]);<br>
&gt; &gt; +=C2=A0 if (!devname)<br>
&gt; &gt; +=C2=A0 =C2=A0 return grub_errno;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 dev =3D grub_device_open (devname);<br>
&gt; &gt; +=C2=A0 grub_free (devname);<br>
&gt; &gt; +=C2=A0 if (!dev)<br>
&gt; &gt; +=C2=A0 =C2=A0 return grub_errno;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 data =3D grub_btrfs_mount(dev);<br>
&gt; &gt; +=C2=A0 if (!data)<br>
&gt; &gt; +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;co=
uld not open device&quot;);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 tree =3D data-&gt;sblock.root_tree;<br>
&gt; &gt; +=C2=A0 err =3D get_fs_root(data, tree, grub_cpu_to_le64_compile_=
time<br>
&gt; &gt; (GRUB_BTRFS_FS_TREE_OBJECTID),<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0, &amp;fs_root);<br>
&gt; &gt; +=C2=A0 if (err)<br>
&gt; &gt; +=C2=A0 =C2=A0 goto out;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 err =3D lower_bound(data, &amp;key_in, &amp;key_out, tree=
,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 &amp;elemaddr, &amp;elemsize, &amp;desc, 0);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 if (err)<br>
&gt; &gt; +=C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 grub_btrfs_unmount(data);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 return err;<br>
&gt; &gt; +=C2=A0 =C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_REF || el=
emaddr =3D=3D 0)<br>
&gt; &gt; +=C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 r =3D next(data, &amp;desc, &amp;elemaddr, =
&amp;elemsize, &amp;key_out);<br>
&gt; &gt; +=C2=A0 =C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_REF) {<br=
>
&gt; &gt; +=C2=A0 =C2=A0 err =3D GRUB_ERR_FILE_NOT_FOUND;<br>
&gt; &gt; +=C2=A0 =C2=A0 grub_error(GRUB_ERR_FILE_NOT_FOUND, N_(&quot;can&#=
39;t find root refs&quot;));<br>
&gt; &gt; +=C2=A0 =C2=A0 goto out;<br>
&gt; &gt; +=C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 do<br>
&gt; &gt; +=C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 struct grub_btrfs_root_ref *ref;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 char *p =3D NULL;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_=
ROOT_REF)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D 0;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 if (elemsize &gt; allocated)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free(buf);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 allocated =3D 2 * elemsize;<b=
r>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buf =3D grub_malloc(allocated=
 + 1);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!buf)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D -grub_err=
no;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 ref =3D (struct grub_btrfs_root_ref *)buf;<=
br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 err =3D grub_btrfs_read_logical(data, elema=
ddr, buf, elemsize, 0);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 if (err)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D -err;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 buf[elemsize] =3D 0;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 find_pathname(data, ref-&gt;dirid, fs_root,=
 ref-&gt;name, &amp;p);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 if (print)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (num_only)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf(&quot;ID %=
&quot;PRIuGRUB_UINT64_T&quot;\n&quot;, key_out.offset);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else if (path_only)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf(&quot;%s\n=
&quot;, p);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf(&quot;ID %=
&quot;PRIuGRUB_UINT64_T&quot; path %s\n&quot;,<br>
&gt; &gt; key_out.offset, p);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 } else {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 char *old =3D output;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (num_only)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 output =3D grub_xaspri=
ntf(&quot;%s%&quot;PRIuGRUB_UINT64_T&quot;\n&quot;,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 old ?: &quot=
;&quot;, key_out.offset);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else if (path_only)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 output =3D grub_xaspri=
ntf(&quot;%s%s\n&quot;, old ?: &quot;&quot;, p);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 output =3D grub_xaspri=
ntf(&quot;%sID %&quot;PRIuGRUB_UINT64_T&quot; path %s\n&quot;,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 old ?: &quot=
;&quot;, key_out.offset, p);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (old)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free(old);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 r =3D next(data, &amp;desc, &amp;elemaddr, =
&amp;elemsize, &amp;key_out);<br>
&gt; &gt; +=C2=A0 } while(r &gt; 0);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 if (output)<br>
&gt; &gt; +=C2=A0 =C2=A0 grub_env_set(varname, output);<br>
&gt; &gt; +<br>
&gt; &gt; +out:<br>
&gt; &gt; +=C2=A0 free_iterator(&amp;desc);<br>
&gt; &gt; +=C2=A0 grub_btrfs_unmount(data);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 grub_device_close (dev);<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 return 0;<br>
&gt; &gt; +}<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 static struct grub_fs grub_btrfs_fs =3D {<br>
&gt; &gt;=C2=A0 =C2=A0 .name =3D &quot;btrfs&quot;,<br>
&gt; &gt;=C2=A0 =C2=A0 .fs_dir =3D grub_btrfs_dir,<br>
&gt; &gt; @@ -2411,12 +2847,88 @@ static struct grub_fs grub_btrfs_fs =3D {=
<br>
&gt; &gt;=C2=A0 #endif<br>
&gt; &gt;=C2=A0 };<br>
&gt; &gt;<br>
&gt; &gt; +static grub_command_t cmd_info;<br>
&gt; &gt; +static grub_extcmd_t cmd_list_subvols;<br>
&gt; &gt; +<br>
&gt; &gt; +static char *<br>
&gt; &gt; +subvolid_set_env (struct grub_env_var *var __attribute__ ((unuse=
d)),<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 c=
onst char *val)<br>
&gt; &gt; +{<br>
&gt; &gt; +=C2=A0 unsigned long long result =3D 0;<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
&gt; &gt; +=C2=A0 if (*val)<br>
&gt; &gt; +=C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 result =3D grub_strtoull(val, NULL, 10);<br=
>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 if (grub_errno)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 return NULL;<br>
&gt; &gt; +=C2=A0 =C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt; +=C2=A0 grub_free (btrfs_default_subvol);<br>
&gt; &gt; +=C2=A0 btrfs_default_subvol =3D NULL;<br>
&gt; &gt; +=C2=A0 btrfs_default_subvolid =3D result;<br>
&gt; &gt; +=C2=A0 return grub_strdup(val);<br>
&gt; &gt; +}<br>
&gt; &gt; +<br>
&gt; &gt; +static const char *<br>
&gt; &gt; +subvolid_get_env (struct grub_env_var *var __attribute__ ((unuse=
d)),<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 c=
onst char *val __attribute__ ((unused)))<br>
&gt; &gt; +{<br>
&gt; &gt; +=C2=A0 if (btrfs_default_subvol)<br>
&gt; &gt; +=C2=A0 =C2=A0 return grub_xasprintf(&quot;subvol:%s&quot;, btrfs=
_default_subvol);<br>
&gt; &gt; +=C2=A0 else if (btrfs_default_subvolid)<br>
&gt; &gt; +=C2=A0 =C2=A0 return grub_xasprintf(&quot;%&quot;PRIuGRUB_UINT64=
_T, btrfs_default_subvolid);<br>
&gt; &gt; +=C2=A0 else<br>
&gt; &gt; +=C2=A0 =C2=A0 return &quot;&quot;;<br>
&gt; &gt; +}<br>
&gt; &gt; +<br>
&gt; &gt; +static char *<br>
&gt; &gt; +subvol_set_env (struct grub_env_var *var __attribute__ ((unused)=
),<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const ch=
ar *val)<br>
&gt; &gt; +{<br>
&gt; &gt; +=C2=A0 grub_free (btrfs_default_subvol);<br>
&gt; &gt; +=C2=A0 btrfs_default_subvol =3D grub_strdup (val);<br>
&gt; &gt; +=C2=A0 btrfs_default_subvolid =3D 0;<br>
&gt; &gt; +=C2=A0 return grub_strdup(val);<br>
&gt; &gt; +}<br>
&gt; &gt; +<br>
&gt; &gt; +static const char *<br>
&gt; &gt; +subvol_get_env (struct grub_env_var *var __attribute__ ((unused)=
),<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const ch=
ar *val __attribute__ ((unused)))<br>
&gt; &gt; +{<br>
&gt; &gt; +=C2=A0 if (btrfs_default_subvol)<br>
&gt; &gt; +=C2=A0 =C2=A0 return btrfs_default_subvol;<br>
&gt; &gt; +=C2=A0 else if (btrfs_default_subvolid)<br>
&gt; &gt; +=C2=A0 =C2=A0 return grub_xasprintf(&quot;subvolid:%&quot; PRIuG=
RUB_UINT64_T,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 btrfs_default_subvolid);<br>
&gt; &gt; +=C2=A0 else<br>
&gt; &gt; +=C2=A0 =C2=A0 return &quot;&quot;;<br>
&gt; &gt; +}<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 GRUB_MOD_INIT (btrfs)<br>
&gt; &gt;=C2=A0 {<br>
&gt; &gt;=C2=A0 =C2=A0 grub_fs_register (&amp;grub_btrfs_fs);<br>
&gt; &gt; +=C2=A0 cmd_info =3D grub_register_command(&quot;btrfs-info&quot;=
, grub_cmd_btrfs_info,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;DEVICE&quot;,=
<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Print BtrFS i=
nfo about DEVICE.&quot;);<br>
&gt; &gt; +=C2=A0 cmd_list_subvols =3D grub_register_extcmd(&quot;btrfs-lis=
t-subvols&quot;,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 grub_cmd_btrfs_list_subvols, 0,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;[-p|-n] [-o var] DEVICE&quot;,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;Print list of BtrFS subvolumes<br>
&gt; &gt; on &quot;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;DEVICE.&quot;, options);<br>
&gt; &gt; +=C2=A0 grub_register_variable_hook (&quot;btrfs_subvol&quot;, su=
bvol_get_env,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0subvol_set_env);<br>
&gt; &gt; +=C2=A0 grub_register_variable_hook (&quot;btrfs_subvolid&quot;, =
subvolid_get_env,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0subvolid_set_env);<br>
&gt; &gt;=C2=A0 }<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 GRUB_MOD_FINI (btrfs)<br>
&gt; &gt;=C2=A0 {<br>
&gt; &gt; +=C2=A0 grub_register_variable_hook (&quot;btrfs_subvol&quot;, NU=
LL, NULL);<br>
&gt; &gt; +=C2=A0 grub_register_variable_hook (&quot;btrfs_subvolid&quot;, =
NULL, NULL);<br>
&gt; &gt; +=C2=A0 grub_unregister_command (cmd_info);<br>
&gt; &gt; +=C2=A0 grub_unregister_extcmd (cmd_list_subvols);<br>
&gt; &gt;=C2=A0 =C2=A0 grub_fs_unregister (&amp;grub_btrfs_fs);<br>
&gt; &gt;=C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt; +// vim: si et sw=3D2:<br>
&gt; &gt; diff --git a/include/grub/btrfs.h b/include/grub/btrfs.h<br>
&gt; &gt; index 9d93fb6c1..234ad9767 100644<br>
&gt; &gt; --- a/include/grub/btrfs.h<br>
&gt; &gt; +++ b/include/grub/btrfs.h<br>
&gt; &gt; @@ -29,6 +29,7 @@ enum<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 GRUB_BTRFS_ITEM_TYPE_ROOT_ITEM =3D 0x84,<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 GRUB_BTRFS_ITEM_TYPE_ROOT_BACKREF =3D 0x90,<b=
r>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 GRUB_BTRFS_ITEM_TYPE_DEVICE =3D 0xd8,<br>
&gt; &gt; +=C2=A0 =C2=A0 GRUB_BTRFS_ITEM_TYPE_ROOT_REF =3D 0x9c,<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 GRUB_BTRFS_ITEM_TYPE_CHUNK =3D 0xe4<br>
&gt; &gt;=C2=A0 =C2=A0 };<br>
&gt; &gt;<br>
&gt; &gt; --<br>
&gt; &gt; 2.46.2<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"no=
referrer">Grub-devel@gnu.org</a><br>
&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/=
listinfo/grub-devel</a><br>
&gt; &gt;<br>
<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"norefer=
rer">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listi=
nfo/grub-devel</a><br>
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

--0000000000000be3f40624f872d1--


--===============6927292456594220127==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6927292456594220127==--

