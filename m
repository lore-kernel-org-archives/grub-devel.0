Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 232B8C04FFE
	for <grub-devel@archiver.kernel.org>; Mon, 29 Apr 2024 14:16:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s1RnB-0007Nj-5p; Mon, 29 Apr 2024 10:15:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s1Rn8-0007N6-VE
 for grub-devel@gnu.org; Mon, 29 Apr 2024 10:15:39 -0400
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s1Rn6-0008Jf-Gw
 for grub-devel@gnu.org; Mon, 29 Apr 2024 10:15:38 -0400
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-2df848f9325so30566261fa.1
 for <grub-devel@gnu.org>; Mon, 29 Apr 2024 07:15:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1714400133; x=1715004933; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=vXeVPXfnS6AwAKGR9Hn6uAfvBygaIOWI+rAfMPr7ME0=;
 b=K0cwtUVnlsd9Q+EwX7yotT/yMN4dsTzXExYj+9ixpKAy/ryrPOF8WdBUEGXzh5MvAx
 WLE/ko4Ih0RD/uWaBK88tPCsU7/6K3Q7w9ptNN53f8qKXzHStdJ/bI0XA4eJcPRoSZAe
 Om4I1hXfqrgs2aI0NHqaxKRLa9jXt7aNEfPTZETMtAdM9Neq8w5Ik68laI4887DtUAqB
 U2aahD2oDJB0RI/rX3N4aOXHfE7demYjnaxC7Xq8NSnPMrU+HGjxSAdqGMXUqqg9iDOK
 Vv0a7cLzkLK+I9ziXEJyIw6ph/qairQaG00l6Wb5DnOXQld1otFw7GTPu4erLU66I5o3
 nYYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714400133; x=1715004933;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=vXeVPXfnS6AwAKGR9Hn6uAfvBygaIOWI+rAfMPr7ME0=;
 b=Qf61KgU5eSyTBu+SLJCiD2Gw+seoBnCynQB88wfaf5szwllh8hO9N3UPTYADhsh6i9
 +Y7ZfmapOeWWbE7bLDzhE/v0UTMSCdJweKUJDyzFw3KmwOtyybjI0K5/ehWNZOURL8YU
 FXXAWxF+ac54uv5OhJcaUddMLUDMEs2eIDN6ZoueV5H+SXoq3Yp+o1a5U9FaGW7FDEvb
 gXtvhkv9K5Za/K1AmfZxkQdxiFB5VNoTH7J/jr6nyk27KT+F+Chy5dhbV4Z11lm9Uwhn
 j1QBKT4mz1C8z2Y30L7zThqb6OoLIAitHzIsutzIOvWNCzoS91YbUCrwqwpptvOkcazV
 dVGg==
X-Gm-Message-State: AOJu0YwaeE+KGftkY3o1TXvtUw9vQZVZF1sip0/xWaS32YjQiuy6bmQh
 Yvy/pV2v3qJPaR5BfzE8P0eIJel3fAuPkMPKU4hkOCn0IRp8TLK+IfSyeUNh3Y85d2fmeSCnhtl
 xypXw+sCij9FA9yrAW6eO8TzT6XJaTRxFLtlHZcAv
X-Google-Smtp-Source: AGHT+IFMdC54vMrKC3cum3mtVij9A0r4ewhzCh6IDAqRS8y1E4iOHuU5MDxbj1Y57BiRB0AEZredNAypU1NBE0xZMU0=
X-Received: by 2002:a2e:a28f:0:b0:2df:6e6d:2c22 with SMTP id
 k15-20020a2ea28f000000b002df6e6d2c22mr6991864lja.47.1714400132442; Mon, 29
 Apr 2024 07:15:32 -0700 (PDT)
MIME-Version: 1.0
References: <20240424093019.1865982-1-zhaoyifan@sjtu.edu.cn>
 <20240424093019.1865982-2-zhaoyifan@sjtu.edu.cn>
In-Reply-To: <20240424093019.1865982-2-zhaoyifan@sjtu.edu.cn>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 29 Apr 2024 17:15:19 +0300
Message-ID: <CAEaD8JMEdA8aYevQ_h+u=GSxMszrDe8hJxsu+Edy9F39WPFcMQ@mail.gmail.com>
Subject: Re: [PATCH v8 1/2] fs/erofs: Add support for EROFS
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
Content-Type: multipart/mixed; boundary="===============3013234061027490100=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3013234061027490100==
Content-Type: multipart/alternative; boundary="000000000000e5b44f06173ce276"

