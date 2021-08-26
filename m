Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJAEG-0002vv-0d
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2021 03:55:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35622)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mJAEE-0002v1-8W
 for grub-devel@gnu.org; Thu, 26 Aug 2021 03:55:14 -0400
Received: from mail-ua1-x933.google.com ([2607:f8b0:4864:20::933]:37822)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mJAEC-0000h2-6I
 for grub-devel@gnu.org; Thu, 26 Aug 2021 03:55:14 -0400
Received: by mail-ua1-x933.google.com with SMTP id g2so1168150uad.4
 for <grub-devel@gnu.org>; Thu, 26 Aug 2021 00:55:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=ylBJSsWeK6oMlkkVpWVBrxJK9KYEhLf5ufHRPMe4yKU=;
 b=lM+bWf0/PENpp3nchItOYa1wFdkDPF9wIl4KlfecbmueBEbarPrMapyiCyPzOYTS+9
 lIc6ag1eD71Vg6S97u1phN+jPPJUWNY3xOVxs5b30svSMEd1234zm5eFenL7bM54Tgug
 S4s/hU1UT6JY6VUaRI9NYpFQIhknMjsAOnrq0HPatM7E1TLxwd4iWv7LfonlSh2aXrZE
 H+iMZBK7TYkjLKt8N9Uc36PTRDd2Tgqr3Jf3pJDefBsKsFbZXQSmCWvS3pgJXW/XNHc2
 jSwzW/1NyRAIOYwX1qflhT7du8AGEGR0l9y1kBxpxMTLXI7y38h12iwIKz9EcWnJpX4Q
 barg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=ylBJSsWeK6oMlkkVpWVBrxJK9KYEhLf5ufHRPMe4yKU=;
 b=UncspPImb7NuVHuoWEN8pu2Eq56mPTfqqySSd930f/Q13t7QCl/KcKZV9DP0Ugf718
 iJRGlJEQ4167hFPHXX39PS1rkhmxwwQ4L2IrnQj5MeuAM5dn/mvf9fz4YQoMa4SLqPB9
 9s8bIFy2IrrhF75o8191GCW8Il0EyRZhkfehBTOd5+pyjr4ssc+FTo5aleYsi3B8MU1G
 DWH+vC8iFkYfW5Ge5hrdvaReuCnEzDDHHAIIMWM5Qap+ezA9aYlqgHHm6RuHOjRNh1e2
 8LtTEqbnPx7JIPMfPhbtRgt5lzN5xUPZCy4swT3KUgA80a14674ui6STIe8XkSWG/V9G
 8cAg==
X-Gm-Message-State: AOAM532s9EEND1VohaR5PnumPKwaDSj7WajJwLR5rvcXVNEU6ETNy/6i
 YFTQap+3uF4g+T/F1oxv674BdWfHSdRI/3VStHKenxck
X-Google-Smtp-Source: ABdhPJwnQmOrfQEn9WR/xJv5s30j/eb6PCS5qCJBqyEXf5W/rnpwTDhIFADfVJZzSnQMuBNa19Z2XgPuEwy76wGx9DI=
X-Received: by 2002:a9f:3e4c:: with SMTP id c12mr1189104uaj.75.1629964511124; 
 Thu, 26 Aug 2021 00:55:11 -0700 (PDT)
MIME-Version: 1.0
References: <20210825133152.1165682-1-e.velu@criteo.com>
In-Reply-To: <20210825133152.1165682-1-e.velu@criteo.com>
From: Erwan Velu <erwanaliasr1@gmail.com>
Date: Thu, 26 Aug 2021 09:54:59 +0200
Message-ID: <CAL2JzuxvRL+P3V9XyPk8zgetF9Soy0E7XeMM2x8RPiLpihLtVQ@mail.gmail.com>
Subject: Re: [PATCH] fs/xfs: Avoid unreadble filesystem if V4 superblock
To: grub-devel@gnu.org
Cc: a.rougemont@criteo.com, Erwan Velu <e.velu@criteo.com>,
 cmaiolino@redhat.com
Content-Type: multipart/alternative; boundary="000000000000aea1e305ca71af71"
Received-SPF: pass client-ip=2607:f8b0:4864:20::933;
 envelope-from=erwanaliasr1@gmail.com; helo=mail-ua1-x933.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 26 Aug 2021 07:55:14 -0000

