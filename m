Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ppcNu-00083K-E4
	for mharc-grub-devel@gnu.org; Thu, 20 Apr 2023 18:04:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ppcNs-00082i-Dt
 for grub-devel@gnu.org; Thu, 20 Apr 2023 18:04:08 -0400
Received: from mail-yb1-xb2d.google.com ([2607:f8b0:4864:20::b2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1ppcNq-00060i-C2
 for grub-devel@gnu.org; Thu, 20 Apr 2023 18:04:08 -0400
Received: by mail-yb1-xb2d.google.com with SMTP id
 3f1490d57ef6-b8f51500a82so1034752276.2
 for <grub-devel@gnu.org>; Thu, 20 Apr 2023 15:04:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1682028245; x=1684620245;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=KGk8BcmU/oTAL3o5+6XSyEVQJOfr8AE7dXz79eNF6+o=;
 b=GUrH4ua9kw6KKNEAYFSXuPXymj0MR2dzJ69TtDPChd7lcGhfXGhBf/ppO34NgIO4Kk
 rXu6mmawucMi9aVFQtz1kk1E+f24Tj3NjMaebYuDaGEIacPrkWEWr6C5PSN+D37LZ3Yu
 63LIOWCRIYiZ9FaeIe/tWxz1Ie3b9J8N8BjRRy5GDL5dLL/qXnc1IY9DCUoExVmn9Jxm
 Tx96z473LkVtdxIviNiy4Mu0meVToBqkdq+SEgUESW1Pm1uOpFRAD4eSfCAZ1u4+akT9
 G4WHxWoN5S6Tnru0KUC7AVWYE1su3HhlQueICkRMaKiOD0Cm3lIfQPIqcsQIwqgRkJvb
 n23w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1682028245; x=1684620245;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=KGk8BcmU/oTAL3o5+6XSyEVQJOfr8AE7dXz79eNF6+o=;
 b=O554B/o/WJvbDJ6b7HOJYxoXmu1Bvcv0W6jOSSKfZVCVValbZRL4JdhbdgwlfECZ11
 4tvoepg+s7CDuAZh4j4Q4Hg0dnbbBwoJvbmWFo1Jif7VOhjunITw6ESE+AsCSt/j9jXc
 IJqPMh+J1lbM1ojxzmdguPeZx9C0D0LVr/0uFZ5+wrpy/yU5JwhPT+98lCGfXJJ6QRso
 SWQ63/e7zS7Jv1YiwoXuThXOIn9f54eu2V+8Ixyn2RTO5n0kieovJ7Pk8La/XkmHEEzF
 Cle7nB4QxZCsrDBvbMiGh+5rFG8lcbq/BJP5fjmQ3oFniDLAYsIbcBtSHAUJJnqSp4l1
 cSfg==
X-Gm-Message-State: AAQBX9eskLnT4frf/7WUGC6T5XM0TiCizxMvARKo//6QDgSmio7IsMvg
 CjRiBnwfoAk4lOGP3EIx21i3tyCe1BP0TcVfzPEBIkvbmto=
X-Google-Smtp-Source: AKy350ZxQ+HUXPhZTtAL4jMqrK4MsP/b2fv9YCQnQIL48L0V9Pp5RYb6hYlhsmAc930cFEH7Lg+YRIwoyDfmtnKdYJg=
X-Received: by 2002:a25:e097:0:b0:b8f:48ef:7d89 with SMTP id
 x145-20020a25e097000000b00b8f48ef7d89mr708146ybg.6.1682028244632; Thu, 20 Apr
 2023 15:04:04 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1682012254.git.lidong.chen@oracle.com>
 <e17fca727581b527721fdf6ff704de4a0b8b73bb.1682012254.git.lidong.chen@oracle.com>
In-Reply-To: <e17fca727581b527721fdf6ff704de4a0b8b73bb.1682012254.git.lidong.chen@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 21 Apr 2023 00:03:52 +0200
Message-ID: <CAEaD8JO4gVQDD7hi4+ZZdf1iwpW9CJDZ2rL+oaTexXKVuGr22g@mail.gmail.com>
Subject: Re: [PATCH 4/4] fs/hfsplus: Mark error strings for translation
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: daniel.kiper@oracle.com, lidong.chen@oracle.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2d;
 envelope-from=phcoder@gmail.com; helo=mail-yb1-xb2d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Thu, 20 Apr 2023 22:04:08 -0000

Is there any reason to translate those strings? They refer to deep
HFS+ structures and problems and to common people they are meaningless
even in their language. And someone in IT is likely to understand
those concepts in English. I wouldn't know a word for "extent" in my
native language. And those errors are very rare as they indicate a
corrupted FS in the files GRUB cares about. OTOH translating them
requires a lot of effort on translator's side for little benefit. They
were not forgotten. They were not marked for translation on purpose.
If we mark all errors for translation we will make our already large
list of strings 10x larger and 90% of it are hyper-obscure error
conditions. Error conditions are translated only if they are likely to
occur and indicate a resolution direction like "linux command needs to
be run before initrd command"

On Thu, Apr 20, 2023 at 8:00=E2=80=AFPM Lidong Chen <lidong.chen@oracle.com=
> wrote:
>
> Signed-off-by: Lidong Chen <lidong.chen@oracle.com>
> ---
>  grub-core/fs/hfsplus.c | 30 +++++++++++++++---------------
>  1 file changed, 15 insertions(+), 15 deletions(-)
>
> diff --git a/grub-core/fs/hfsplus.c b/grub-core/fs/hfsplus.c
> index cf13e8a63..f91af1477 100644
> --- a/grub-core/fs/hfsplus.c
> +++ b/grub-core/fs/hfsplus.c
> @@ -179,7 +179,7 @@ grub_hfsplus_read_block (grub_fshelp_node_t node, gru=
b_disk_addr_t fileblock)
>        if (node->fileid =3D=3D GRUB_HFSPLUS_FILEID_OVERFLOW)
>         {
>           grub_error (GRUB_ERR_READ_ERROR,
> -                     "extra extents found in an extend overflow file");
> +                     N_("extra extents found in an extend overflow file"=
));
>           break;
>         }
>
> @@ -190,7 +190,7 @@ grub_hfsplus_read_block (grub_fshelp_node_t node, gru=
b_disk_addr_t fileblock)
>        if (!node->data->extoverflow_tree_ready)
>         {
>           grub_error (GRUB_ERR_BAD_FS,
> -                     "attempted to read extent overflow tree before load=
ing");
> +                     N_("attempted to read extent overflow tree before l=
oading"));
>           break;
>         }
>
> @@ -205,8 +205,8 @@ grub_hfsplus_read_block (grub_fshelp_node_t node, gru=
b_disk_addr_t fileblock)
>           || !nnode)
>         {
>           grub_error (GRUB_ERR_READ_ERROR,
> -                     "no block found for the file id 0x%x and the block"
> -                     " offset 0x%" PRIuGRUB_UINT64_T,
> +                     N_("no block found for the file id 0x%x and the blo=
ck"
> +                     " offset 0x%" PRIuGRUB_UINT64_T),
>                       node->fileid, fileblock);
>           break;
>         }
> @@ -277,7 +277,7 @@ grub_hfsplus_mount (grub_disk_t disk)
>        /* See if there's an embedded HFS+ filesystem.  */
>        if (grub_be_to_cpu16 (volheader.hfs.embed_sig) !=3D GRUB_HFSPLUS_M=
AGIC)
>         {
> -         grub_error (GRUB_ERR_BAD_FS, "not a HFS+ filesystem");
> +         grub_error (GRUB_ERR_BAD_FS, N_("not a HFS+ filesystem"));
>           goto fail;
>         }
>
> @@ -303,7 +303,7 @@ grub_hfsplus_mount (grub_disk_t disk)
>        || ((volheader.hfsplus.blksize & (volheader.hfsplus.blksize - 1)) =
!=3D 0)
>        || grub_be_to_cpu32 (volheader.hfsplus.blksize) < GRUB_DISK_SECTOR=
_SIZE)
>      {
> -      grub_error (GRUB_ERR_BAD_FS, "not a HFS+ filesystem");
> +      grub_error (GRUB_ERR_BAD_FS, N_("not a HFS+ filesystem"));
>        goto fail;
>      }
>
> @@ -358,7 +358,7 @@ grub_hfsplus_mount (grub_disk_t disk)
>
>    if (data->catalog_tree.nodesize < 2)
>      {
> -      grub_error (GRUB_ERR_BAD_FS, "invalid catalog node size");
> +      grub_error (GRUB_ERR_BAD_FS, N_("invalid catalog node size"));
>        goto fail;
>      }
>
> @@ -378,7 +378,7 @@ grub_hfsplus_mount (grub_disk_t disk)
>
>    if (data->extoverflow_tree.nodesize < 2)
>      {
> -      grub_error (GRUB_ERR_BAD_FS, "invalid extents overflow node size")=
;
> +      grub_error (GRUB_ERR_BAD_FS, N_("invalid extents overflow node siz=
e"));
>        goto fail;
>      }
>
> @@ -406,7 +406,7 @@ grub_hfsplus_mount (grub_disk_t disk)
>   fail:
>
>    if (grub_errno =3D=3D GRUB_ERR_OUT_OF_RANGE)
> -    grub_error (GRUB_ERR_BAD_FS, "not a HFS+ filesystem");
> +    grub_error (GRUB_ERR_BAD_FS, N_("not a HFS+ filesystem"));
>
>    grub_free (data);
>    return 0;
> @@ -550,7 +550,7 @@ grub_hfsplus_btree_iterate_node (struct grub_hfsplus_=
btree *btree,
>
>        if (node_count && first_node->next =3D=3D saved_node)
>         {
> -         grub_error (GRUB_ERR_BAD_FS, "HFS+ btree loop");
> +         grub_error (GRUB_ERR_BAD_FS, N_("HFS+ btree loop"));
>           return 0;
>         }
>        if (!(node_count & (node_count - 1)))
> @@ -598,7 +598,7 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree =
*btree,
>
>    if (btree->nodesize < HFSPLUS_BTNODE_MINSZ ||
>        btree->nodesize > HFSPLUS_BTNODE_MAXSZ)
> -    return grub_error (GRUB_ERR_BAD_FS, "invalid HFS+ btree node size");
> +    return grub_error (GRUB_ERR_BAD_FS, N_("invalid HFS+ btree node size=
"));
>
>    node =3D grub_malloc (btree->nodesize);
>    if (! node)
> @@ -613,7 +613,7 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree =
*btree,
>        if (save_node =3D=3D currnode)
>         {
>           grub_free (node);
> -         return grub_error (GRUB_ERR_BAD_FS, "HFS+ btree loop");
> +         return grub_error (GRUB_ERR_BAD_FS, N_("HFS+ btree loop"));
>         }
>        if (!(node_count & (node_count - 1)))
>         save_node =3D currnode;
> @@ -626,7 +626,7 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree =
*btree,
>                                   btree->nodesize, (char *) node) <=3D 0)
>         {
>           grub_free (node);
> -         return grub_error (GRUB_ERR_BAD_FS, "couldn't read i-node");
> +         return grub_error (GRUB_ERR_BAD_FS, N_("couldn't read i-node"))=
;
>         }
>
>        nodedesc =3D (struct grub_hfsplus_btnode *) node;
> @@ -668,7 +668,7 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree =
*btree,
>                          + 2);
>
>               if ((char *) pointer > node + btree->nodesize - 2)
> -               return grub_error (GRUB_ERR_BAD_FS, "HFS+ key beyond end =
of node");
> +               return grub_error (GRUB_ERR_BAD_FS, N_("HFS+ key beyond e=
nd of node"));
>
>               currnode =3D grub_be_to_cpu32 (grub_get_unaligned32 (pointe=
r));
>               match =3D 1;
> @@ -711,7 +711,7 @@ list_nodes (void *record, void *hook_arg)
>    if (grub_be_to_cpu16 (catkey->keylen) < HFSPLUS_CATKEY_MIN_LEN ||
>        grub_be_to_cpu16 (catkey->keylen) > HFSPLUS_CATKEY_MAX_LEN)
>      {
> -      grub_error (GRUB_ERR_BAD_FS, "catalog key length is out of range")=
;
> +      grub_error (GRUB_ERR_BAD_FS, N_("catalog key length is out of rang=
e"));
>        return 1;
>      }
>
> --
> 2.39.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir 'phcoder' Serbinenko