--000000000000e5b44f06173ce276
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Generally looks good. Few comments. I have missed part of discussion, so
point me to relevant parts of it if I miss something that's already been
discussed

Le mer. 24 avr. 2024, 14:31, Yifan Zhao <zhaoyifan@sjtu.edu.cn> a =C3=A9cri=
t :
De qq,

> +  struct grub_erofs_super *sb =3D &node->data->sb;
> +
> +  return (grub_le_to_cpu32 (sb->meta_blkaddr) << sb->log2_blksz) +
> (node->ino << EROFS_ISLOTBITS);
>
Here you have an overflow. You shift 32-bit value and so it's shifted as
32-bit and only then it's implicitly cast to 64-bit. You need an explicit
cast before shift but after bytesesp for meta_blkaddr.

+}
> +
> +static grub_err_t
> +erofs_read_inode (struct grub_erofs_data *data, grub_fshelp_node_t node)
> +{
> +  struct grub_erofs_inode_compact *dic;
> +  grub_err_t err;
> +  grub_uint16_t i_format;
> +  grub_uint64_t addr =3D erofs_iloc (node);
> +
> +  dic =3D (struct grub_erofs_inode_compact *) &node->inode;
>
Why not use union member here?


> +static grub_uint64_t
> +erofs_inode_file_size (grub_fshelp_node_t node)
> +{
> +  struct grub_erofs_inode_compact *dic =3D (struct grub_erofs_inode_comp=
act
> *) &node->inode;
>
Ditto

>
>
+  grub_uint32_t blocksz =3D erofs_blocksz (node->data);
> +
> +  file_size =3D erofs_inode_file_size (node);
> +  nblocks =3D (file_size + blocksz - 1) >> node->data->sb.log2_blksz;
> +  lastblk =3D nblocks - tailendpacking;
> +
> +  map->m_flags =3D EROFS_MAP_MAPPED;
> +
> +  if (map->m_la < (lastblk * blocksz))
>
Is this multiplication checked somewhere?

+    {
> +      if (grub_mul (grub_le_to_cpu32 (node->inode.i_u.raw_blkaddr),
> blocksz, &map->m_pa) ||
>
Missing cast to 64-bit.

+         grub_add (map->m_pa, map->m_la, &map->m_pa))
> +       return GRUB_ERR_OUT_OF_RANGE;
>
It looks like you miss a grub_error

+      if (grub_sub (lastblk * blocksz, map->m_la, &map->m_plen))
>
Ditto

> +       return GRUB_ERR_OUT_OF_RANGE;
>
Ditto. I stop reviewing this particular construct

+    }
> +  else if (tailendpacking)
> +    {
> +      if (grub_add (erofs_iloc (node), erofs_inode_size (node),
> &map->m_pa) ||
> +         grub_add (map->m_pa, erofs_inode_xattr_ibody_size (node),
> &map->m_pa) ||
> +         grub_add (map->m_pa, map->m_la % blocksz, &map->m_pa))
> +       return GRUB_ERR_OUT_OF_RANGE;
> +      if (grub_sub (file_size, map->m_la, &map->m_plen))
> +       return GRUB_ERR_OUT_OF_RANGE;
> +
> +      if (((map->m_pa % blocksz) + map->m_plen) > blocksz)
>
Addition not checked. If there is a reason it can't overflow even if FS is
maliciously corrupted, please add it in the comment

>
>
> +  pos =3D ALIGN_UP (pos, unit);
>
Potential overflow if pos is only slightly under it's limit.

+  if (grub_add (pos, chunknr * unit, &pos))
>
Does this multiplication need verification?

> +
> +  if (chunk_format & EROFS_CHUNK_FORMAT_INDEXES)
> +    {
> +      struct grub_erofs_inode_chunk_index idx;
> +      grub_uint32_t blkaddr;
>
I recommend making it 64-bit to avoid casts

> +       {
> +         map->m_pa =3D blkaddr << node->data->sb.log2_blksz;
>
Overflow again.

> +       {
> +         map->m_pa =3D blkaddr << node->data->sb.log2_blksz;
>
Overflow

> +
> +      eend =3D grub_min (offset + size, map.m_la + map.m_llen);
>
Where is it checked that m_la+m_llen don't overflow? It can be checked when
you read in the  map it should be trimmed or error-out

> +  file_size =3D erofs_inode_file_size (dir);
> +  buf =3D grub_malloc (blocksz);
> +  if (!buf)
> +    {
> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
>

No need for grub_error: malloc already does it.

> +         else
> +           de_namelen =3D grub_le_to_cpu16 (de[1].nameoff) - nameoff;
>

 This needs a check that it's not negative

> +
>
+  err =3D grub_disk_read (disk, EROFS_SUPER_OFFSET >> GRUB_DISK_SECTOR_BIT=
S,
> 0,
> +                       sizeof (sb), &sb);
> +  if (grub_errno =3D=3D GRUB_ERR_OUT_OF_RANGE)
> +    grub_error (GRUB_ERR_BAD_FS, "not a valid erofs filesystem");
>
OUT_OF_RANGE is already treated the same asBAD_FS in context of opening a
file

>
> +  if (!data)
> +    {
> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
>
Ditto

> +static grub_ssize_t
> +grub_erofs_read (grub_file_t file, char *buf, grub_size_t len)
> +{
> +  struct grub_erofs_data *data =3D file->data;
> +  struct grub_fshelp_node *inode =3D &data->inode;
> +  grub_off_t off =3D file->offset;
> +  grub_uint64_t ret =3D 0, file_size;
> +  grub_err_t err;
> +
> +  if (!inode->inode_loaded)
> +    {
> +      err =3D erofs_read_inode (data, inode);
> +      if (err !=3D GRUB_ERR_NONE)
> +       {
> +         grub_error (GRUB_ERR_IO, "cannot read @ inode %"
> PRIuGRUB_UINT64_T, inode->ino);
>
Any reason to transform error? This could be something else than I/O error.
Why not just propagate it?


> +
> +  err =3D erofs_read_raw_data (inode, (grub_uint8_t *) buf, len, off, &r=
et);
> +  if (err !=3D GRUB_ERR_NONE)
> +    {
> +      grub_error (GRUB_ERR_IO, "cannot read file @ inode %"
> PRIuGRUB_UINT64_T, inode->ino);
>
Again, I propose to just propagate underlying error.


>
> +grub_size_t
> +grub_strnlen (const char *s, grub_size_t n)
>
Already said in a different email

--000000000000e5b44f06173ce276
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"auto"><div>Generally looks good. Few comments.=
 I have missed part of discussion, so point me to relevant parts of it if I=
 miss something that&#39;s already been discussed<br><br><div class=3D"gmai=
l_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 24 avr. 2024, 14:31,=
 Yifan Zhao &lt;<a href=3D"mailto:zhaoyifan@sjtu.edu.cn" rel=3D"noreferrer =
noreferrer" target=3D"_blank">zhaoyifan@sjtu.edu.cn</a>&gt; a =C3=A9crit=C2=
=A0: De qq,</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 struct grub_erofs_super *sb =3D &amp;node-&gt;data-&gt;sb;<br>
+<br>
+=C2=A0 return (grub_le_to_cpu32 (sb-&gt;meta_blkaddr) &lt;&lt; sb-&gt;log2=
_blksz) + (node-&gt;ino &lt;&lt; EROFS_ISLOTBITS);<br></blockquote></div></=
div><div dir=3D"auto">Here you have an overflow. You shift 32-bit value and=
 so it&#39;s shifted as 32-bit and only then it&#39;s implicitly cast to 64=
-bit. You need an explicit cast before shift but after bytesesp for meta_bl=
kaddr.</div><div dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gma=
il_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bord=
er-left:1px #ccc solid;padding-left:1ex">
+}<br>
+<br>
+static grub_err_t<br>
+erofs_read_inode (struct grub_erofs_data *data, grub_fshelp_node_t node)<b=
r>
+{<br>
+=C2=A0 struct grub_erofs_inode_compact *dic;<br>
+=C2=A0 grub_err_t err;<br>
+=C2=A0 grub_uint16_t i_format;<br>
+=C2=A0 grub_uint64_t addr =3D erofs_iloc (node);<br>
+<br>
+=C2=A0 dic =3D (struct grub_erofs_inode_compact *) &amp;node-&gt;inode;<br=
></blockquote></div></div><div dir=3D"auto">Why not use union member here?=
=C2=A0</div><div dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gma=
il_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bord=
er-left:1px #ccc solid;padding-left:1ex"><br>
+static grub_uint64_t<br>
+erofs_inode_file_size (grub_fshelp_node_t node)<br>
+{<br>
+=C2=A0 struct grub_erofs_inode_compact *dic =3D (struct grub_erofs_inode_c=
ompact *) &amp;node-&gt;inode;<br></blockquote></div></div><div dir=3D"auto=
">Ditto</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex"><br></blockquote></div></div><div dir=3D"auto"><br></div><div=
 dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 grub_uint32_t blocksz =3D erofs_blocksz (node-&gt;data);<br>
+<br>
+=C2=A0 file_size =3D erofs_inode_file_size (node);<br>
+=C2=A0 nblocks =3D (file_size + blocksz - 1) &gt;&gt; node-&gt;data-&gt;sb=
.log2_blksz;<br>
+=C2=A0 lastblk =3D nblocks - tailendpacking;<br>
+<br>
+=C2=A0 map-&gt;m_flags =3D EROFS_MAP_MAPPED;<br>
+<br>
+=C2=A0 if (map-&gt;m_la &lt; (lastblk * blocksz))<br></blockquote></div></=
div><div dir=3D"auto">Is this multiplication checked somewhere?=C2=A0</div>=
<div dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_quote"><b=
lockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px =
#ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_mul (grub_le_to_cpu32 (node-&gt;inode.i_u.ra=
w_blkaddr), blocksz, &amp;map-&gt;m_pa) ||<br></blockquote></div></div><div=
 dir=3D"auto">Missing cast to 64-bit.</div><div dir=3D"auto"><br></div><div=
 dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_add (map-&gt;m_pa, map-&gt;m_la, &a=
mp;map-&gt;m_pa))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_OUT_OF_RANGE;<br></blockquote><=
/div></div><div dir=3D"auto">It looks like you miss a grub_error</div><div =
dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_quote"><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 if (grub_sub (lastblk * blocksz, map-&gt;m_la, &amp;m=
ap-&gt;m_plen))<br></blockquote></div></div><div dir=3D"auto">Ditto</div><d=
iv dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_OUT_OF_RANGE;<br></blockquote><=
/div></div><div dir=3D"auto">Ditto. I stop reviewing this particular constr=
uct</div><div dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_=
quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-=
left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else if (tailendpacking)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_add (erofs_iloc (node), erofs_inode_size (no=
de), &amp;map-&gt;m_pa) ||<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_add (map-&gt;m_pa, erofs_inode_xatt=
r_ibody_size (node), &amp;map-&gt;m_pa) ||<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_add (map-&gt;m_pa, map-&gt;m_la % b=
locksz, &amp;map-&gt;m_pa))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_OUT_OF_RANGE;<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_sub (file_size, map-&gt;m_la, &amp;map-&gt;m=
_plen))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_OUT_OF_RANGE;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (((map-&gt;m_pa % blocksz) + map-&gt;m_plen) &gt; =
blocksz)<br></blockquote></div></div><div dir=3D"auto">Addition not checked=
. If there is a reason it can&#39;t overflow even if FS is maliciously corr=
upted, please add it in the comment</div><div dir=3D"auto"><div class=3D"gm=
ail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bor=
der-left:1px #ccc solid;padding-left:1ex"><br><br>
+=C2=A0 pos =3D ALIGN_UP (pos, unit);<br></blockquote></div></div><div dir=
=3D"auto">Potential overflow if pos is only slightly under it&#39;s limit.<=
/div><div dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_quot=
e"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left=
:1px #ccc solid;padding-left:1ex">
+=C2=A0 if (grub_add (pos, chunknr * unit, &amp;pos))<br></blockquote></div=
></div><div dir=3D"auto">Does this multiplication need verification?</div><=
div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+<br>
+=C2=A0 if (chunk_format &amp; EROFS_CHUNK_FORMAT_INDEXES)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 struct grub_erofs_inode_chunk_index idx;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint32_t blkaddr;<br></blockquote></div></div><d=
iv dir=3D"auto">I recommend making it 64-bit to avoid casts</div><div dir=
=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0map-&gt;m_pa =3D blkaddr &lt;&lt; node-&=
gt;data-&gt;sb.log2_blksz;<br></blockquote><div>Overflow again.=C2=A0</div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0map-&gt;m_pa =3D blkaddr &lt;&lt; node-&=
gt;data-&gt;sb.log2_blksz;<br></blockquote><div>Overflow=C2=A0</div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">+<br>
+=C2=A0 =C2=A0 =C2=A0 eend =3D grub_min (offset + size, map.m_la + map.m_ll=
en);<br></blockquote><div>Where is it checked that m_la+m_llen don&#39;t ov=
erflow? It can be checked when you read in the=C2=A0 map it should be trimm=
ed or error-out</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">+=C2=A0 file_size =3D e=
rofs_inode_file_size (dir);<br>
+=C2=A0 buf =3D grub_malloc (blocksz);<br>
+=C2=A0 if (!buf)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_OUT_OF_MEMORY, &quot;out of memo=
ry&quot;);<br></blockquote><div><br></div><div>No need for grub_error: mall=
oc already does it.</div><blockquote class=3D"gmail_quote" style=3D"margin:=
0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">+=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0de_namelen =3D grub_le_to_cpu16 (=
de[1].nameoff) - nameoff;<br></blockquote><div><br></div><div>=C2=A0This ne=
eds a check that it&#39;s not negative</div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">=
+<br></blockquote><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 err =3D grub_disk_read (disk, EROFS_SUPER_OFFSET &gt;&gt; GRUB_DISK=
_SECTOR_BITS, 0,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0sizeof (sb), &amp;sb);<br>
+=C2=A0 if (grub_errno =3D=3D GRUB_ERR_OUT_OF_RANGE)<br>
+=C2=A0 =C2=A0 grub_error (GRUB_ERR_BAD_FS, &quot;not a valid erofs filesys=
tem&quot;);<br></blockquote><div>OUT_OF_RANGE is already treated the same a=
sBAD_FS in context of opening a file=C2=A0</div><blockquote class=3D"gmail_=
quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1=
ex"><br>
+=C2=A0 if (!data)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_OUT_OF_MEMORY, &quot;out of memo=
ry&quot;);<br></blockquote><div>Ditto</div><blockquote class=3D"gmail_quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">+=
static grub_ssize_t<br>
+grub_erofs_read (grub_file_t file, char *buf, grub_size_t len)<br>
+{<br>
+=C2=A0 struct grub_erofs_data *data =3D file-&gt;data;<br>
+=C2=A0 struct grub_fshelp_node *inode =3D &amp;data-&gt;inode;<br>
+=C2=A0 grub_off_t off =3D file-&gt;offset;<br>
+=C2=A0 grub_uint64_t ret =3D 0, file_size;<br>
+=C2=A0 grub_err_t err;<br>
+<br>
+=C2=A0 if (!inode-&gt;inode_loaded)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D erofs_read_inode (data, inode);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_IO, &quot;cannot re=
ad @ inode %&quot; PRIuGRUB_UINT64_T, inode-&gt;ino);<br></blockquote><div>=
Any reason to transform error? This could be something else than I/O error.=
 Why not just propagate it?</div><div>=C2=A0</div><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex">+<br>
+=C2=A0 err =3D erofs_read_raw_data (inode, (grub_uint8_t *) buf, len, off,=
 &amp;ret);<br>
+=C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_IO, &quot;cannot read file @ ino=
de %&quot; PRIuGRUB_UINT64_T, inode-&gt;ino);<br></blockquote><div>Again, I=
 propose to just propagate underlying error.</div><div>=C2=A0</div><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc s=
olid;padding-left:1ex">
<br>
+grub_size_t<br>
+grub_strnlen (const char *s, grub_size_t n)<br></blockquote><div>Already s=
aid in a different email</div></div></div></div>
</div>

--000000000000e5b44f06173ce276--


--===============3013234061027490100==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3013234061027490100==--