--000000000000aea1e305ca71af71
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I should have cc Carlos Maiolino who authored this patch.
This is now done.


Le mer. 25 ao=C3=BBt 2021 =C3=A0 15:32, Erwan Velu <erwanaliasr1@gmail.com>=
 a =C3=A9crit :

> Commit 8b1e5d1936fffc490510e85c95f93248453586c1 introduced the support
> of bigtime by adding the some features in inodes V3.
>
> This change extended grub_xfs_inode struct by 76 bytes but also changed t=
he
> computation of XFS_V3_INODE_SIZE & XFS_V2_INODE_SIZE.
>
> Prior this commit, XFS_V2_INODE_SIZE was 100 bytes, after the commit it's
> 84 bytes.
> XFS_V2_INODE_SIZE becomes 16 bytes too small.
>
> As a result, the data structure aren't properly aligned and generates
> "attempt to read or write outside of partition" errors when trying to
> read the filesystem.
>
>                              GNU GRUB  version 2.11
>         ....
>         grub> set debug=3Defi,gpt,xfs
>         grub> insmod part_gpt
>         grub> ls (hd0,gpt1)/
>         partmap/gpt.c:93: Read a valid GPT header
>         partmap/gpt.c:115: GPT entry 0: start=3D4096, length=3D1953125
>         fs/xfs.c:931: Reading sb
>         fs/xfs.c:270: Validating superblock
>         fs/xfs.c:295: XFS v4 superblock detected
>         fs/xfs.c:962: Reading root ino 128
>         fs/xfs.c:515: Reading inode (128) - 64, 0
>         fs/xfs.c:515: Reading inode (739521961424144223) -
> 344365866970255880, 3840
>         error: attempt to read or write outside of partition.
>
> This commit change the XFS_V2_INODE_SIZE computation by substracting 76
> instead of 92 from the actual size of grub_xfs_inode.
> This 76 value is coming from the added :
>         20 uint8   unused5
>          1 uint64  flags2
>         48 uint8   unused6
>
> This patch explicit the split between the v2 and v3 parts of structure.
> The unused4 is still ending to the v2 structures and the v3 starts at
> unused5.
> This will avoid future corruption of v2 or v3.
>
> The XFS_V2_INODE_SIZE is returning to its expected size and the
> filesystem is back to a readable state.
>
>                       GNU GRUB  version 2.11
>         ....
>         grub> set debug=3Defi,gpt,xfs
>         grub> insmod part_gpt
>         grub> ls (hd0,gpt1)/
>         partmap/gpt.c:93: Read a valid GPT header
>         partmap/gpt.c:115: GPT entry 0: start=3D4096, length=3D1953125
>         fs/xfs.c:931: Reading sb
>         fs/xfs.c:270: Validating superblock
>         fs/xfs.c:295: XFS v4 superblock detected
>         fs/xfs.c:962: Reading root ino 128
>         fs/xfs.c:515: Reading inode (128) - 64, 0
>         fs/xfs.c:515: Reading inode (128) - 64, 0
>         fs/xfs.c:931: Reading sb
>         fs/xfs.c:270: Validating superblock
>         fs/xfs.c:295: XFS v4 superblock detected
>         fs/xfs.c:962: Reading root ino 128
>         fs/xfs.c:515: Reading inode (128) - 64, 0
>         fs/xfs.c:515: Reading inode (128) - 64, 0
>         fs/xfs.c:515: Reading inode (128) - 64, 0
>         fs/xfs.c:515: Reading inode (131) - 64, 768
>         efi/ fs/xfs.c:515: Reading inode (3145856) - 1464904, 0
>         grub2/ fs/xfs.c:515: Reading inode (132) - 64, 1024
>         grub/ fs/xfs.c:515: Reading inode (139) - 64, 2816
>         grub>
>
> Signed-off-by: Erwan Velu <e.velu@criteo.com>
> ---
>  grub-core/fs/xfs.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
> index 0f524c3a8a61..becea5bcdf61 100644
> --- a/grub-core/fs/xfs.c
> +++ b/grub-core/fs/xfs.c
> @@ -192,6 +192,7 @@ struct grub_xfs_time_legacy
>    grub_uint32_t nanosec;
>  } GRUB_PACKED;
>
> +// From
> https://mirrors.edge.kernel.org/pub/linux/utils/fs/xfs/docs/xfs_filesyste=
m_structure.pdf
> about 'struct xfs_dinode_core'
>  struct grub_xfs_inode
>  {
>    grub_uint8_t magic[2];
> @@ -208,14 +209,15 @@ struct grub_xfs_inode
>    grub_uint32_t nextents;
>    grub_uint16_t unused3;
>    grub_uint8_t fork_offset;
> -  grub_uint8_t unused4[37];
> +  grub_uint8_t unused4[17]; // Last member of inode v2
> +  grub_uint8_t unused5[20]; // First member of inode v3
>    grub_uint64_t flags2;
> -  grub_uint8_t unused5[48];
> +  grub_uint8_t unused6[48]; // Last member of inode v3
>  } GRUB_PACKED;
>
>  #define XFS_V3_INODE_SIZE      sizeof(struct grub_xfs_inode)
> -/* Size of struct grub_xfs_inode until fork_offset (included). */
> -#define XFS_V2_INODE_SIZE      (XFS_V3_INODE_SIZE - 92)
> +/* Size of struct grub_xfs_inode v2, up to unused4 included */
> +#define XFS_V2_INODE_SIZE      (XFS_V3_INODE_SIZE - 76)
>
>  struct grub_xfs_dirblock_tail
>  {
> --
> 2.25.1
>
>

--000000000000aea1e305ca71af71
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>I should have cc Carlos Maiolino who authored this pa=
tch.</div><div>This is now done.<br></div><br></div><br><div class=3D"gmail=
_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le=C2=A0mer. 25 ao=C3=BBt 202=
1 =C3=A0=C2=A015:32, Erwan Velu &lt;<a href=3D"mailto:erwanaliasr1@gmail.co=
m">erwanaliasr1@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote =
class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px sol=
id rgb(204,204,204);padding-left:1ex">Commit 8b1e5d1936fffc490510e85c95f932=
48453586c1 introduced the support<br>
of bigtime by adding the some features in inodes V3.<br>
<br>
This change extended grub_xfs_inode struct by 76 bytes but also changed the=
<br>
computation of XFS_V3_INODE_SIZE &amp; XFS_V2_INODE_SIZE.<br>
<br>
Prior this commit, XFS_V2_INODE_SIZE was 100 bytes, after the commit it&#39=
;s 84 bytes.<br>
XFS_V2_INODE_SIZE becomes 16 bytes too small.<br>
<br>
As a result, the data structure aren&#39;t properly aligned and generates<b=
r>
&quot;attempt to read or write outside of partition&quot; errors when tryin=
g to<br>
read the filesystem.<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GNU GRUB=C2=A0 version 2.11<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ....<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub&gt; set debug=3Defi,gpt,xfs<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub&gt; insmod part_gpt<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub&gt; ls (hd0,gpt1)/<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 partmap/gpt.c:93: Read a valid GPT header<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 partmap/gpt.c:115: GPT entry 0: start=3D4096, l=
ength=3D1953125<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:931: Reading sb<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:270: Validating superblock<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:295: XFS v4 superblock detected<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:962: Reading root ino 128<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:515: Reading inode (128) - 64, 0<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:515: Reading inode (739521961424144223=
) - 344365866970255880, 3840<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 error: attempt to read or write outside of part=
ition.<br>
<br>
This commit change the XFS_V2_INODE_SIZE computation by substracting 76<br>
instead of 92 from the actual size of grub_xfs_inode.<br>
This 76 value is coming from the added :<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 20 uint8=C2=A0 =C2=A0unused5<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A01 uint64=C2=A0 flags2<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 48 uint8=C2=A0 =C2=A0unused6<br>
<br>
This patch explicit the split between the v2 and v3 parts of structure.<br>
The unused4 is still ending to the v2 structures and the v3 starts at unuse=
d5.<br>
This will avoid future corruption of v2 or v3.<br>
<br>
The XFS_V2_INODE_SIZE is returning to its expected size and the<br>
filesystem is back to a readable state.<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 GNU GRUB=C2=A0 version 2.11<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ....<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub&gt; set debug=3Defi,gpt,xfs<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub&gt; insmod part_gpt<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub&gt; ls (hd0,gpt1)/<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 partmap/gpt.c:93: Read a valid GPT header<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 partmap/gpt.c:115: GPT entry 0: start=3D4096, l=
ength=3D1953125<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:931: Reading sb<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:270: Validating superblock<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:295: XFS v4 superblock detected<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:962: Reading root ino 128<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:515: Reading inode (128) - 64, 0<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:515: Reading inode (128) - 64, 0<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:931: Reading sb<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:270: Validating superblock<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:295: XFS v4 superblock detected<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:962: Reading root ino 128<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:515: Reading inode (128) - 64, 0<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:515: Reading inode (128) - 64, 0<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:515: Reading inode (128) - 64, 0<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fs/xfs.c:515: Reading inode (131) - 64, 768<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 efi/ fs/xfs.c:515: Reading inode (3145856) - 14=
64904, 0<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub2/ fs/xfs.c:515: Reading inode (132) - 64, =
1024<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub/ fs/xfs.c:515: Reading inode (139) - 64, 2=
816<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub&gt;<br>
<br>
Signed-off-by: Erwan Velu &lt;<a href=3D"mailto:e.velu@criteo.com" target=
=3D"_blank">e.velu@criteo.com</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/xfs.c | 10 ++++++----<br>
=C2=A01 file changed, 6 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c<br>
index 0f524c3a8a61..becea5bcdf61 100644<br>
--- a/grub-core/fs/xfs.c<br>
+++ b/grub-core/fs/xfs.c<br>
@@ -192,6 +192,7 @@ struct grub_xfs_time_legacy<br>
=C2=A0 =C2=A0grub_uint32_t nanosec;<br>
=C2=A0} GRUB_PACKED;<br>
<br>
+// From <a href=3D"https://mirrors.edge.kernel.org/pub/linux/utils/fs/xfs/=
docs/xfs_filesystem_structure.pdf" rel=3D"noreferrer" target=3D"_blank">htt=
ps://mirrors.edge.kernel.org/pub/linux/utils/fs/xfs/docs/xfs_filesystem_str=
ucture.pdf</a> about &#39;struct xfs_dinode_core&#39;<br>
=C2=A0struct grub_xfs_inode<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_uint8_t magic[2];<br>
@@ -208,14 +209,15 @@ struct grub_xfs_inode<br>
=C2=A0 =C2=A0grub_uint32_t nextents;<br>
=C2=A0 =C2=A0grub_uint16_t unused3;<br>
=C2=A0 =C2=A0grub_uint8_t fork_offset;<br>
-=C2=A0 grub_uint8_t unused4[37];<br>
+=C2=A0 grub_uint8_t unused4[17]; // Last member of inode v2<br>
+=C2=A0 grub_uint8_t unused5[20]; // First member of inode v3<br>
=C2=A0 =C2=A0grub_uint64_t flags2;<br>
-=C2=A0 grub_uint8_t unused5[48];<br>
+=C2=A0 grub_uint8_t unused6[48]; // Last member of inode v3<br>
=C2=A0} GRUB_PACKED;<br>
<br>
=C2=A0#define XFS_V3_INODE_SIZE=C2=A0 =C2=A0 =C2=A0 sizeof(struct grub_xfs_=
inode)<br>
-/* Size of struct grub_xfs_inode until fork_offset (included). */<br>
-#define XFS_V2_INODE_SIZE=C2=A0 =C2=A0 =C2=A0 (XFS_V3_INODE_SIZE - 92)<br>
+/* Size of struct grub_xfs_inode v2, up to unused4 included */<br>
+#define XFS_V2_INODE_SIZE=C2=A0 =C2=A0 =C2=A0 (XFS_V3_INODE_SIZE - 76)<br>
<br>
=C2=A0struct grub_xfs_dirblock_tail<br>
=C2=A0{<br>
-- <br>
2.25.1<br>
<br>
</blockquote></div>

--000000000000aea1e305ca71af71--

