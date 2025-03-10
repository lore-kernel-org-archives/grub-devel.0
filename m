Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ADE18C282DE
	for <grub-devel@archiver.kernel.org>; Mon, 10 Mar 2025 18:15:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1trheM-0005xD-Ur; Mon, 10 Mar 2025 14:14:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1trheK-0005tU-RY
 for grub-devel@gnu.org; Mon, 10 Mar 2025 14:14:49 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1trheH-0002Zd-Qr
 for grub-devel@gnu.org; Mon, 10 Mar 2025 14:14:48 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-30797730cbdso48214221fa.3
 for <grub-devel@gnu.org>; Mon, 10 Mar 2025 11:14:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1741630482; x=1742235282; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=yZvQ2T1tTpWpbIkRoM3uU1b6Oq1I06wVDZWiNvQCKzs=;
 b=jObyg1uJGg0vsb74a3RTTaCk/llmhvRTZaHdo3+YgTTpith+oSO+uJEIuVDIzc+S3l
 f2/BM+xEB4/WN6+DC7x/KC26NKZ/4YYITId5ws1R7XmfDOMEGAf/0E4xQzQd3kOMrdSC
 Lh7SUpaR+4NeW4bby0AouCRxygyzlghb/LR8Wo6PWoRqVk4jbKzb0OM7DWpGCBultiBQ
 85YQmWIvuqMxDWM1XOQjWj19VyOWTghIlxThcbAA4DL5AyUHSwz/OPldtIeUzemX2TMd
 nTIskoMcfYw/noCfbIPz6E/O4svVq+IkcSpMblFCr50wMNoZIrIEsoYvBcjqkY53WHLn
 Bwkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1741630482; x=1742235282;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=yZvQ2T1tTpWpbIkRoM3uU1b6Oq1I06wVDZWiNvQCKzs=;
 b=WZRL/v5PbkHc4hooF48fybDVD0wn63posfth3vM1XZi8F8K6JC2WiVw8swZqPokqgz
 ftIBkoYAN1oYyQHaMsabTnxUHRFgQbj00vQGpPvsiP/F+wQnxsJuAXdSY9k+phUn5s1D
 74x5gfKYJy0HPtVyo4opCPyQHgpUZ2dtWDCy5kDsshaJ9dtw3GUf62v4WA+bB/nq/DQ2
 mQBpUXNSet4KibmJbpCU+C4hTgiMdWCOvgK4DqcRsU04mrCM8R7vjB8pWhjXroxi7gOI
 DNgzctPrgyQ5ZwItcNgZu67FwT1412YPRhdCnKqrNEUv0vuw5WjGNOHDabp8IaRm6B0+
 EcVA==
X-Gm-Message-State: AOJu0YzxgHLfkWh+rHMNkQ9wKFjEIx10j//vugc+x1iwWJNuhqaJNOXO
 ZipxL2rcjZiQVQgTPuNat4KELn1fY2ntJnXK+J4uK+SxPh8nBRQX5Ctj/cWXuQMq6M5pCR2Yr2L
 0iAhSXqdTS0nPRgOlDEmcJNOdLeI75Q==
X-Gm-Gg: ASbGncvVLIGs++FhN+RJh9v88/FCwgqLBj6EV0kWCwWLrXEaCSqpP4SM11fr7era13b
 Va03RMvbL/BmixqqMtW3DXpr1G/zC86RHnUPmXu8qzu3IVdJbpShdf80tWsx0fnkW4a+tZB1vxY
 u+y5sdKfrzS5VI7YaknKlwxI8/
X-Google-Smtp-Source: AGHT+IEbLZSe+lHEYoxFsdpUSxlQfQnuyxjtTJ4zG2PH6znZSd4pE55XCkKN2L942bhI85cARBjKc7rMmn5PRI/RjOc=
X-Received: by 2002:a2e:a54e:0:b0:30b:f23e:77fb with SMTP id
 38308e7fff4ca-30bf45575ecmr57589521fa.21.1741630482197; Mon, 10 Mar 2025
 11:14:42 -0700 (PDT)
