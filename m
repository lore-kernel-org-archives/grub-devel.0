Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D8DA6EE6457
	for <grub-devel@archiver.kernel.org>; Fri, 15 Sep 2023 13:24:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qh8nQ-0000QJ-Dr; Fri, 15 Sep 2023 09:23:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qh8nO-0000Ms-3j
 for grub-devel@gnu.org; Fri, 15 Sep 2023 09:23:42 -0400
Received: from mail-ua1-x92b.google.com ([2607:f8b0:4864:20::92b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qh8nL-00070x-K9
 for grub-devel@gnu.org; Fri, 15 Sep 2023 09:23:41 -0400
Received: by mail-ua1-x92b.google.com with SMTP id
 a1e0cc1a2514c-7a8b839fc0aso28417241.3
 for <grub-devel@gnu.org>; Fri, 15 Sep 2023 06:23:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1694784218; x=1695389018; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=bDij9qBjKqwaHkjD4deHxoC3WGp2XPYHNiTkluSlD/M=;
 b=UU9u7UJoVsUwSxy7i8MewbwD662+UNFCaMzPMXbsk+SM00sdj+gPoa94Cmm3xdgNyo
 SXgMUSM7Q5+XIpDBuAAMvAhxt18R2K7wylQOsUqFggBSMOOCyFFiA/vnAI3y2PROxXzn
 ttz+tqp5GtQee6dB+EzRq9M2qkZo7s06KAzyGoUqLSVwxXlBpkJCBzP6cv3oRSOOL2zN
 pICW/jxQxJriyf7UFzjjajqXoPaLrtFWVxYTtGY983Lpm1wxdnlu4Ckqi+Bk/ikGv1lu
 TaNro0qM6K3AIAH6dN7YS1iaTJ7Sb1d3V9OEzwi6blZ64RjNY76+BPyT+PyRoJ4kzT2x
 QiQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1694784218; x=1695389018;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=bDij9qBjKqwaHkjD4deHxoC3WGp2XPYHNiTkluSlD/M=;
 b=NiY9OK2pUWYwJDQJOGgRXDg7gQwXVwHJ+0b89h3+XQZzriiBF8qJdXRweKwTaJevCT
 xJeeXODjHD6X4nlEP/BK5SAKxH4US7Ih7b4rafS6JSltLiDW9Gt6KIggPNfASZ8/OrD0
 lKC5tUM5FhRmE0pManHy88ZTqGxFC6v+Jf8TVshc8fWcy5r1rvfxvCPRqKldqOicfLLM
 3Z5ZvbI2RMDrqncxdfz+7AHm7C2o1fxFQMV2LgQPIwH5O+92vtf8doaKgyVzyteGn55D
 DODQM1Du54FZQH17h9HhO4VWdnW2vupEfd0Dp/4jA0xt6M+vo+oZexTxBwOac78SzN3B
 zTRQ==
X-Gm-Message-State: AOJu0YxA3qY6J0tgiatQUhECSqZDVRPKFt2tVyZHOEfDZA2cJ++YF7yE
 NbGhGJuA4c6a0bjEmdjBaLKeZ6rKFcT/pXvCBkHrI/4+qztVTg==
X-Google-Smtp-Source: AGHT+IHacH8D9wxQatl+GRu+1Xt3hAER7spXckZmjM+T+R4UZneBIH40LLdmV5uAppGaOWNmdz3jE2mOo2DX27TW+JU=
X-Received: by 2002:a1f:6d04:0:b0:48d:ae0:c53 with SMTP id
 i4-20020a1f6d04000000b0048d0ae00c53mr1448080vkc.10.1694784217998; 
 Fri, 15 Sep 2023 06:23:37 -0700 (PDT)
MIME-Version: 1.0
References: <20230915041041.28315-1-nuxi@vault24.org>
In-Reply-To: <20230915041041.28315-1-nuxi@vault24.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 15 Sep 2023 15:23:23 +0200
Message-ID: <CAEaD8JMn9f6_0YCh2DYTNOddi5rXYYNRV0iQM2ArpP27TVs5mA@mail.gmail.com>
Subject: Re: [PATCH] Fix XFS directory extent parsing
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::92b;
 envelope-from=phcoder@gmail.com; helo=mail-ua1-x92b.google.com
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
Content-Type: multipart/mixed; boundary="===============8752643116012285647=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8752643116012285647==
Content-Type: multipart/alternative; boundary="00000000000048ec7b060565b3d3"

--00000000000048ec7b060565b3d3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Can you remove pure whitespace changes?
Few comments inline but otherwise looks good

Le ven. 15 sept. 2023, 06:12, Jon DeVree <nuxi@vault24.org> a =C3=A9crit :

> The XFS directory entry parsing code has never been completely correct
> for extent based directories. The parser correctly handles the case
> where the directory is contained in a single extent, but then mistakenly
> assumes the data blocks for the multiple extent case are each identical
> to the single extent case. The difference in the format of the data
> blocks between the two cases is tiny enough that its gone unnoticed for
> a very long time.
>
> A recent change introduced some additional bounds checking into the XFS
> parser. Like GRUB's existing parser, it is correct for the single extent
> case but incorrect for the multiple extent case. When parsing a
> directory with multiple extents, this new bounds checking is sometimes
> (but not always) tripped and triggers an "invalid XFS diretory entry"
> error. This probably would have continued to go unnoticed but the
> /boot/grub/<arch> directory is large enough that it often has multiple
> extents.
>
> The difference between the two cases is that when there are multiple
> extents, the data blocks do not contain a trailer nor do they contain
> any leaf information. That information is stored in a separate set of
> extents dedicated to just the leaf information. These extents come after
> the directory entry extents and are not included in the inode size. So
> the existing parser already ignores the leaf extents.
>
> The only reason to read the trailer/leaf information at all is so that
> the parser can avoid misinterpreting that data as directory entries. So
> this updates the parser as follows:
>
> For the single extent case the parser doesn't change much:
> 1. Read the size of the leaf information from the trailer
> 2. Set the end pointer for the parser to the start of the leaf
>    information. (The previous bounds checking set the end pointer to the
>    start of the trailer, so this is actually a small improvement.)
> 3. Set the entries variable to the expected number of directory entries.
>
> For the multiple extent case:
> 1. Set the end pointer to the end of the block.
> 2. Do not set up the entries variable. Figuring out how many entries are
>    in each individual block is complex and does not seem worth it when
>    it appears to be safe to just iterate over the entire block.
>
> Notes:
> * When there is only one extent there will only ever be one block. If
>   more than one block is required then XFS will always switch to holding
>   leaf information in a separate extent.
> * B-tree based directories seems to be parsed properly by the same code
>   that handles multiple extents. This is unlikely to ever occur within
>   /boot though because its only used when there are an extremely large
>   number of directory entries.
>
> Fixes: ef7850c75 (fs/xfs: Fix issues found while fuzzing the XFS
> filesystem)
> Fixes: b2499b29c (Adds support for the XFS filesystem.)
> Fixes: https://savannah.gnu.org/bugs/?64376
>
> Signed-off-by: Jon DeVree <nuxi@vault24.org>
> ---
>  grub-core/fs/xfs.c | 59 ++++++++++++++++++++++++++++++++--------------
>  1 file changed, 41 insertions(+), 18 deletions(-)
>
> diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
> index b91cd32b4..69dfb1df9 100644
> --- a/grub-core/fs/xfs.c
> +++ b/grub-core/fs/xfs.c
> @@ -223,6 +223,12 @@ struct grub_xfs_inode
>  /* Size of struct grub_xfs_inode v2, up to unused4 member included. */
>  #define XFS_V2_INODE_SIZE      (XFS_V3_INODE_SIZE - 76)
>
> +struct grub_xfs_dir_leaf_entry
> +{
> +  grub_uint32_t hashval;
> +  grub_uint32_t address;
> +} GRUB_PACKED;
> +
>  struct grub_xfs_dirblock_tail
>  {
>    grub_uint32_t leaf_count;
> @@ -859,11 +865,11 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
>         grub_ssize_t numread;
>         char *dirblock;
>         grub_uint64_t blk;
> -        int dirblk_size, dirblk_log2;
> +       int dirblk_size, dirblk_log2;
>
> -        dirblk_log2 =3D (dir->data->sblock.log2_bsize
> -                       + dir->data->sblock.log2_dirblk);
> -        dirblk_size =3D 1 << dirblk_log2;
> +       dirblk_log2 =3D (dir->data->sblock.log2_bsize
> +                      + dir->data->sblock.log2_dirblk);
> +       dirblk_size =3D 1 << dirblk_log2;
>
>         dirblock =3D grub_malloc (dirblk_size);
>         if (! dirblock)
> @@ -877,9 +883,8 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
>           {
>             struct grub_xfs_dir2_entry *direntry =3D
>                                         grub_xfs_first_de(dir->data,
> dirblock);
> -           int entries;
> -           struct grub_xfs_dirblock_tail *tail =3D
> -                                       grub_xfs_dir_tail(dir->data,
> dirblock);
> +           int entries =3D -1;
> +           char *end =3D dirblock + dirblk_size;
>

Is grub_xfs_dir_tail still used? If not we can remove it

>
>             numread =3D grub_xfs_read_file (dir, 0, 0,
>                                           blk << dirblk_log2,
> @@ -890,14 +895,27 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
>                 return 0;
>               }
>
> -           entries =3D (grub_be_to_cpu32 (tail->leaf_count)
> -                      - grub_be_to_cpu32 (tail->leaf_stale));
> +           /* leaf and tail information are only in the data block if th=
e
> number
> +            * of extents is 1 */
> +           if (grub_be_to_cpu32 (dir->inode.nextents) =3D=3D 1)
> +             {
> +               struct grub_xfs_dirblock_tail *tail =3D
> +
> grub_xfs_dir_tail(dir->data, dirblock);
> +               end =3D (char *)tail;
>
> -           if (!entries)
> -             continue;
> +               /* subtract the space used by leaf nodes */
> +               end -=3D grub_be_to_cpu32 (tail->leaf_count) *
> +                      sizeof (struct grub_xfs_dir_leaf_entry);
> +
> +               entries =3D (grub_be_to_cpu32 (tail->leaf_count)
> +                          - grub_be_to_cpu32 (tail->leaf_stale));
> +
> +               if (!entries)
> +                 continue;
> +             }
>
>             /* Iterate over all entries within this block.  */
> -           while ((char *)direntry < (char *)tail)
> +           while ((char *)direntry < (char *)end)
>               {
>                 grub_uint8_t *freetag;
>                 char *filename;
> @@ -917,7 +935,7 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
>                   }
>
>                 filename =3D (char *)(direntry + 1);
> -               if (filename + direntry->len - 1 > (char *) tail)
> +               if (filename + direntry->len - 1 > (char *) end)
>                   return grub_error (GRUB_ERR_BAD_FS, "invalid XFS
> directory entry");
>
>                 /* The byte after the filename is for the filetype,
> padding, or
> @@ -931,11 +949,16 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
>                     return 1;
>                   }
>
> -               /* Check if last direntry in this block is
> -                  reached.  */
> -               entries--;
> -               if (!entries)
> -                 break;
> +               /* the expected number of directory entries is only
> tracked for the
> +                * single extent case */
> +               if (grub_be_to_cpu32 (dir->inode.nextents) =3D=3D 1)
>
Small nit : byte-swap the const using grub_cpu_to_be32_compile_time rather
than the value.

> +                 {
> +                   /* Check if last direntry in this block is
> +                      reached.  */
> +                   entries--;
> +                   if (!entries)
> +                     break;
> +                 }
>
>                 /* Select the next directory entry.  */
>                 direntry =3D grub_xfs_next_de(dir->data, direntry);
> --
> 2.40.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000048ec7b060565b3d3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Can you remove pure whitespace changes?</div><div di=
r=3D"auto">Few comments inline but otherwise looks good<br><br><div class=
=3D"gmail_quote" dir=3D"auto"><div dir=3D"ltr" class=3D"gmail_attr">Le ven.=
 15 sept. 2023, 06:12, Jon DeVree &lt;<a href=3D"mailto:nuxi@vault24.org">n=
uxi@vault24.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">The XFS directory entry parsing code has never been completely cor=
rect<br>
for extent based directories. The parser correctly handles the case<br>
where the directory is contained in a single extent, but then mistakenly<br=
>
assumes the data blocks for the multiple extent case are each identical<br>
to the single extent case. The difference in the format of the data<br>
blocks between the two cases is tiny enough that its gone unnoticed for<br>
a very long time.<br>
<br>
A recent change introduced some additional bounds checking into the XFS<br>
parser. Like GRUB&#39;s existing parser, it is correct for the single exten=
t<br>
case but incorrect for the multiple extent case. When parsing a<br>
directory with multiple extents, this new bounds checking is sometimes<br>
(but not always) tripped and triggers an &quot;invalid XFS diretory entry&q=
uot;<br>
error. This probably would have continued to go unnoticed but the<br>
/boot/grub/&lt;arch&gt; directory is large enough that it often has multipl=
e<br>
extents.<br>
<br>
The difference between the two cases is that when there are multiple<br>
extents, the data blocks do not contain a trailer nor do they contain<br>
any leaf information. That information is stored in a separate set of<br>
extents dedicated to just the leaf information. These extents come after<br=
>
the directory entry extents and are not included in the inode size. So<br>
the existing parser already ignores the leaf extents.<br>
<br>
The only reason to read the trailer/leaf information at all is so that<br>
the parser can avoid misinterpreting that data as directory entries. So<br>
this updates the parser as follows:<br>
<br>
For the single extent case the parser doesn&#39;t change much:<br>
1. Read the size of the leaf information from the trailer<br>
2. Set the end pointer for the parser to the start of the leaf<br>
=C2=A0 =C2=A0information. (The previous bounds checking set the end pointer=
 to the<br>
=C2=A0 =C2=A0start of the trailer, so this is actually a small improvement.=
)<br>
3. Set the entries variable to the expected number of directory entries.<br=
>
<br>
For the multiple extent case:<br>
1. Set the end pointer to the end of the block.<br>
2. Do not set up the entries variable. Figuring out how many entries are<br=
>
=C2=A0 =C2=A0in each individual block is complex and does not seem worth it=
 when<br>
=C2=A0 =C2=A0it appears to be safe to just iterate over the entire block.<b=
r>
<br>
Notes:<br>
* When there is only one extent there will only ever be one block. If<br>
=C2=A0 more than one block is required then XFS will always switch to holdi=
ng<br>
=C2=A0 leaf information in a separate extent.<br>
* B-tree based directories seems to be parsed properly by the same code<br>
=C2=A0 that handles multiple extents. This is unlikely to ever occur within=
<br>
=C2=A0 /boot though because its only used when there are an extremely large=
<br>
=C2=A0 number of directory entries.<br>
<br>
Fixes: ef7850c75 (fs/xfs: Fix issues found while fuzzing the XFS filesystem=
)<br>
Fixes: b2499b29c (Adds support for the XFS filesystem.)<br>
Fixes: <a href=3D"https://savannah.gnu.org/bugs/?64376" rel=3D"noreferrer n=
oreferrer" target=3D"_blank">https://savannah.gnu.org/bugs/?64376</a><br>
<br>
Signed-off-by: Jon DeVree &lt;<a href=3D"mailto:nuxi@vault24.org" target=3D=
"_blank" rel=3D"noreferrer">nuxi@vault24.org</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/xfs.c | 59 ++++++++++++++++++++++++++++++++-------------=
-<br>
=C2=A01 file changed, 41 insertions(+), 18 deletions(-)<br>
<br>
diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c<br>
index b91cd32b4..69dfb1df9 100644<br>
--- a/grub-core/fs/xfs.c<br>
+++ b/grub-core/fs/xfs.c<br>
@@ -223,6 +223,12 @@ struct grub_xfs_inode<br>
=C2=A0/* Size of struct grub_xfs_inode v2, up to unused4 member included. *=
/<br>
=C2=A0#define XFS_V2_INODE_SIZE=C2=A0 =C2=A0 =C2=A0 (XFS_V3_INODE_SIZE - 76=
)<br>
<br>
+struct grub_xfs_dir_leaf_entry<br>
+{<br>
+=C2=A0 grub_uint32_t hashval;<br>
+=C2=A0 grub_uint32_t address;<br>
+} GRUB_PACKED;<br>
+<br>
=C2=A0struct grub_xfs_dirblock_tail<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_uint32_t leaf_count;<br>
@@ -859,11 +865,11 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_ssize_t numread;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 char *dirblock;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t blk;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 int dirblk_size, dirblk_log2;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0int dirblk_size, dirblk_log2;<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 dirblk_log2 =3D (dir-&gt;data-&gt;sblock.log2_=
bsize<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0+ dir-&gt;data-&gt;sblock.log2_dirblk);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 dirblk_size =3D 1 &lt;&lt; dirblk_log2;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0dirblk_log2 =3D (dir-&gt;data-&gt;sblock.log2_b=
size<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 + dir-&gt;data-&gt;sblock.log2_dirblk);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0dirblk_size =3D 1 &lt;&lt; dirblk_log2;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 dirblock =3D grub_malloc (dirblk_size);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (! dirblock)<br>
@@ -877,9 +883,8 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_xfs_dir2_entry *diren=
try =3D<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_xfs=
_first_de(dir-&gt;data, dirblock);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int entries;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_xfs_dirblock_tail *ta=
il =3D<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_xfs_=
dir_tail(dir-&gt;data, dirblock);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int entries =3D -1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D dirblock + dirblk_s=
ize;<br></blockquote></div></div><div dir=3D"auto"><br></div><div dir=3D"au=
to">Is grub_xfs_dir_tail still used? If not we can remove it</div><div dir=
=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 numread =3D grub_xfs_read_file (d=
ir, 0, 0,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 b=
lk &lt;&lt; dirblk_log2,<br>
@@ -890,14 +895,27 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0entries =3D (grub_be_to_cpu32 (ta=
il-&gt;leaf_count)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 - grub_be_to_cpu32 (tail-&gt;leaf_stale));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* leaf and tail information are =
only in the data block if the number<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * of extents is 1 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_be_to_cpu32 (dir-&gt;ino=
de.nextents) =3D=3D 1)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_xfs_dir=
block_tail *tail =3D<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 grub_xfs_dir_tail(dir-&gt;data, dirblock);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0end =3D (char *)tai=
l;<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!entries)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* subtract the spa=
ce used by leaf nodes */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0end -=3D grub_be_to=
_cpu32 (tail-&gt;leaf_count) *<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 sizeof (struct grub_xfs_dir_leaf_entry);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0entries =3D (grub_b=
e_to_cpu32 (tail-&gt;leaf_count)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 - grub_be_to_cpu32 (tail-&gt;leaf_stale));<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!entries)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Iterate over all entries withi=
n this block.=C2=A0 */<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0while ((char *)direntry &lt; (cha=
r *)tail)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0while ((char *)direntry &lt; (cha=
r *)end)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint8_t *freet=
ag;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 char *filename;<br>
@@ -917,7 +935,7 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 filename =3D (char =
*)(direntry + 1);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (filename + dire=
ntry-&gt;len - 1 &gt; (char *) tail)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (filename + dire=
ntry-&gt;len - 1 &gt; (char *) end)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_=
error (GRUB_ERR_BAD_FS, &quot;invalid XFS directory entry&quot;);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* The byte after t=
he filename is for the filetype, padding, or<br>
@@ -931,11 +949,16 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 retur=
n 1;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Check if last di=
rentry in this block is<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 reached.=C2=
=A0 */<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0entries--;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!entries)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* the expected num=
ber of directory entries is only tracked for the<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * single extent ca=
se */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_be_to_cpu3=
2 (dir-&gt;inode.nextents) =3D=3D 1)<br></blockquote></div></div><div dir=
=3D"auto">Small nit : byte-swap the const using grub_cpu_to_be32_compile_ti=
me rather than the value.</div><div dir=3D"auto"><div class=3D"gmail_quote"=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Ch=
eck if last direntry in this block is<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 reached.=C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0entri=
es--;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!=
entries)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Select the next =
directory entry.=C2=A0 */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 direntry =3D grub_x=
fs_next_de(dir-&gt;data, direntry);<br>
-- <br>
2.40.1<br>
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

--00000000000048ec7b060565b3d3--


--===============8752643116012285647==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8752643116012285647==--

