Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8F82ECFB452
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 18:41:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxsfE-0004Xs-IG; Mon, 07 Oct 2024 14:41:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sxsfC-0004XX-RT
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:40:58 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sxsf8-0000RO-P6
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:40:58 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-2fac5eb10ceso43206861fa.1
 for <grub-devel@gnu.org>; Mon, 07 Oct 2024 11:40:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1728326450; x=1728931250; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=hUfpQ+pc/Tn35JBzEKjBOYY5hNXk0WZYtlmlfT7AmyE=;
 b=c1TBguV0+/1kVDFIzNOjOXWDMl7ngBa/b0uTe2KJ7ErwWR6f6s2FxDB9CdagwX/3zi
 5CuLJHOwJQC4YYq2JdU59urRlFTjfWG8DAfJKQJUAi0X/kB7yIot8ahLPYkZSUD97uti
 2ohL9no6QpsO5COFgtg+VSxzfjIenjYYg55yNDXBRkgVrFQXCJBekSm+gEoKudDH7oG/
 /uQGh0eCu46ebQQrw1BjIOTkwQn6PjFzsSIKs1XVaBB091yRmX3pyJHFlwzsLhQr9jCh
 2i1CAqo0xDKTVER8sInPvhvC1QA06bVdXJZjQ+GfrxPo8Y1rcMY0EWr939JbUCCJLnN9
 qOzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728326450; x=1728931250;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=hUfpQ+pc/Tn35JBzEKjBOYY5hNXk0WZYtlmlfT7AmyE=;
 b=twG8DSzC++ow+jM+xWrwK47+ATg8pDc6k+ALF0u067nD9V0PkHAG/i8hWI7f9q+UJS
 kCE5I6n5Zn9jaZP0muEZMNJbQtLBmtwhV/RaVPa9LvAI8Kd+bpscDOcxsQljsFLIImz7
 4DC9DZnE3iNxFyxukbNTDd/bewY66BKrIySBWo1zAvRqnFdbSiLhrWpa+Rk1B3GwON3x
 14ZmVOVSzDEqM7xPItfWm/dBOgDakDCGpZt9Nwq9qIp4V9UIlxZhECwdNxi+aw8EtXZr
 pbfA/qyc1e+rcDjb8hKSayisruAe+ImDb+624Z6DreTv0eyP6ukX9Pme5MOa1l536auE
 ET+A==
X-Gm-Message-State: AOJu0Ywuo9lrLsxrYVjeLHaPKfPZUxCgC/rELnyI+T9ifRlU/Qwa+RCe
 TdkxvNQWDzautonEBLf5Iy/aK4e3v1hwGZiCXkH7gWrA1PNCfALunXxjU/sCb5kzCf+orgzqL7J
 RCY5fef8yNwYhDLt98pUOzZztNLkwFbO3
X-Google-Smtp-Source: AGHT+IE9FfUXn9ufTobRABSTVLDq7kxExUb05jEqpYwvEvvmgpgUluZ5OSQ6b+LzpFtB8zgL05vC/Zia3MmuRrPTt4I=
X-Received: by 2002:a2e:e0a:0:b0:2fa:d84a:bd7d with SMTP id
 38308e7fff4ca-2fb0de840a7mr1387121fa.9.1728326450059; Mon, 07 Oct 2024
 11:40:50 -0700 (PDT)
MIME-Version: 1.0
References: <20241007182110.1408064-1-lsandova@redhat.com>
 <20241007182110.1408064-17-lsandova@redhat.com>
In-Reply-To: <20241007182110.1408064-17-lsandova@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 7 Oct 2024 21:40:40 +0300
Message-ID: <CAEaD8JNku64P3enovSC8+MMtzyH93K992kv5vgBB5=wHLUiO_A@mail.gmail.com>
Subject: Re: [PATCH v1 33/37] btrfs: grub2-btrfs-06-subvol-mount
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x231.google.com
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
Content-Type: multipart/mixed; boundary="===============7609375327372257840=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7609375327372257840==
Content-Type: multipart/alternative; boundary="0000000000001ca17b0623e75c46"

--0000000000001ca17b0623e75c46
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

What do you try to achieve with this that can't be achieved with using full
path? We should avoid using hidden state for directory parsing. Solaris
GRUB legacy used it for ZFS and it was a mess.

Le lun. 7 oct. 2024, 21:22, Leo Sandoval <lsandova@redhat.com> a =C3=A9crit=
 :