MIME-Version: 1.0
References: <20250310162359.930114-1-stuart.w.hayes@gmail.com>
In-Reply-To: <20250310162359.930114-1-stuart.w.hayes@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 10 Mar 2025 21:14:31 +0300
X-Gm-Features: AQ5f1Jq7oHYW6j6m1aaEC_oJUewboaWkdNb6lmn2EAqFBoduLcgSyxIqTnaU5LY
Message-ID: <CAEaD8JPbd3NdTQSvo1doWReMbS28_SYaA7DW-1tnBzNgMvk05w@mail.gmail.com>
Subject: Re: [PATCH] fs/zfs: Fix a number of memory leaks in ZFS code
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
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
Content-Type: multipart/mixed; boundary="===============8224545095976093220=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8224545095976093220==
Content-Type: multipart/alternative; boundary="00000000000038b36b063000f2cb"

--00000000000038b36b063000f2cb
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM.
Reviewed-By: Vladimir Serbinenko<phcoder@gmail.com>

Le lun. 10 mars 2025, 19:25, Stuart Hayes <stuart.w.hayes@gmail.com> a
=C3=A9crit :

> Without this fix, grub failed to boot linux with "out of memory" after
> trying to run a "search --fs-uuid..." on a system that has 7 ZFS pools
> across about 80 drives.
>
> Signed-off-by: Stuart Hayes <stuart.w.hayes@gmail.com>
> ---
>  grub-core/fs/zfs/zfs.c     | 43 +++++++++++++++++++++++++++++++++-----
>  grub-core/fs/zfs/zfsinfo.c |  5 ++++-
>  2 files changed, 42 insertions(+), 6 deletions(-)
>
> diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
> index 376042631..bff9d0208 100644
> --- a/grub-core/fs/zfs/zfs.c
> +++ b/grub-core/fs/zfs/zfs.c
> @@ -1057,8 +1057,10 @@ check_pool_label (struct grub_zfs_data *data,
>    ZIO_SET_CHECKSUM(&emptycksum, diskdesc->vdev_phys_sector << 9, 0, 0, 0=
);
>    err =3D zio_checksum_verify (emptycksum, ZIO_CHECKSUM_LABEL, endian,
>                              nvlist, VDEV_PHYS_SIZE);
> -  if (err)
> +  if (err) {
> +    grub_free (nvlist);
>      return err;
> +  }
>
>    grub_dprintf ("zfs", "check 2 passed\n");
>
> @@ -1144,8 +1146,10 @@ check_pool_label (struct grub_zfs_data *data,
>    if (original)
>      data->guid =3D poolguid;
>
> -  if (data->guid !=3D poolguid)
> +  if (data->guid !=3D poolguid) {
> +    grub_free (nvlist);
>      return grub_error (GRUB_ERR_BAD_FS, "another zpool");
> +  }
>
>    {
>      char *nv;
> @@ -1186,9 +1190,12 @@ check_pool_label (struct grub_zfs_data *data,
>             {
>               grub_dprintf("zfs","feature missing in
> check_pool_label:%s\n",name);
>               err=3D grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,"
> check_pool_label missing feature '%s' for read",name);
> +             grub_free(features);
> +             grub_free(nvlist);
>               return err;
>             }
>         }
> +      grub_free(features);
>      }
>    grub_dprintf ("zfs", "check 12 passed (feature flags)\n");
>    grub_free (nvlist);
> @@ -2601,6 +2608,7 @@ zap_lookup (dnode_end_t * zap_dnode, const char
> *name, grub_uint64_t *val,
>        return err;
>      }
>
> +  grub_free (zapbuf);
>    return grub_error (GRUB_ERR_BAD_FS, "unknown ZAP type");
>  }
>
> @@ -2671,6 +2679,7 @@ zap_iterate_u64 (dnode_end_t * zap_dnode,
>        grub_free (zapbuf);
>        return ret;
>      }
> +  grub_free (zapbuf);
>    grub_error (GRUB_ERR_BAD_FS, "unknown ZAP type");
>    return 0;
>  }
> @@ -2701,6 +2710,7 @@ zap_iterate (dnode_end_t * zap_dnode,
>    if (block_type =3D=3D ZBT_MICRO)
>      {
>        grub_error (GRUB_ERR_BAD_FS, "micro ZAP where FAT ZAP expected");
> +      grub_free (zapbuf);
>        return 0;
>      }
>    if (block_type =3D=3D ZBT_HEADER)
> @@ -2712,6 +2722,7 @@ zap_iterate (dnode_end_t * zap_dnode,
>        grub_free (zapbuf);
>        return ret;
>      }
> +  grub_free (zapbuf);
>    grub_error (GRUB_ERR_BAD_FS, "unknown ZAP type");
>    return 0;
>  }
> @@ -2785,6 +2796,9 @@ dnode_get (dnode_end_t * mdn, grub_uint64_t objnum,
> grub_uint8_t type,
>      }
>
>    grub_memmove (&(buf->dn), (dnode_phys_t *) dnbuf + idx, DNODE_SIZE);
> +  if (data->dnode_buf =3D=3D 0)
> +         /* dnbuf not used anymore if data->dnode_mdn malloc failed */
> +         grub_free (dnbuf);
>    buf->endian =3D endian;
>    if (type && buf->dn.dn_type !=3D type)
>      return grub_error(GRUB_ERR_BAD_FS, "incorrect dnode type");
> @@ -3436,6 +3450,8 @@ dnode_get_fullpath (const char *fullpath, struct
> subvolume *subvol,
>        if (err)
>         {
>           grub_dprintf ("zfs", "failed here\n");
> +         grub_free (fsname);
> +         grub_free (snapname);
>           return err;
>         }
>
> @@ -3472,8 +3488,11 @@ dnode_get_fullpath (const char *fullpath, struct
> subvolume *subvol,
>        if (!err)
>         err =3D dnode_get (&(data->mos), headobj, 0,
>                          &subvol->mdn, data);
> -      if (!err && subvol->mdn.dn.dn_type !=3D DMU_OT_DSL_DATASET &&
> subvol->mdn.dn.dn_bonustype !=3D DMU_OT_DSL_DATASET)
> +      if (!err && subvol->mdn.dn.dn_type !=3D DMU_OT_DSL_DATASET &&
> subvol->mdn.dn.dn_bonustype !=3D DMU_OT_DSL_DATASET) {
> +       grub_free (fsname);
> +       grub_free (snapname);
>         return grub_error(GRUB_ERR_BAD_FS, "incorrect dataset dnode type"=
);
> +      }
>
>        if (err)
>         {
> @@ -3952,6 +3971,7 @@ grub_zfs_open (struct grub_file *file, const char
> *fsfilename)
>      {
>        void *sahdrp;
>        int hdrsize;
> +      bool free_sahdrp =3D false;
>
>        if (data->dnode.dn.dn_bonuslen !=3D 0)
>         {
> @@ -3964,6 +3984,7 @@ grub_zfs_open (struct grub_file *file, const char
> *fsfilename)
>           err =3D zio_read (bp, data->dnode.endian, &sahdrp, NULL, data);
>           if (err)
>             return err;
> +         free_sahdrp =3D true;
>         }
>        else
>         {
> @@ -3972,6 +3993,8 @@ grub_zfs_open (struct grub_file *file, const char
> *fsfilename)
>
>        hdrsize =3D SA_HDR_SIZE (((sa_hdr_phys_t *) sahdrp));
>        file->size =3D grub_zfs_to_cpu64 (grub_get_unaligned64 ((char *)
> sahdrp + hdrsize + SA_SIZE_OFFSET), data->dnode.endian);
> +      if (free_sahdrp)
> +             grub_free(sahdrp);
>      }
>    else if (data->dnode.dn.dn_bonustype =3D=3D DMU_OT_ZNODE)
>      {
> @@ -4157,6 +4180,7 @@ fill_fs_info (struct grub_dirhook_info *info,
>      {
>        void *sahdrp;
>        int hdrsize;
> +      bool free_sahdrp =3D false;
>
>        if (dn.dn.dn_bonuslen !=3D 0)
>         {
> @@ -4169,6 +4193,7 @@ fill_fs_info (struct grub_dirhook_info *info,
>           err =3D zio_read (bp, dn.endian, &sahdrp, NULL, data);
>           if (err)
>             return err;
> +         free_sahdrp =3D true;
>         }
>        else
>         {
> @@ -4179,6 +4204,8 @@ fill_fs_info (struct grub_dirhook_info *info,
>        hdrsize =3D SA_HDR_SIZE (((sa_hdr_phys_t *) sahdrp));
>        info->mtimeset =3D 1;
>        info->mtime =3D grub_zfs_to_cpu64 (grub_get_unaligned64 ((char *)
> sahdrp + hdrsize + SA_MTIME_OFFSET), dn.endian);
> +      if (free_sahdrp)
> +        grub_free (sahdrp);
>      }
>
>    if (dn.dn.dn_bonustype =3D=3D DMU_OT_ZNODE)
> @@ -4210,6 +4237,7 @@ iterate_zap (const char *name, grub_uint64_t val,
> struct grub_zfs_dir_ctx *ctx)
>      {
>        void *sahdrp;
>        int hdrsize;
> +      bool free_sahdrp =3D false;
>
>        if (dn.dn.dn_bonuslen !=3D 0)
>         {
> @@ -4225,6 +4253,7 @@ iterate_zap (const char *name, grub_uint64_t val,
> struct grub_zfs_dir_ctx *ctx)
>               grub_print_error ();
>               return 0;
>             }
> +         free_sahdrp =3D true;
>         }
>        else
>         {
> @@ -4237,6 +4266,8 @@ iterate_zap (const char *name, grub_uint64_t val,
> struct grub_zfs_dir_ctx *ctx)
>        info.mtimeset =3D 1;
>        info.mtime =3D grub_zfs_to_cpu64 (grub_get_unaligned64 ((char *)
> sahdrp + hdrsize + SA_MTIME_OFFSET), dn.endian);
>        info.case_insensitive =3D ctx->data->subvol.case_insensitive;
> +      if (free_sahdrp)
> +       grub_free (sahdrp);
>      }
>
>    if (dn.dn.dn_bonustype =3D=3D DMU_OT_ZNODE)
> @@ -4448,7 +4479,7 @@ check_mos_features(dnode_phys_t
> *mosmdn_phys,grub_zfs_endian_t endian,struct gru
>    dnode_end_t dn,mosmdn;
>    mzap_phys_t* mzp;
>    grub_zfs_endian_t endianzap;
> -  int size;
> +  int size, ret;
>    grub_memmove(&(mosmdn.dn),mosmdn_phys,sizeof(dnode_phys_t));
>    mosmdn.endian=3Dendian;
>    errnum =3D dnode_get(&mosmdn, DMU_POOL_DIRECTORY_OBJECT,
> @@ -4474,7 +4505,9 @@ check_mos_features(dnode_phys_t
> *mosmdn_phys,grub_zfs_endian_t endian,struct gru
>      return errnum;
>
>    size =3D grub_zfs_to_cpu16 (dn.dn.dn_datablkszsec, dn.endian) <<
> SPA_MINBLOCKSHIFT;
> -  return mzap_iterate (mzp,endianzap, size, check_feature,NULL);
> +  ret =3D mzap_iterate (mzp,endianzap, size, check_feature,NULL);
> +  grub_free(mzp);
> +  return ret;
>  }
>
>
> diff --git a/grub-core/fs/zfs/zfsinfo.c b/grub-core/fs/zfs/zfsinfo.c
> index c8a28acf5..31d767bbd 100644
> --- a/grub-core/fs/zfs/zfsinfo.c
> +++ b/grub-core/fs/zfs/zfsinfo.c
> @@ -379,14 +379,17 @@ grub_cmd_zfs_bootfs (grub_command_t cmd
> __attribute__ ((unused)), int argc,
>
>    grub_device_close (dev);
>
> -  if (err)
> +  if (err) {
> +    grub_free (nvlist);
>      return err;
> +  }
>
>    poolname =3D grub_zfs_nvlist_lookup_string (nvlist,
> ZPOOL_CONFIG_POOL_NAME);
>    if (!poolname)
>      {
>        if (!grub_errno)
>         grub_error (GRUB_ERR_BAD_FS, "No poolname found");
> +      grub_free (nvlist);
>        return grub_errno;
>      }
>
> --
> 2.39.3
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000038b36b063000f2cb
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">LGTM.<div dir=3D"auto">Reviewed-By: Vladimir Serbinenko&l=
t;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</div></div=
><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" clas=
s=3D"gmail_attr">Le lun. 10 mars 2025, 19:25, Stuart Hayes &lt;<a href=3D"m=
ailto:stuart.w.hayes@gmail.com">stuart.w.hayes@gmail.com</a>&gt; a =C3=A9cr=
it=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">Without this fix, grub fa=
iled to boot linux with &quot;out of memory&quot; after<br>
trying to run a &quot;search --fs-uuid...&quot; on a system that has 7 ZFS =
pools<br>
across about 80 drives.<br>
<br>
Signed-off-by: Stuart Hayes &lt;<a href=3D"mailto:stuart.w.hayes@gmail.com"=
 target=3D"_blank" rel=3D"noreferrer">stuart.w.hayes@gmail.com</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/zfs/zfs.c=C2=A0 =C2=A0 =C2=A0| 43 ++++++++++++++++++++++=
+++++++++++-----<br>
=C2=A0grub-core/fs/zfs/zfsinfo.c |=C2=A0 5 ++++-<br>
=C2=A02 files changed, 42 insertions(+), 6 deletions(-)<br>
<br>
diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c<br>
index 376042631..bff9d0208 100644<br>
--- a/grub-core/fs/zfs/zfs.c<br>
+++ b/grub-core/fs/zfs/zfs.c<br>
@@ -1057,8 +1057,10 @@ check_pool_label (struct grub_zfs_data *data,<br>
=C2=A0 =C2=A0ZIO_SET_CHECKSUM(&amp;emptycksum, diskdesc-&gt;vdev_phys_secto=
r &lt;&lt; 9, 0, 0, 0);<br>
=C2=A0 =C2=A0err =3D zio_checksum_verify (emptycksum, ZIO_CHECKSUM_LABEL, e=
ndian,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0nvlist, VDEV_PHYS_SIZE);<br>
-=C2=A0 if (err)<br>
+=C2=A0 if (err) {<br>
+=C2=A0 =C2=A0 grub_free (nvlist);<br>
=C2=A0 =C2=A0 =C2=A0return err;<br>
+=C2=A0 }<br>
<br>
=C2=A0 =C2=A0grub_dprintf (&quot;zfs&quot;, &quot;check 2 passed\n&quot;);<=
br>
<br>
@@ -1144,8 +1146,10 @@ check_pool_label (struct grub_zfs_data *data,<br>
=C2=A0 =C2=A0if (original)<br>
=C2=A0 =C2=A0 =C2=A0data-&gt;guid =3D poolguid;<br>
<br>
-=C2=A0 if (data-&gt;guid !=3D poolguid)<br>
+=C2=A0 if (data-&gt;guid !=3D poolguid) {<br>
+=C2=A0 =C2=A0 grub_free (nvlist);<br>
=C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_FS, &quot;another zpool=
&quot;);<br>
+=C2=A0 }<br>
<br>
=C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0char *nv;<br>
@@ -1186,9 +1190,12 @@ check_pool_label (struct grub_zfs_data *data,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;zfs&quo=
t;,&quot;feature missing in check_pool_label:%s\n&quot;,name);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err=3D grub_error (GRUB_ER=
R_NOT_IMPLEMENTED_YET,&quot; check_pool_label missing feature &#39;%s&#39; =
for read&quot;,name);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free(features);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free(nvlist);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free(features);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0grub_dprintf (&quot;zfs&quot;, &quot;check 12 passed (feature =
flags)\n&quot;);<br>
=C2=A0 =C2=A0grub_free (nvlist);<br>
@@ -2601,6 +2608,7 @@ zap_lookup (dnode_end_t * zap_dnode, const char *name=
, grub_uint64_t *val,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
+=C2=A0 grub_free (zapbuf);<br>
=C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_FS, &quot;unknown ZAP type&quo=
t;);<br>
=C2=A0}<br>
<br>
@@ -2671,6 +2679,7 @@ zap_iterate_u64 (dnode_end_t * zap_dnode,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (zapbuf);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return ret;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 grub_free (zapbuf);<br>
=C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_FS, &quot;unknown ZAP type&quot;);<br=
>
=C2=A0 =C2=A0return 0;<br>
=C2=A0}<br>
@@ -2701,6 +2710,7 @@ zap_iterate (dnode_end_t * zap_dnode,<br>
=C2=A0 =C2=A0if (block_type =3D=3D ZBT_MICRO)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_FS, &quot;micro ZAP whe=
re FAT ZAP expected&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (zapbuf);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0if (block_type =3D=3D ZBT_HEADER)<br>
@@ -2712,6 +2722,7 @@ zap_iterate (dnode_end_t * zap_dnode,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (zapbuf);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return ret;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 grub_free (zapbuf);<br>
=C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_FS, &quot;unknown ZAP type&quot;);<br=
>
=C2=A0 =C2=A0return 0;<br>
=C2=A0}<br>
@@ -2785,6 +2796,9 @@ dnode_get (dnode_end_t * mdn, grub_uint64_t objnum, g=
rub_uint8_t type,<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0grub_memmove (&amp;(buf-&gt;dn), (dnode_phys_t *) dnbuf + idx,=
 DNODE_SIZE);<br>
+=C2=A0 if (data-&gt;dnode_buf =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* dnbuf not used anymore if data-&gt;dn=
ode_mdn malloc failed */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (dnbuf);<br>
=C2=A0 =C2=A0buf-&gt;endian =3D endian;<br>
=C2=A0 =C2=A0if (type &amp;&amp; buf-&gt;dn.dn_type !=3D type)<br>
=C2=A0 =C2=A0 =C2=A0return grub_error(GRUB_ERR_BAD_FS, &quot;incorrect dnod=
e type&quot;);<br>
@@ -3436,6 +3450,8 @@ dnode_get_fullpath (const char *fullpath, struct subv=
olume *subvol,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;zfs&quot;, &quot;fai=
led here\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (fsname);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (snapname);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
@@ -3472,8 +3488,11 @@ dnode_get_fullpath (const char *fullpath, struct sub=
volume *subvol,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!err)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D dnode_get (&amp;(data-&gt;mos), headobj=
, 0,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&amp;subvol-&gt;mdn, data);<br>
-=C2=A0 =C2=A0 =C2=A0 if (!err &amp;&amp; subvol-&gt;mdn.dn.dn_type !=3D DM=
U_OT_DSL_DATASET &amp;&amp; subvol-&gt;mdn.dn.dn_bonustype !=3D DMU_OT_DSL_=
DATASET)<br>
+=C2=A0 =C2=A0 =C2=A0 if (!err &amp;&amp; subvol-&gt;mdn.dn.dn_type !=3D DM=
U_OT_DSL_DATASET &amp;&amp; subvol-&gt;mdn.dn.dn_bonustype !=3D DMU_OT_DSL_=
DATASET) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (fsname);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (snapname);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error(GRUB_ERR_BAD_FS, &quot;incorr=
ect dataset dnode type&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
@@ -3952,6 +3971,7 @@ grub_zfs_open (struct grub_file *file, const char *fs=
filename)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0void *sahdrp;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0int hdrsize;<br>
+=C2=A0 =C2=A0 =C2=A0 bool free_sahdrp =3D false;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (data-&gt;dnode.dn.dn_bonuslen !=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
@@ -3964,6 +3984,7 @@ grub_zfs_open (struct grub_file *file, const char *fs=
filename)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D zio_read (bp, data-&gt;dnode.end=
ian, &amp;sahdrp, NULL, data);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0free_sahdrp =3D true;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
@@ -3972,6 +3993,8 @@ grub_zfs_open (struct grub_file *file, const char *fs=
filename)<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0hdrsize =3D SA_HDR_SIZE (((sa_hdr_phys_t *) sahd=
rp));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0file-&gt;size =3D grub_zfs_to_cpu64 (grub_get_un=
aligned64 ((char *) sahdrp + hdrsize + SA_SIZE_OFFSET), data-&gt;dnode.endi=
an);<br>
+=C2=A0 =C2=A0 =C2=A0 if (free_sahdrp)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free(sahdrp);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0else if (data-&gt;dnode.dn.dn_bonustype =3D=3D DMU_OT_ZNODE)<b=
r>
=C2=A0 =C2=A0 =C2=A0{<br>
@@ -4157,6 +4180,7 @@ fill_fs_info (struct grub_dirhook_info *info,<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0void *sahdrp;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0int hdrsize;<br>
+=C2=A0 =C2=A0 =C2=A0 bool free_sahdrp =3D false;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (dn.dn.dn_bonuslen !=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
@@ -4169,6 +4193,7 @@ fill_fs_info (struct grub_dirhook_info *info,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D zio_read (bp, dn.endian, &amp;sa=
hdrp, NULL, data);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0free_sahdrp =3D true;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
@@ -4179,6 +4204,8 @@ fill_fs_info (struct grub_dirhook_info *info,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0hdrsize =3D SA_HDR_SIZE (((sa_hdr_phys_t *) sahd=
rp));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0info-&gt;mtimeset =3D 1;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0info-&gt;mtime =3D grub_zfs_to_cpu64 (grub_get_u=
naligned64 ((char *) sahdrp + hdrsize + SA_MTIME_OFFSET), dn.endian);<br>
+=C2=A0 =C2=A0 =C2=A0 if (free_sahdrp)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (sahdrp);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0if (dn.dn.dn_bonustype =3D=3D DMU_OT_ZNODE)<br>
@@ -4210,6 +4237,7 @@ iterate_zap (const char *name, grub_uint64_t val, str=
uct grub_zfs_dir_ctx *ctx)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0void *sahdrp;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0int hdrsize;<br>
+=C2=A0 =C2=A0 =C2=A0 bool free_sahdrp =3D false;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (dn.dn.dn_bonuslen !=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
@@ -4225,6 +4253,7 @@ iterate_zap (const char *name, grub_uint64_t val, str=
uct grub_zfs_dir_ctx *ctx)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_print_error ();<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0free_sahdrp =3D true;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
@@ -4237,6 +4266,8 @@ iterate_zap (const char *name, grub_uint64_t val, str=
uct grub_zfs_dir_ctx *ctx)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0info.mtimeset =3D 1;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0info.mtime =3D grub_zfs_to_cpu64 (grub_get_unali=
gned64 ((char *) sahdrp + hdrsize + SA_MTIME_OFFSET), dn.endian);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0info.case_insensitive =3D ctx-&gt;data-&gt;subvo=
l.case_insensitive;<br>
+=C2=A0 =C2=A0 =C2=A0 if (free_sahdrp)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (sahdrp);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0if (dn.dn.dn_bonustype =3D=3D DMU_OT_ZNODE)<br>
@@ -4448,7 +4479,7 @@ check_mos_features(dnode_phys_t *mosmdn_phys,grub_zfs=
_endian_t endian,struct gru<br>
=C2=A0 =C2=A0dnode_end_t dn,mosmdn;<br>
=C2=A0 =C2=A0mzap_phys_t* mzp;<br>
=C2=A0 =C2=A0grub_zfs_endian_t endianzap;<br>
-=C2=A0 int size;<br>
+=C2=A0 int size, ret;<br>
=C2=A0 =C2=A0grub_memmove(&amp;(mosmdn.dn),mosmdn_phys,sizeof(dnode_phys_t)=
);<br>
=C2=A0 =C2=A0mosmdn.endian=3Dendian;<br>
=C2=A0 =C2=A0errnum =3D dnode_get(&amp;mosmdn, DMU_POOL_DIRECTORY_OBJECT,<b=
r>
@@ -4474,7 +4505,9 @@ check_mos_features(dnode_phys_t *mosmdn_phys,grub_zfs=
_endian_t endian,struct gru<br>
=C2=A0 =C2=A0 =C2=A0return errnum;<br>
<br>
=C2=A0 =C2=A0size =3D grub_zfs_to_cpu16 (dn.dn.dn_datablkszsec, dn.endian) =
&lt;&lt; SPA_MINBLOCKSHIFT;<br>
-=C2=A0 return mzap_iterate (mzp,endianzap, size, check_feature,NULL);<br>
+=C2=A0 ret =3D mzap_iterate (mzp,endianzap, size, check_feature,NULL);<br>
+=C2=A0 grub_free(mzp);<br>
+=C2=A0 return ret;<br>
=C2=A0}<br>
<br>
<br>
diff --git a/grub-core/fs/zfs/zfsinfo.c b/grub-core/fs/zfs/zfsinfo.c<br>
index c8a28acf5..31d767bbd 100644<br>
--- a/grub-core/fs/zfs/zfsinfo.c<br>
+++ b/grub-core/fs/zfs/zfsinfo.c<br>
@@ -379,14 +379,17 @@ grub_cmd_zfs_bootfs (grub_command_t cmd __attribute__=
 ((unused)), int argc,<br>
<br>
=C2=A0 =C2=A0grub_device_close (dev);<br>
<br>
-=C2=A0 if (err)<br>
+=C2=A0 if (err) {<br>
+=C2=A0 =C2=A0 grub_free (nvlist);<br>
=C2=A0 =C2=A0 =C2=A0return err;<br>
+=C2=A0 }<br>
<br>
=C2=A0 =C2=A0poolname =3D grub_zfs_nvlist_lookup_string (nvlist, ZPOOL_CONF=
IG_POOL_NAME);<br>
=C2=A0 =C2=A0if (!poolname)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!grub_errno)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_BAD_FS, &quot;No poolname =
found&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (nvlist);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
-- <br>
2.39.3<br>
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

--00000000000038b36b063000f2cb--


--===============8224545095976093220==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8224545095976093220==--