> From: Michael Chang <mchang@suse.com>
>
> Signed-off-by: Michael Chang <mchang@suse.com>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> ---
>  grub-core/fs/btrfs.c            | 195 +++++++++++++++++++++++++++++++-
>  grub-core/osdep/linux/getroot.c | 148 +++++++++++++++++++++++-
>  include/grub/emu/getroot.h      |   5 +
>  util/grub-install.c             |  49 ++++++++
>  4 files changed, 392 insertions(+), 5 deletions(-)
>
> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
> index d47f9ab03..d44a1c73b 100644
> --- a/grub-core/fs/btrfs.c
> +++ b/grub-core/fs/btrfs.c
> @@ -41,6 +41,7 @@
>  #include <grub/command.h>
>  #include <grub/env.h>
>  #include <grub/extcmd.h>
> +#include <grub/list.h>
>  #include <grub/crypto.h>
>  #include <grub/diskfilter.h>
>  #include <grub/safemath.h>
> @@ -266,6 +267,12 @@ static grub_err_t
>  grub_btrfs_read_logical (struct grub_btrfs_data *data,
>                          grub_disk_addr_t addr, void *buf, grub_size_t
> size,
>                          int recursion_depth);
> +static grub_err_t
> +get_root (struct grub_btrfs_data *data, struct grub_btrfs_key *key,
> +         grub_uint64_t *tree, grub_uint8_t *type);
> +
> +grub_uint64_t
> +find_mtab_subvol_tree (const char *path, char **path_in_subvol);
>
>  static grub_err_t
>  read_sblock (grub_disk_t disk, struct grub_btrfs_superblock *sb)
> @@ -1302,9 +1309,26 @@ lookup_root_by_name(struct grub_btrfs_data *data,
> const char *path)
>    grub_err_t err;
>    grub_uint64_t tree =3D 0;
>    grub_uint8_t type;
> +  grub_uint64_t saved_tree;
>    struct grub_btrfs_key key;
>
> +  if (path[0] =3D=3D '\0')
> +    {
> +      data->fs_tree =3D 0;
> +      return GRUB_ERR_NONE;
> +    }
> +
> +  err =3D get_root (data, &key, &tree, &type);
> +  if (err)
> +    return err;
> +
> +  saved_tree =3D data->fs_tree;
> +  data->fs_tree =3D tree;
> +
>    err =3D find_path (data, path, &key, &tree, &type);
> +
> +  data->fs_tree =3D saved_tree;
> +
>    if (err)
>        return grub_error(GRUB_ERR_FILE_NOT_FOUND, "couldn't locate %s\n",
> path);
>
> @@ -2316,11 +2340,20 @@ grub_btrfs_dir (grub_device_t device, const char
> *path,
>    grub_uint64_t tree;
>    grub_uint8_t type;
>    grub_size_t est_size =3D 0;
> +  char *new_path =3D NULL;
>
>    if (!data)
>      return grub_errno;
>
> -  err =3D find_path (data, path, &key_in, &tree, &type);
> +  tree =3D find_mtab_subvol_tree (path, &new_path);
> +
> +  if (tree)
> +    data->fs_tree =3D tree;
> +
> +  err =3D find_path (data, new_path ? new_path : path, &key_in, &tree,
> &type);
> +  if (new_path)
> +    grub_free (new_path);
> +
>    if (err)
>      {
>        grub_btrfs_unmount (data);
> @@ -2447,11 +2480,21 @@ grub_btrfs_open (struct grub_file *file, const
> char *name)
>    struct grub_btrfs_inode inode;
>    grub_uint8_t type;
>    struct grub_btrfs_key key_in;
> +  grub_uint64_t tree;
> +  char *new_path =3D NULL;
>
>    if (!data)
>      return grub_errno;
>
> -  err =3D find_path (data, name, &key_in, &data->tree, &type);
> +  tree =3D find_mtab_subvol_tree (name, &new_path);
> +
> +  if (tree)
> +    data->fs_tree =3D tree;
> +
> +  err =3D find_path (data, new_path ? new_path : name, &key_in,
> &data->tree, &type);
> +  if (new_path)
> +    grub_free (new_path);
> +
>    if (err)
>      {
>        grub_btrfs_unmount (data);
> @@ -2686,6 +2729,150 @@ grub_cmd_btrfs_info (grub_command_t cmd
> __attribute__ ((unused)), int argc,
>    return 0;
>  }
>
> +struct grub_btrfs_mtab
> +{
> +  struct grub_btrfs_mtab *next;
> +  struct grub_btrfs_mtab **prev;
> +  char *path;
> +  char *subvol;
> +  grub_uint64_t tree;
> +};
> +
> +typedef struct grub_btrfs_mtab* grub_btrfs_mtab_t;
> +
> +static struct grub_btrfs_mtab *btrfs_mtab;
> +
> +#define FOR_GRUB_MTAB(var) FOR_LIST_ELEMENTS (var, btrfs_mtab)
> +#define FOR_GRUB_MTAB_SAFE(var, next) FOR_LIST_ELEMENTS_SAFE((var),
> (next), btrfs_mtab)
> +
> +static void
> +add_mountpoint (const char *path, const char *subvol, grub_uint64_t tree=
)
> +{
> +  grub_btrfs_mtab_t m =3D grub_malloc (sizeof (*m));
> +
> +  m->path =3D grub_strdup (path);
> +  m->subvol =3D grub_strdup (subvol);
> +  m->tree =3D tree;
> +  grub_list_push (GRUB_AS_LIST_P (&btrfs_mtab), GRUB_AS_LIST (m));
> +}
> +
> +static grub_err_t
> +grub_cmd_btrfs_mount_subvol (grub_command_t cmd __attribute__ ((unused))=
,
> int argc,
> +                    char **argv)
> +{
> +  char *devname, *dirname, *subvol;
> +  struct grub_btrfs_key key_in;
> +  grub_uint8_t type;
> +  grub_uint64_t tree;
> +  grub_uint64_t saved_tree;
> +  grub_err_t err;
> +  struct grub_btrfs_data *data =3D NULL;
> +  grub_device_t dev =3D NULL;
> +
> +  if (argc < 3)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "required <dev> <dir> and
> <subvol>");
> +
> +  devname =3D grub_file_get_device_name(argv[0]);
> +  dev =3D grub_device_open (devname);
> +  grub_free (devname);
> +
> +  if (!dev)
> +    {
> +      err =3D grub_errno;
> +      goto err_out;
> +    }
> +
> +  dirname =3D argv[1];
> +  subvol =3D argv[2];
> +
> +  data =3D grub_btrfs_mount (dev);
> +  if (!data)
> +    {
> +      err =3D grub_errno;
> +      goto err_out;
> +    }
> +
> +  err =3D find_path (data, dirname, &key_in, &tree, &type);
> +  if (err)
> +    goto err_out;
> +
> +  if (type !=3D  GRUB_BTRFS_DIR_ITEM_TYPE_DIRECTORY)
> +    {
> +      err =3D grub_error (GRUB_ERR_BAD_FILE_TYPE, N_("not a directory"))=
;
> +      goto err_out;
> +    }
> +
> +  err =3D get_root (data, &key_in, &tree, &type);
> +
> +  if (err)
> +    goto err_out;
> +
> +  saved_tree =3D data->fs_tree;
> +  data->fs_tree =3D tree;
> +  err =3D find_path (data, subvol, &key_in, &tree, &type);
> +  data->fs_tree =3D saved_tree;
> +
> +  if (err)
> +    goto err_out;
> +
> +  if (key_in.object_id !=3D grub_cpu_to_le64_compile_time
> (GRUB_BTRFS_OBJECT_ID_CHUNK) || tree =3D=3D 0)
> +    {
> +      err =3D grub_error (GRUB_ERR_BAD_FILE_TYPE, "%s: not a subvolume\n=
",
> subvol);
> +      goto err_out;
> +    }
> +
> +  grub_btrfs_unmount (data);
> +  grub_device_close (dev);
> +  add_mountpoint (dirname, subvol, tree);
> +
> +  return GRUB_ERR_NONE;
> +
> +err_out:
> +
> +  if (data)
> +    grub_btrfs_unmount (data);
> +
> +  if (dev)
> +    grub_device_close (dev);
> +
> +  return err;
> +}
> +
> +grub_uint64_t
> +find_mtab_subvol_tree (const char *path, char **path_in_subvol)
> +{
> +  grub_btrfs_mtab_t m, cm;
> +  grub_uint64_t tree;
> +
> +  if (!path || !path_in_subvol)
> +    return 0;
> +
> +  *path_in_subvol =3D NULL;
> +  tree =3D 0;
> +  cm =3D NULL;
> +
> +  FOR_GRUB_MTAB (m)
> +    {
> +      if (grub_strncmp (path, m->path, grub_strlen (m->path)) =3D=3D 0)
> +       {
> +         if (!cm)
> +           cm =3D m;
> +         else
> +           if (grub_strcmp (m->path, cm->path) > 0)
> +             cm =3D m;
> +       }
> +    }
> +
> +  if (cm)
> +    {
> +      const char *s =3D path + grub_strlen (cm->path);
> +      *path_in_subvol =3D (s[0] =3D=3D '\0') ? grub_strdup ("/") : grub_=
strdup
> (s);
> +      tree =3D cm->tree;
> +    }
> +
> +  return tree;
> +}
> +
>  static grub_err_t
>  get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tree,
>              grub_uint64_t objectid, grub_uint64_t offset,
> @@ -2892,6 +3079,7 @@ static struct grub_fs grub_btrfs_fs =3D {
>  };
>
>  static grub_command_t cmd_info;
> +static grub_command_t cmd_mount_subvol;
>  static grub_extcmd_t cmd_list_subvols;
>
>  static char *
> @@ -2955,6 +3143,9 @@ GRUB_MOD_INIT (btrfs)
>    cmd_info =3D grub_register_command("btrfs-info", grub_cmd_btrfs_info,
>                                    "DEVICE",
>                                    "Print BtrFS info about DEVICE.");
> +  cmd_mount_subvol =3D grub_register_command("btrfs-mount-subvol",
> grub_cmd_btrfs_mount_subvol,
> +                                  "DEVICE DIRECTORY SUBVOL",
> +                                  "Set btrfs DEVICE the DIRECTORY a
> mountpoint of SUBVOL.");
>    cmd_list_subvols =3D grub_register_extcmd("btrfs-list-subvols",
>                                          grub_cmd_btrfs_list_subvols, 0,
>                                          "[-p|-n] [-o var] DEVICE",
> diff --git a/grub-core/osdep/linux/getroot.c
> b/grub-core/osdep/linux/getroot.c
> index 7c29b3523..74a48c030 100644
> --- a/grub-core/osdep/linux/getroot.c
> +++ b/grub-core/osdep/linux/getroot.c
> @@ -103,6 +103,14 @@ struct btrfs_ioctl_search_key
>    grub_uint32_t unused[9];
>  };
>
> +struct btrfs_ioctl_search_header {
> +  grub_uint64_t transid;
> +  grub_uint64_t objectid;
> +  grub_uint64_t offset;
> +  grub_uint32_t type;
> +  grub_uint32_t len;
> +};
> +
>  struct btrfs_ioctl_search_args {
>    struct btrfs_ioctl_search_key key;
>    grub_uint64_t buf[(4096 - sizeof(struct btrfs_ioctl_search_key))
> @@ -375,6 +383,109 @@ get_btrfs_fs_prefix (const char *mount_path)
>
>  int use_relative_path_on_btrfs =3D 0;
>
> +static char *
> +get_btrfs_subvol (const char *path)
> +{
> +  struct btrfs_ioctl_ino_lookup_args args;
> +  grub_uint64_t tree_id;
> +  int fd =3D -1;
> +  char *ret =3D NULL;
> +
> +  fd =3D open (path, O_RDONLY);
> +
> +  if (fd < 0)
> +    return NULL;
> +
> +  memset (&args, 0, sizeof(args));
> +  args.objectid =3D GRUB_BTRFS_TREE_ROOT_OBJECTID;
> +
> +  if (ioctl (fd, BTRFS_IOC_INO_LOOKUP, &args) < 0)
> +    goto error;
> +
> +  tree_id =3D args.treeid;
> +
> +  while (tree_id !=3D GRUB_BTRFS_ROOT_VOL_OBJECTID)
> +    {
> +      struct btrfs_ioctl_search_args sargs;
> +      struct grub_btrfs_root_backref *br;
> +      struct btrfs_ioctl_search_header *search_header;
> +      char *old;
> +      grub_uint16_t len;
> +      grub_uint64_t inode_id;
> +
> +      memset (&sargs, 0, sizeof(sargs));
> +
> +      sargs.key.tree_id =3D 1;
> +      sargs.key.min_objectid =3D tree_id;
> +      sargs.key.max_objectid =3D tree_id;
> +
> +      sargs.key.min_offset =3D 0;
> +      sargs.key.max_offset =3D ~0ULL;
> +      sargs.key.min_transid =3D 0;
> +      sargs.key.max_transid =3D ~0ULL;
> +      sargs.key.min_type =3D GRUB_BTRFS_ITEM_TYPE_ROOT_BACKREF;
> +      sargs.key.max_type =3D GRUB_BTRFS_ITEM_TYPE_ROOT_BACKREF;
> +
> +      sargs.key.nr_items =3D 1;
> +
> +      if (ioctl (fd, BTRFS_IOC_TREE_SEARCH, &sargs) < 0)
> +       goto error;
> +
> +      if (sargs.key.nr_items =3D=3D 0)
> +       goto error;
> +
> +      search_header =3D (struct btrfs_ioctl_search_header *)sargs.buf;
> +      br =3D (struct grub_btrfs_root_backref *) (search_header + 1);
> +
> +      len =3D grub_le_to_cpu16 (br->n);
> +      inode_id =3D grub_le_to_cpu64 (br->inode_id);
> +      tree_id =3D search_header->offset;
> +
> +      old =3D ret;
> +      ret =3D malloc (len + 1);
> +      memcpy (ret, br->name, len);
> +      ret[len] =3D '\0';
> +
> +      if (inode_id !=3D GRUB_BTRFS_TREE_ROOT_OBJECTID)
> +       {
> +         char *s;
> +
> +         memset(&args, 0, sizeof(args));
> +         args.treeid =3D search_header->offset;
> +         args.objectid =3D inode_id;
> +
> +         if (ioctl (fd, BTRFS_IOC_INO_LOOKUP, &args) < 0)
> +           goto error;
> +
> +         s =3D xasprintf ("%s%s", args.name, ret);
> +         free (ret);
> +         ret =3D s;
> +       }
> +
> +      if (old)
> +       {
> +         char *s =3D xasprintf ("%s/%s", ret, old);
> +         free (ret);
> +         free (old);
> +         ret =3D s;
> +       }
> +    }
> +
> +  close (fd);
> +  return ret;
> +
> +error:
> +
> +  if (fd >=3D 0)
> +    close (fd);
> +  if (ret)
> +    free (ret);
> +
> +  return NULL;
> +}
> +
> +void (*grub_find_root_btrfs_mount_path_hook)(const char *mount_path);
> +
>  char **
>  grub_find_root_devices_from_mountinfo (const char *dir, char **relroot)
>  {
> @@ -516,12 +627,15 @@ again:
>        else if (grub_strcmp (entries[i].fstype, "btrfs") =3D=3D 0)
>         {
>           ret =3D grub_find_root_devices_from_btrfs (dir);
> -         fs_prefix =3D get_btrfs_fs_prefix (entries[i].enc_path);
>           if (use_relative_path_on_btrfs)
>             {
> -             if (fs_prefix)
> -               free (fs_prefix);
>               fs_prefix =3D xstrdup ("/");
> +             if (grub_find_root_btrfs_mount_path_hook)
> +               grub_find_root_btrfs_mount_path_hook (entries[i].enc_path=
);
> +           }
> +         else
> +           {
> +             fs_prefix =3D get_btrfs_fs_prefix (entries[i].enc_path);
>             }
>         }
>        else if (!retry && grub_strcmp (entries[i].fstype, "autofs") =3D=
=3D 0)
> @@ -1147,6 +1261,34 @@ grub_util_get_grub_dev_os (const char *os_dev)
>    return grub_dev;
>  }
>
> +
> +char *
> +grub_util_get_btrfs_subvol (const char *path, char **mount_path)
> +{
> +  char *mp =3D NULL;
> +
> +  if (mount_path)
> +    *mount_path =3D NULL;
> +
> +  auto void
> +  mount_path_hook (const char *m)
> +  {
> +    mp =3D strdup (m);
> +  }
> +
> +  grub_find_root_btrfs_mount_path_hook =3D mount_path_hook;
> +  grub_free (grub_find_root_devices_from_mountinfo (path, NULL));
> +  grub_find_root_btrfs_mount_path_hook =3D NULL;
> +
> +  if (!mp)
> +    return NULL;
> +
> +  if (mount_path)
> +    *mount_path =3D mp;
> +
> +  return get_btrfs_subvol (mp);
> +}
> +
>  char *
>  grub_make_system_path_relative_to_its_root_os (const char *path)
>  {
> diff --git a/include/grub/emu/getroot.h b/include/grub/emu/getroot.h
> index 73fa2d34a..9c642ae3f 100644
> --- a/include/grub/emu/getroot.h
> +++ b/include/grub/emu/getroot.h
> @@ -53,6 +53,11 @@ char **
>  grub_find_root_devices_from_mountinfo (const char *dir, char **relroot);
>  #endif
>
> +#ifdef __linux__
> +char *
> +grub_util_get_btrfs_subvol (const char *path, char **mount_path);
> +#endif
> +
>  /* Devmapper functions provided by getroot_devmapper.c.  */
>  void
>  grub_util_pull_devmapper (const char *os_dev);
> diff --git a/util/grub-install.c b/util/grub-install.c
> index ec3ed4967..d3ec2570d 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -1615,6 +1615,55 @@ main (int argc, char *argv[])
>        prefix_drive =3D xasprintf ("(%s)", grub_drives[0]);
>      }
>
> +#ifdef __linux__
> +
> +  if (config.is_suse_btrfs_snapshot_enabled
> +      && grub_strncmp(grub_fs->name, "btrfs", sizeof ("btrfs") - 1) =3D=
=3D 0)
> +    {
> +      char *subvol =3D NULL;
> +      char *mount_path =3D NULL;
> +      char **rootdir_devices =3D NULL;
> +      char *rootdir_path =3D grub_util_path_concat (2, "/", rootdir);
> +
> +      if (grub_util_is_directory (rootdir_path))
> +       rootdir_devices =3D grub_guess_root_devices (rootdir_path);
> +
> +      free (rootdir_path);
> +
> +      if (rootdir_devices && rootdir_devices[0])
> +       if (grub_strcmp (rootdir_devices[0], grub_devices[0]) =3D=3D 0)
> +         subvol =3D grub_util_get_btrfs_subvol (platdir, &mount_path);
> +
> +      if (subvol && mount_path)
> +       {
> +         char *def_subvol;
> +
> +         def_subvol =3D grub_util_get_btrfs_subvol ("/", NULL);
> +
> +         if (def_subvol)
> +           {
> +             if (!load_cfg_f)
> +               load_cfg_f =3D grub_util_fopen (load_cfg, "wb");
> +             have_load_cfg =3D 1;
> +
> +             if (grub_strcmp (subvol, def_subvol) !=3D 0)
> +               fprintf (load_cfg_f, "btrfs-mount-subvol ($root) %s %s\n"=
,
> mount_path, subvol);
> +             free (def_subvol);
> +           }
> +       }
> +
> +      for (curdev =3D rootdir_devices; *curdev; curdev++)
> +       free (*curdev);
> +      if (rootdir_devices)
> +       free (rootdir_devices);
> +      if (subvol)
> +       free (subvol);
> +      if (mount_path)
> +       free (mount_path);
> +    }
> +
> +#endif
> +
>    char mkimage_target[200];
>    const char *core_name =3D NULL;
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

--0000000000001ca17b0623e75c46
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">What do you try to achieve with this that can&#39;t be ac=
hieved with using full path? We should avoid using hidden state for directo=
ry parsing. Solaris GRUB legacy used it for ZFS and it was a mess.</div><br=
><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le lun. 7=
 oct. 2024, 21:22, Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com">=
lsandova@redhat.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">From: Michael Chang &lt;<a href=3D"mailto:mchang@suse.com" ta=
rget=3D"_blank" rel=3D"noreferrer">mchang@suse.com</a>&gt;<br>
<br>
Signed-off-by: Michael Chang &lt;<a href=3D"mailto:mchang@suse.com" target=
=3D"_blank" rel=3D"noreferrer">mchang@suse.com</a>&gt;<br>
Signed-off-by: Robbie Harwood &lt;<a href=3D"mailto:rharwood@redhat.com" ta=
rget=3D"_blank" rel=3D"noreferrer">rharwood@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/btrfs.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 195 +=
++++++++++++++++++++++++++++++-<br>
=C2=A0grub-core/osdep/linux/getroot.c | 148 +++++++++++++++++++++++-<br>
=C2=A0include/grub/emu/getroot.h=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A05 +<br>
=C2=A0util/grub-install.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 49 ++++++++<br>
=C2=A04 files changed, 392 insertions(+), 5 deletions(-)<br>
<br>
diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c<br>
index d47f9ab03..d44a1c73b 100644<br>
--- a/grub-core/fs/btrfs.c<br>
+++ b/grub-core/fs/btrfs.c<br>
@@ -41,6 +41,7 @@<br>
=C2=A0#include &lt;grub/command.h&gt;<br>
=C2=A0#include &lt;grub/env.h&gt;<br>
=C2=A0#include &lt;grub/extcmd.h&gt;<br>
+#include &lt;grub/list.h&gt;<br>
=C2=A0#include &lt;grub/crypto.h&gt;<br>
=C2=A0#include &lt;grub/diskfilter.h&gt;<br>
=C2=A0#include &lt;grub/safemath.h&gt;<br>
@@ -266,6 +267,12 @@ static grub_err_t<br>
=C2=A0grub_btrfs_read_logical (struct grub_btrfs_data *data,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_disk_addr_t addr, void *buf, grub_size_t size,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0int recursion_depth);<br>
+static grub_err_t<br>
+get_root (struct grub_btrfs_data *data, struct grub_btrfs_key *key,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint64_t *tree, grub_uint8_t *type)=
;<br>
+<br>
+grub_uint64_t<br>
+find_mtab_subvol_tree (const char *path, char **path_in_subvol);<br>
<br>
=C2=A0static grub_err_t<br>
=C2=A0read_sblock (grub_disk_t disk, struct grub_btrfs_superblock *sb)<br>
@@ -1302,9 +1309,26 @@ lookup_root_by_name(struct grub_btrfs_data *data, co=
nst char *path)<br>
=C2=A0 =C2=A0grub_err_t err;<br>
=C2=A0 =C2=A0grub_uint64_t tree =3D 0;<br>
=C2=A0 =C2=A0grub_uint8_t type;<br>
+=C2=A0 grub_uint64_t saved_tree;<br>
=C2=A0 =C2=A0struct grub_btrfs_key key;<br>
<br>
+=C2=A0 if (path[0] =3D=3D &#39;\0&#39;)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 data-&gt;fs_tree =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 err =3D get_root (data, &amp;key, &amp;tree, &amp;type);<br>
+=C2=A0 if (err)<br>
+=C2=A0 =C2=A0 return err;<br>
+<br>
+=C2=A0 saved_tree =3D data-&gt;fs_tree;<br>
+=C2=A0 data-&gt;fs_tree =3D tree;<br>
+<br>
=C2=A0 =C2=A0err =3D find_path (data, path, &amp;key, &amp;tree, &amp;type)=
;<br>
+<br>
+=C2=A0 data-&gt;fs_tree =3D saved_tree;<br>
+<br>
=C2=A0 =C2=A0if (err)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error(GRUB_ERR_FILE_NOT_FOUND, &quot=
;couldn&#39;t locate %s\n&quot;, path);<br>
<br>
@@ -2316,11 +2340,20 @@ grub_btrfs_dir (grub_device_t device, const char *p=
ath,<br>
=C2=A0 =C2=A0grub_uint64_t tree;<br>
=C2=A0 =C2=A0grub_uint8_t type;<br>
=C2=A0 =C2=A0grub_size_t est_size =3D 0;<br>
+=C2=A0 char *new_path =3D NULL;<br>
<br>
=C2=A0 =C2=A0if (!data)<br>
=C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
<br>
-=C2=A0 err =3D find_path (data, path, &amp;key_in, &amp;tree, &amp;type);<=
br>
+=C2=A0 tree =3D find_mtab_subvol_tree (path, &amp;new_path);<br>
+<br>
+=C2=A0 if (tree)<br>
+=C2=A0 =C2=A0 data-&gt;fs_tree =3D tree;<br>
+<br>
+=C2=A0 err =3D find_path (data, new_path ? new_path : path, &amp;key_in, &=
amp;tree, &amp;type);<br>
+=C2=A0 if (new_path)<br>
+=C2=A0 =C2=A0 grub_free (new_path);<br>
+<br>
=C2=A0 =C2=A0if (err)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_btrfs_unmount (data);<br>
@@ -2447,11 +2480,21 @@ grub_btrfs_open (struct grub_file *file, const char=
 *name)<br>
=C2=A0 =C2=A0struct grub_btrfs_inode inode;<br>
=C2=A0 =C2=A0grub_uint8_t type;<br>
=C2=A0 =C2=A0struct grub_btrfs_key key_in;<br>
+=C2=A0 grub_uint64_t tree;<br>
+=C2=A0 char *new_path =3D NULL;<br>
<br>
=C2=A0 =C2=A0if (!data)<br>
=C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
<br>
-=C2=A0 err =3D find_path (data, name, &amp;key_in, &amp;data-&gt;tree, &am=
p;type);<br>
+=C2=A0 tree =3D find_mtab_subvol_tree (name, &amp;new_path);<br>
+<br>
+=C2=A0 if (tree)<br>
+=C2=A0 =C2=A0 data-&gt;fs_tree =3D tree;<br>
+<br>
+=C2=A0 err =3D find_path (data, new_path ? new_path : name, &amp;key_in, &=
amp;data-&gt;tree, &amp;type);<br>
+=C2=A0 if (new_path)<br>
+=C2=A0 =C2=A0 grub_free (new_path);<br>
+<br>
=C2=A0 =C2=A0if (err)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_btrfs_unmount (data);<br>
@@ -2686,6 +2729,150 @@ grub_cmd_btrfs_info (grub_command_t cmd __attribute=
__ ((unused)), int argc,<br>
=C2=A0 =C2=A0return 0;<br>
=C2=A0}<br>
<br>
+struct grub_btrfs_mtab<br>
+{<br>
+=C2=A0 struct grub_btrfs_mtab *next;<br>
+=C2=A0 struct grub_btrfs_mtab **prev;<br>
+=C2=A0 char *path;<br>
+=C2=A0 char *subvol;<br>
+=C2=A0 grub_uint64_t tree;<br>
+};<br>
+<br>
+typedef struct grub_btrfs_mtab* grub_btrfs_mtab_t;<br>
+<br>
+static struct grub_btrfs_mtab *btrfs_mtab;<br>
+<br>
+#define FOR_GRUB_MTAB(var) FOR_LIST_ELEMENTS (var, btrfs_mtab)<br>
+#define FOR_GRUB_MTAB_SAFE(var, next) FOR_LIST_ELEMENTS_SAFE((var), (next)=
, btrfs_mtab)<br>
+<br>
+static void<br>
+add_mountpoint (const char *path, const char *subvol, grub_uint64_t tree)<=
br>
+{<br>
+=C2=A0 grub_btrfs_mtab_t m =3D grub_malloc (sizeof (*m));<br>
+<br>
+=C2=A0 m-&gt;path =3D grub_strdup (path);<br>
+=C2=A0 m-&gt;subvol =3D grub_strdup (subvol);<br>
+=C2=A0 m-&gt;tree =3D tree;<br>
+=C2=A0 grub_list_push (GRUB_AS_LIST_P (&amp;btrfs_mtab), GRUB_AS_LIST (m))=
;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_cmd_btrfs_mount_subvol (grub_command_t cmd __attribute__ ((unused)), =
int argc,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 char=
 **argv)<br>
+{<br>
+=C2=A0 char *devname, *dirname, *subvol;<br>
+=C2=A0 struct grub_btrfs_key key_in;<br>
+=C2=A0 grub_uint8_t type;<br>
+=C2=A0 grub_uint64_t tree;<br>
+=C2=A0 grub_uint64_t saved_tree;<br>
+=C2=A0 grub_err_t err;<br>
+=C2=A0 struct grub_btrfs_data *data =3D NULL;<br>
+=C2=A0 grub_device_t dev =3D NULL;<br>
+<br>
+=C2=A0 if (argc &lt; 3)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;required &lt=
;dev&gt; &lt;dir&gt; and &lt;subvol&gt;&quot;);<br>
+<br>
+=C2=A0 devname =3D grub_file_get_device_name(argv[0]);<br>
+=C2=A0 dev =3D grub_device_open (devname);<br>
+=C2=A0 grub_free (devname);<br>
+<br>
+=C2=A0 if (!dev)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_errno;<br>
+=C2=A0 =C2=A0 =C2=A0 goto err_out;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 dirname =3D argv[1];<br>
+=C2=A0 subvol =3D argv[2];<br>
+<br>
+=C2=A0 data =3D grub_btrfs_mount (dev);<br>
+=C2=A0 if (!data)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_errno;<br>
+=C2=A0 =C2=A0 =C2=A0 goto err_out;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 err =3D find_path (data, dirname, &amp;key_in, &amp;tree, &amp;type=
);<br>
+=C2=A0 if (err)<br>
+=C2=A0 =C2=A0 goto err_out;<br>
+<br>
+=C2=A0 if (type !=3D=C2=A0 GRUB_BTRFS_DIR_ITEM_TYPE_DIRECTORY)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_error (GRUB_ERR_BAD_FILE_TYPE, N_(&quot;=
not a directory&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 goto err_out;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 err =3D get_root (data, &amp;key_in, &amp;tree, &amp;type);<br>
+<br>
+=C2=A0 if (err)<br>
+=C2=A0 =C2=A0 goto err_out;<br>
+<br>
+=C2=A0 saved_tree =3D data-&gt;fs_tree;<br>
+=C2=A0 data-&gt;fs_tree =3D tree;<br>
+=C2=A0 err =3D find_path (data, subvol, &amp;key_in, &amp;tree, &amp;type)=
;<br>
+=C2=A0 data-&gt;fs_tree =3D saved_tree;<br>
+<br>
+=C2=A0 if (err)<br>
+=C2=A0 =C2=A0 goto err_out;<br>
+<br>
+=C2=A0 if (key_in.object_id !=3D grub_cpu_to_le64_compile_time (GRUB_BTRFS=
_OBJECT_ID_CHUNK) || tree =3D=3D 0)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_error (GRUB_ERR_BAD_FILE_TYPE, &quot;%s:=
 not a subvolume\n&quot;, subvol);<br>
+=C2=A0 =C2=A0 =C2=A0 goto err_out;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_btrfs_unmount (data);<br>
+=C2=A0 grub_device_close (dev);<br>
+=C2=A0 add_mountpoint (dirname, subvol, tree);<br>
+<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+<br>
+err_out:<br>
+<br>
+=C2=A0 if (data)<br>
+=C2=A0 =C2=A0 grub_btrfs_unmount (data);<br>
+<br>
+=C2=A0 if (dev)<br>
+=C2=A0 =C2=A0 grub_device_close (dev);<br>
+<br>
+=C2=A0 return err;<br>
+}<br>
+<br>
+grub_uint64_t<br>
+find_mtab_subvol_tree (const char *path, char **path_in_subvol)<br>
+{<br>
+=C2=A0 grub_btrfs_mtab_t m, cm;<br>
+=C2=A0 grub_uint64_t tree;<br>
+<br>
+=C2=A0 if (!path || !path_in_subvol)<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 *path_in_subvol =3D NULL;<br>
+=C2=A0 tree =3D 0;<br>
+=C2=A0 cm =3D NULL;<br>
+<br>
+=C2=A0 FOR_GRUB_MTAB (m)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_strncmp (path, m-&gt;path, grub_strlen (m-&g=
t;path)) =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!cm)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cm =3D m;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_strcmp (m-&gt;path, cm-&=
gt;path) &gt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cm =3D m;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (cm)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 const char *s =3D path + grub_strlen (cm-&gt;path);<b=
r>
+=C2=A0 =C2=A0 =C2=A0 *path_in_subvol =3D (s[0] =3D=3D &#39;\0&#39;) ? grub=
_strdup (&quot;/&quot;) : grub_strdup (s);<br>
+=C2=A0 =C2=A0 =C2=A0 tree =3D cm-&gt;tree;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return tree;<br>
+}<br>
+<br>
=C2=A0static grub_err_t<br>
=C2=A0get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tree,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint64_t objectid, gru=
b_uint64_t offset,<br>
@@ -2892,6 +3079,7 @@ static struct grub_fs grub_btrfs_fs =3D {<br>
=C2=A0};<br>
<br>
=C2=A0static grub_command_t cmd_info;<br>
+static grub_command_t cmd_mount_subvol;<br>
=C2=A0static grub_extcmd_t cmd_list_subvols;<br>
<br>
=C2=A0static char *<br>
@@ -2955,6 +3143,9 @@ GRUB_MOD_INIT (btrfs)<br>
=C2=A0 =C2=A0cmd_info =3D grub_register_command(&quot;btrfs-info&quot;, gru=
b_cmd_btrfs_info,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;DEVICE&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;Print BtrFS info =
about DEVICE.&quot;);<br>
+=C2=A0 cmd_mount_subvol =3D grub_register_command(&quot;btrfs-mount-subvol=
&quot;, grub_cmd_btrfs_mount_subvol,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;DEVICE DIRECTORY SUBVOL=
&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Set btrfs DEVICE the DI=
RECTORY a mountpoint of SUBVOL.&quot;);<br>
=C2=A0 =C2=A0cmd_list_subvols =3D grub_register_extcmd(&quot;btrfs-list-sub=
vols&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0gr=
ub_cmd_btrfs_list_subvols, 0,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&q=
uot;[-p|-n] [-o var] DEVICE&quot;,<br>
diff --git a/grub-core/osdep/linux/getroot.c b/grub-core/osdep/linux/getroo=
t.c<br>
index 7c29b3523..74a48c030 100644<br>
--- a/grub-core/osdep/linux/getroot.c<br>
+++ b/grub-core/osdep/linux/getroot.c<br>
@@ -103,6 +103,14 @@ struct btrfs_ioctl_search_key<br>
=C2=A0 =C2=A0grub_uint32_t unused[9];<br>
=C2=A0};<br>
<br>
+struct btrfs_ioctl_search_header {<br>
+=C2=A0 grub_uint64_t transid;<br>
+=C2=A0 grub_uint64_t objectid;<br>
+=C2=A0 grub_uint64_t offset;<br>
+=C2=A0 grub_uint32_t type;<br>
+=C2=A0 grub_uint32_t len;<br>
+};<br>
+<br>
=C2=A0struct btrfs_ioctl_search_args {<br>
=C2=A0 =C2=A0struct btrfs_ioctl_search_key key;<br>
=C2=A0 =C2=A0grub_uint64_t buf[(4096 - sizeof(struct btrfs_ioctl_search_key=
))<br>
@@ -375,6 +383,109 @@ get_btrfs_fs_prefix (const char *mount_path)<br>
<br>
=C2=A0int use_relative_path_on_btrfs =3D 0;<br>
<br>
+static char *<br>
+get_btrfs_subvol (const char *path)<br>
+{<br>
+=C2=A0 struct btrfs_ioctl_ino_lookup_args args;<br>
+=C2=A0 grub_uint64_t tree_id;<br>
+=C2=A0 int fd =3D -1;<br>
+=C2=A0 char *ret =3D NULL;<br>
+<br>
+=C2=A0 fd =3D open (path, O_RDONLY);<br>
+<br>
+=C2=A0 if (fd &lt; 0)<br>
+=C2=A0 =C2=A0 return NULL;<br>
+<br>
+=C2=A0 memset (&amp;args, 0, sizeof(args));<br>
+=C2=A0 args.objectid =3D GRUB_BTRFS_TREE_ROOT_OBJECTID;<br>
+<br>
+=C2=A0 if (ioctl (fd, BTRFS_IOC_INO_LOOKUP, &amp;args) &lt; 0)<br>
+=C2=A0 =C2=A0 goto error;<br>
+<br>
+=C2=A0 tree_id =3D args.treeid;<br>
+<br>
+=C2=A0 while (tree_id !=3D GRUB_BTRFS_ROOT_VOL_OBJECTID)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 struct btrfs_ioctl_search_args sargs;<br>
+=C2=A0 =C2=A0 =C2=A0 struct grub_btrfs_root_backref *br;<br>
+=C2=A0 =C2=A0 =C2=A0 struct btrfs_ioctl_search_header *search_header;<br>
+=C2=A0 =C2=A0 =C2=A0 char *old;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint16_t len;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint64_t inode_id;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 memset (&amp;sargs, 0, sizeof(sargs));<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 sargs.key.tree_id =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 sargs.key.min_objectid =3D tree_id;<br>
+=C2=A0 =C2=A0 =C2=A0 sargs.key.max_objectid =3D tree_id;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 sargs.key.min_offset =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 sargs.key.max_offset =3D ~0ULL;<br>
+=C2=A0 =C2=A0 =C2=A0 sargs.key.min_transid =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 sargs.key.max_transid =3D ~0ULL;<br>
+=C2=A0 =C2=A0 =C2=A0 sargs.key.min_type =3D GRUB_BTRFS_ITEM_TYPE_ROOT_BACK=
REF;<br>
+=C2=A0 =C2=A0 =C2=A0 sargs.key.max_type =3D GRUB_BTRFS_ITEM_TYPE_ROOT_BACK=
REF;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 sargs.key.nr_items =3D 1;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (ioctl (fd, BTRFS_IOC_TREE_SEARCH, &amp;sargs) &lt=
; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0goto error;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (sargs.key.nr_items =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0goto error;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 search_header =3D (struct btrfs_ioctl_search_header *=
)sargs.buf;<br>
+=C2=A0 =C2=A0 =C2=A0 br =3D (struct grub_btrfs_root_backref *) (search_hea=
der + 1);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 len =3D grub_le_to_cpu16 (br-&gt;n);<br>
+=C2=A0 =C2=A0 =C2=A0 inode_id =3D grub_le_to_cpu64 (br-&gt;inode_id);<br>
+=C2=A0 =C2=A0 =C2=A0 tree_id =3D search_header-&gt;offset;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 old =3D ret;<br>
+=C2=A0 =C2=A0 =C2=A0 ret =3D malloc (len + 1);<br>
+=C2=A0 =C2=A0 =C2=A0 memcpy (ret, br-&gt;name, len);<br>
+=C2=A0 =C2=A0 =C2=A0 ret[len] =3D &#39;\0&#39;;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (inode_id !=3D GRUB_BTRFS_TREE_ROOT_OBJECTID)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *s;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0memset(&amp;args, 0, sizeof(args));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0args.treeid =3D search_header-&gt;offset=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0args.objectid =3D inode_id;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ioctl (fd, BTRFS_IOC_INO_LOOKUP, &am=
p;args) &lt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto error;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0s =3D xasprintf (&quot;%s%s&quot;, <a hr=
ef=3D"http://args.name" rel=3D"noreferrer noreferrer" target=3D"_blank">arg=
s.name</a>, ret);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0free (ret);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D s;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (old)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *s =3D xasprintf (&quot;%s/%s&quot;=
, ret, old);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0free (ret);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0free (old);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D s;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 close (fd);<br>
+=C2=A0 return ret;<br>
+<br>
+error:<br>
+<br>
+=C2=A0 if (fd &gt;=3D 0)<br>
+=C2=A0 =C2=A0 close (fd);<br>
+=C2=A0 if (ret)<br>
+=C2=A0 =C2=A0 free (ret);<br>
+<br>
+=C2=A0 return NULL;<br>
+}<br>
+<br>
+void (*grub_find_root_btrfs_mount_path_hook)(const char *mount_path);<br>
+<br>
=C2=A0char **<br>
=C2=A0grub_find_root_devices_from_mountinfo (const char *dir, char **relroo=
t)<br>
=C2=A0{<br>
@@ -516,12 +627,15 @@ again:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0else if (grub_strcmp (entries[i].fstype, &quot;b=
trfs&quot;) =3D=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D grub_find_root_devices_from_btrf=
s (dir);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fs_prefix =3D get_btrfs_fs_prefix (entri=
es[i].enc_path);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (use_relative_path_on_btrfs)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (fs_prefix)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0free (fs_prefix);<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fs_prefix =3D xstrdup (&qu=
ot;/&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_find_root_btrfs_m=
ount_path_hook)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_find_root_btrf=
s_mount_path_hook (entries[i].enc_path);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fs_prefix =3D get_btrfs_fs=
_prefix (entries[i].enc_path);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0else if (!retry &amp;&amp; grub_strcmp (entries[=
i].fstype, &quot;autofs&quot;) =3D=3D 0)<br>
@@ -1147,6 +1261,34 @@ grub_util_get_grub_dev_os (const char *os_dev)<br>
=C2=A0 =C2=A0return grub_dev;<br>
=C2=A0}<br>
<br>
+<br>
+char *<br>
+grub_util_get_btrfs_subvol (const char *path, char **mount_path)<br>
+{<br>
+=C2=A0 char *mp =3D NULL;<br>
+<br>
+=C2=A0 if (mount_path)<br>
+=C2=A0 =C2=A0 *mount_path =3D NULL;<br>
+<br>
+=C2=A0 auto void<br>
+=C2=A0 mount_path_hook (const char *m)<br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 mp =3D strdup (m);<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 grub_find_root_btrfs_mount_path_hook =3D mount_path_hook;<br>
+=C2=A0 grub_free (grub_find_root_devices_from_mountinfo (path, NULL));<br>
+=C2=A0 grub_find_root_btrfs_mount_path_hook =3D NULL;<br>
+<br>
+=C2=A0 if (!mp)<br>
+=C2=A0 =C2=A0 return NULL;<br>
+<br>
+=C2=A0 if (mount_path)<br>
+=C2=A0 =C2=A0 *mount_path =3D mp;<br>
+<br>
+=C2=A0 return get_btrfs_subvol (mp);<br>
+}<br>
+<br>
=C2=A0char *<br>
=C2=A0grub_make_system_path_relative_to_its_root_os (const char *path)<br>
=C2=A0{<br>
diff --git a/include/grub/emu/getroot.h b/include/grub/emu/getroot.h<br>
index 73fa2d34a..9c642ae3f 100644<br>
--- a/include/grub/emu/getroot.h<br>
+++ b/include/grub/emu/getroot.h<br>
@@ -53,6 +53,11 @@ char **<br>
=C2=A0grub_find_root_devices_from_mountinfo (const char *dir, char **relroo=
t);<br>
=C2=A0#endif<br>
<br>
+#ifdef __linux__<br>
+char *<br>
+grub_util_get_btrfs_subvol (const char *path, char **mount_path);<br>
+#endif<br>
+<br>
=C2=A0/* Devmapper functions provided by getroot_devmapper.c.=C2=A0 */<br>
=C2=A0void<br>
=C2=A0grub_util_pull_devmapper (const char *os_dev);<br>
diff --git a/util/grub-install.c b/util/grub-install.c<br>
index ec3ed4967..d3ec2570d 100644<br>
--- a/util/grub-install.c<br>
+++ b/util/grub-install.c<br>
@@ -1615,6 +1615,55 @@ main (int argc, char *argv[])<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0prefix_drive =3D xasprintf (&quot;(%s)&quot;, gr=
ub_drives[0]);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
+#ifdef __linux__<br>
+<br>
+=C2=A0 if (config.is_suse_btrfs_snapshot_enabled<br>
+=C2=A0 =C2=A0 =C2=A0 &amp;&amp; grub_strncmp(grub_fs-&gt;name, &quot;btrfs=
&quot;, sizeof (&quot;btrfs&quot;) - 1) =3D=3D 0)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 char *subvol =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 char *mount_path =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 char **rootdir_devices =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 char *rootdir_path =3D grub_util_path_concat (2, &quo=
t;/&quot;, rootdir);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_util_is_directory (rootdir_path))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0rootdir_devices =3D grub_guess_root_devices (ro=
otdir_path);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 free (rootdir_path);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (rootdir_devices &amp;&amp; rootdir_devices[0])<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_strcmp (rootdir_devices[0], grub_devic=
es[0]) =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0subvol =3D grub_util_get_btrfs_subvol (p=
latdir, &amp;mount_path);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (subvol &amp;&amp; mount_path)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *def_subvol;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0def_subvol =3D grub_util_get_btrfs_subvo=
l (&quot;/&quot;, NULL);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (def_subvol)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!load_cfg_f)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0load_cfg_f =3D grub=
_util_fopen (load_cfg, &quot;wb&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0have_load_cfg =3D 1;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_strcmp (subvol, d=
ef_subvol) !=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fprintf (load_cfg_f=
, &quot;btrfs-mount-subvol ($root) %s %s\n&quot;, mount_path, subvol);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0free (def_subvol);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 for (curdev =3D rootdir_devices; *curdev; curdev++)<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0free (*curdev);<br>
+=C2=A0 =C2=A0 =C2=A0 if (rootdir_devices)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0free (rootdir_devices);<br>
+=C2=A0 =C2=A0 =C2=A0 if (subvol)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0free (subvol);<br>
+=C2=A0 =C2=A0 =C2=A0 if (mount_path)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0free (mount_path);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+#endif<br>
+<br>
=C2=A0 =C2=A0char mkimage_target[200];<br>
=C2=A0 =C2=A0const char *core_name =3D NULL;<br>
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
</blockquote></div>

--0000000000001ca17b0623e75c46--


--===============7609375327372257840==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7609375327372257840==--

