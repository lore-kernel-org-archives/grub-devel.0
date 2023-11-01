Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 07073C4332F
	for <grub-devel@archiver.kernel.org>; Wed,  1 Nov 2023 08:13:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qy6Lq-0002BG-D9; Wed, 01 Nov 2023 04:13:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1qy6Ln-0002B6-Gs
 for grub-devel@gnu.org; Wed, 01 Nov 2023 04:13:19 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1qy6Ll-0007MB-4U
 for grub-devel@gnu.org; Wed, 01 Nov 2023 04:13:18 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1698826396;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=TTnmxiGO5yyQ8H6yZDDvfxA+qLcMF6NNU9cPAK1YZsU=;
 b=aUCqK5FyoSNepmYO1PVylKrtSO65lu66M4c9SjZS6syasnFqBtJZ0PhiD+bRwL52lX1PW3
 Uq+m3H0JNyigxotqX/q6uhoe5eVIWZI9BgroXreJFncrnxRKuQq1ZRPqNBgSSI+qERFiT6
 GaAOTn32CoRkhvjr4udgECcRTnzeaSQ=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-583-v-SRBb0ONAeU_NfdtbAHVw-1; Wed, 01 Nov 2023 04:13:15 -0400
X-MC-Unique: v-SRBb0ONAeU_NfdtbAHVw-1
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4091c9bdb8eso3791815e9.1
 for <grub-devel@gnu.org>; Wed, 01 Nov 2023 01:13:15 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1698826394; x=1699431194;
 h=in-reply-to:from:references:cc:to:content-language:subject
 :user-agent:mime-version:date:message-id:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to;
 bh=TTnmxiGO5yyQ8H6yZDDvfxA+qLcMF6NNU9cPAK1YZsU=;
 b=aTi2537uXCQYf2YqjRKnJ32sl7vUFlZQ1X60yI7P2Eyy/LsU1IvfbLnF0TPMM51O3d
 BJkRn28hR5km7LiS1KzyguXdWwiEN/dB3c32sM/SKHaGF86XNOwx3s3Ia/NmxsA880TI
 OUg99lqCjIywdS32yZOahUEfTsZj23cfu8yJ0QDEbRfcF6x/lGUc3WvnWu7+XSl90u9u
 4fMwv66Fislgbv/0d3mKtHKJxaoufpqWs3gdeTAeqe+CqetotMZkQzrpGefotInxys9o
 jpkDI1MR2/4WTA7S4K4Z/6Tv0iIVsKUOUHi4s69HP8OULskEL9dQwlpdJY6T61ROIh+q
 OEDg==
X-Gm-Message-State: AOJu0YxAK4tUw8cgns3vAriMbicvKMSpHLhKgtbHnrO8HhnvuwMVu63S
 eItG0ejAIVHmIvY5eppPwwalqU5kcpEVmyCHmK1dTkNflgvKWqzvSgK2nrQ2eBmdCu6EOIrmcGk
 Do3jriLXvsglQETEUzKGVPvRzfoe+yHDilBDawx5Uh7hkoBfXsH9mkluFo1OVwWa5vL7WxHOgKA
 ==
X-Received: by 2002:a05:6000:1845:b0:32d:a431:9045 with SMTP id
 c5-20020a056000184500b0032da4319045mr1869914wri.30.1698826393972; 
 Wed, 01 Nov 2023 01:13:13 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGh643IaPhVkSsin1JUgJZfaZP7vyd4BeQaBIbDaaYmVrIeRfzfqJJ5DAlmcgZ1JW4z8JtVVw==
X-Received: by 2002:a05:6000:1845:b0:32d:a431:9045 with SMTP id
 c5-20020a056000184500b0032da4319045mr1869895wri.30.1698826393559; 
 Wed, 01 Nov 2023 01:13:13 -0700 (PDT)
Received: from [10.202.144.205] (nat-pool-brq-u.redhat.com. [213.175.37.12])
 by smtp.gmail.com with ESMTPSA id
 q8-20020adfcd88000000b003197869bcd7sm3506586wrj.13.2023.11.01.01.13.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 01 Nov 2023 01:13:13 -0700 (PDT)
Message-ID: <f9ef6247-1073-e80c-f3e2-3630ea570421@redhat.com>
Date: Wed, 1 Nov 2023 09:13:12 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.8.0
Subject: Re: [PATCH] fs/xfs: add large extent counters incompat feature support
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Anthony Iliopoulos <ailiop@suse.com>
References: <20231026095339.31802-1-ailiop@suse.com>
From: Marta Lewandowska <mlewando@redhat.com>
In-Reply-To: <20231026095339.31802-1-ailiop@suse.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mlewando@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -55
X-Spam_score: -5.6
X-Spam_bar: -----
X-Spam_report: (-5.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.481,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, NICE_REPLY_A=-3.053, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============3438349325846711513=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is a multi-part message in MIME format.
--===============3438349325846711513==
Content-Type: multipart/alternative;
 boundary="------------jrhiz5K6sSZKlxuHUWYC3c2u"
Content-Language: en-US

This is a multi-part message in MIME format.
--------------jrhiz5K6sSZKlxuHUWYC3c2u
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/26/23 11:53, Anthony Iliopoulos via Grub-devel wrote:

> XFS introduced 64-bit extent counters for inodes via a series of
> upstream commits, and the feature was marked as stable in v6.5 via
> commit 61d7e8274cd8 ("xfs: drop EXPERIMENTAL tag for large extent
> counts").
>
> Further, xfsprogs release v6.5.0 switched this feature on by default in
> mkfs.xfs via commit e5b18d7d1d96 ("mkfs: enable large extent counts by
> default").
>
> Filesystems formatted with large extent count support (nrext64=1) are
> thus currently not recognizable by grub, since this is an incompat
> feature. Add the required support so that those filesystems and inodes
> with large extent counters can be read by grub.
>
> Signed-off-by: Anthony Iliopoulos<ailiop@suse.com>
> ---
>   grub-core/fs/xfs.c | 30 +++++++++++++++++++++++++-----
>   1 file changed, 25 insertions(+), 5 deletions(-)
>
> diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
> index b91cd32b49ab..ab0d2cdf55a2 100644
> --- a/grub-core/fs/xfs.c
> +++ b/grub-core/fs/xfs.c
> @@ -79,6 +79,8 @@ GRUB_MOD_LICENSE ("GPLv3+");
>   /* Inode flags2 flags */
>   #define XFS_DIFLAG2_BIGTIME_BIT	3
>   #define XFS_DIFLAG2_BIGTIME		(1 << XFS_DIFLAG2_BIGTIME_BIT)
> +#define XFS_DIFLAG2_NREXT64_BIT	4
> +#define XFS_DIFLAG2_NREXT64		(1 << XFS_DIFLAG2_NREXT64_BIT)
>   
>   /* incompat feature flags */
>   #define XFS_SB_FEAT_INCOMPAT_FTYPE      (1 << 0)        /* filetype in dirent */
> @@ -86,6 +88,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
>   #define XFS_SB_FEAT_INCOMPAT_META_UUID  (1 << 2)        /* metadata UUID */
>   #define XFS_SB_FEAT_INCOMPAT_BIGTIME    (1 << 3)        /* large timestamps */
>   #define XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR (1 << 4)       /* needs xfs_repair */
> +#define XFS_SB_FEAT_INCOMPAT_NREXT64 (1 << 5)           /* large extent counters */
>   
>   /*
>    * Directory entries with ftype are explicitly handled by GRUB code.
> @@ -101,7 +104,8 @@ GRUB_MOD_LICENSE ("GPLv3+");
>   	 XFS_SB_FEAT_INCOMPAT_SPINODES | \
>   	 XFS_SB_FEAT_INCOMPAT_META_UUID | \
>   	 XFS_SB_FEAT_INCOMPAT_BIGTIME | \
> -	 XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR)
> +	 XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR | \
> +	 XFS_SB_FEAT_INCOMPAT_NREXT64)
>   
>   struct grub_xfs_sblock
>   {
> @@ -203,7 +207,8 @@ struct grub_xfs_inode
>     grub_uint16_t mode;
>     grub_uint8_t version;
>     grub_uint8_t format;
> -  grub_uint8_t unused2[26];
> +  grub_uint8_t unused2[18];
> +  grub_uint64_t nextents_big;
>     grub_uint64_t atime;
>     grub_uint64_t mtime;
>     grub_uint64_t ctime;
> @@ -539,11 +544,26 @@ get_fsb (const void *keys, int idx)
>     return grub_be_to_cpu64 (grub_get_unaligned64 (p));
>   }
>   
> +static int
> +grub_xfs_inode_has_large_extent_counts (const struct grub_xfs_inode *inode)
> +{
> +  return inode->version >= 3 &&
> +	 (inode->flags2 & grub_cpu_to_be64_compile_time (XFS_DIFLAG2_NREXT64));
> +}
> +
> +static grub_uint64_t
> +grub_xfs_get_inode_nextents (struct grub_xfs_inode *inode)
> +{
> +  return (grub_xfs_inode_has_large_extent_counts (inode)) ?
> +	  grub_be_to_cpu64 (inode->nextents_big) :
> +	  grub_be_to_cpu32 (inode->nextents);
> +}
> +
>   static grub_disk_addr_t
>   grub_xfs_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
>   {
>     struct grub_xfs_btree_node *leaf = 0;
> -  int ex, nrec;
> +  grub_uint64_t ex, nrec;
>     struct grub_xfs_extent *exts;
>     grub_uint64_t ret = 0;
>   
> @@ -568,7 +588,7 @@ grub_xfs_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
>   				/ (2 * sizeof (grub_uint64_t));
>         do
>           {
> -          int i;
> +          grub_uint64_t i;
>   
>             for (i = 0; i < nrec; i++)
>               {
> @@ -615,7 +635,7 @@ grub_xfs_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
>         grub_addr_t exts_end = 0;
>         grub_addr_t data_end = 0;
>   
> -      nrec = grub_be_to_cpu32 (node->inode.nextents);
> +      nrec = grub_xfs_get_inode_nextents (&node->inode);
>         exts = (struct grub_xfs_extent *) grub_xfs_inode_data(&node->inode);
>   
>         if (grub_mul (sizeof (struct grub_xfs_extent), nrec, &exts_end) ||
Tested-by: Marta Lewandowska <mlewando@redhat.com>
--------------jrhiz5K6sSZKlxuHUWYC3c2u
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><font size="2" face="Courier New, Courier, monospace">On 10/26/23
        11:53, Anthony Iliopoulos via Grub-devel wrote:</font><br>
    </p>
    <blockquote type="cite"
      cite="mid:20231026095339.31802-1-ailiop@suse.com">
      <pre class="moz-quote-pre" wrap="">XFS introduced 64-bit extent counters for inodes via a series of
upstream commits, and the feature was marked as stable in v6.5 via
commit 61d7e8274cd8 ("xfs: drop EXPERIMENTAL tag for large extent
counts").

Further, xfsprogs release v6.5.0 switched this feature on by default in
mkfs.xfs via commit e5b18d7d1d96 ("mkfs: enable large extent counts by
default").

Filesystems formatted with large extent count support (nrext64=1) are
thus currently not recognizable by grub, since this is an incompat
feature. Add the required support so that those filesystems and inodes
with large extent counters can be read by grub.

Signed-off-by: Anthony Iliopoulos <a class="moz-txt-link-rfc2396E" href="mailto:ailiop@suse.com">&lt;ailiop@suse.com&gt;</a>
---
 grub-core/fs/xfs.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
index b91cd32b49ab..ab0d2cdf55a2 100644
--- a/grub-core/fs/xfs.c
+++ b/grub-core/fs/xfs.c
@@ -79,6 +79,8 @@ GRUB_MOD_LICENSE ("GPLv3+");
 /* Inode flags2 flags */
 #define XFS_DIFLAG2_BIGTIME_BIT	3
 #define XFS_DIFLAG2_BIGTIME		(1 &lt;&lt; XFS_DIFLAG2_BIGTIME_BIT)
+#define XFS_DIFLAG2_NREXT64_BIT	4
+#define XFS_DIFLAG2_NREXT64		(1 &lt;&lt; XFS_DIFLAG2_NREXT64_BIT)
 
 /* incompat feature flags */
 #define XFS_SB_FEAT_INCOMPAT_FTYPE      (1 &lt;&lt; 0)        /* filetype in dirent */
@@ -86,6 +88,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
 #define XFS_SB_FEAT_INCOMPAT_META_UUID  (1 &lt;&lt; 2)        /* metadata UUID */
 #define XFS_SB_FEAT_INCOMPAT_BIGTIME    (1 &lt;&lt; 3)        /* large timestamps */
 #define XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR (1 &lt;&lt; 4)       /* needs xfs_repair */
+#define XFS_SB_FEAT_INCOMPAT_NREXT64 (1 &lt;&lt; 5)           /* large extent counters */
 
 /*
  * Directory entries with ftype are explicitly handled by GRUB code.
@@ -101,7 +104,8 @@ GRUB_MOD_LICENSE ("GPLv3+");
 	 XFS_SB_FEAT_INCOMPAT_SPINODES | \
 	 XFS_SB_FEAT_INCOMPAT_META_UUID | \
 	 XFS_SB_FEAT_INCOMPAT_BIGTIME | \
-	 XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR)
+	 XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR | \
+	 XFS_SB_FEAT_INCOMPAT_NREXT64)
 
 struct grub_xfs_sblock
 {
@@ -203,7 +207,8 @@ struct grub_xfs_inode
   grub_uint16_t mode;
   grub_uint8_t version;
   grub_uint8_t format;
-  grub_uint8_t unused2[26];
+  grub_uint8_t unused2[18];
+  grub_uint64_t nextents_big;
   grub_uint64_t atime;
   grub_uint64_t mtime;
   grub_uint64_t ctime;
@@ -539,11 +544,26 @@ get_fsb (const void *keys, int idx)
   return grub_be_to_cpu64 (grub_get_unaligned64 (p));
 }
 
+static int
+grub_xfs_inode_has_large_extent_counts (const struct grub_xfs_inode *inode)
+{
+  return inode-&gt;version &gt;= 3 &amp;&amp;
+	 (inode-&gt;flags2 &amp; grub_cpu_to_be64_compile_time (XFS_DIFLAG2_NREXT64));
+}
+
+static grub_uint64_t
+grub_xfs_get_inode_nextents (struct grub_xfs_inode *inode)
+{
+  return (grub_xfs_inode_has_large_extent_counts (inode)) ?
+	  grub_be_to_cpu64 (inode-&gt;nextents_big) :
+	  grub_be_to_cpu32 (inode-&gt;nextents);
+}
+
 static grub_disk_addr_t
 grub_xfs_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
 {
   struct grub_xfs_btree_node *leaf = 0;
-  int ex, nrec;
+  grub_uint64_t ex, nrec;
   struct grub_xfs_extent *exts;
   grub_uint64_t ret = 0;
 
@@ -568,7 +588,7 @@ grub_xfs_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
 				/ (2 * sizeof (grub_uint64_t));
       do
         {
-          int i;
+          grub_uint64_t i;
 
           for (i = 0; i &lt; nrec; i++)
             {
@@ -615,7 +635,7 @@ grub_xfs_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
       grub_addr_t exts_end = 0;
       grub_addr_t data_end = 0;
 
-      nrec = grub_be_to_cpu32 (node-&gt;inode.nextents);
+      nrec = grub_xfs_get_inode_nextents (&amp;node-&gt;inode);
       exts = (struct grub_xfs_extent *) grub_xfs_inode_data(&amp;node-&gt;inode);
 
       if (grub_mul (sizeof (struct grub_xfs_extent), nrec, &amp;exts_end) ||
</pre>
    </blockquote>
    <font size="2" face="Courier New, Courier, monospace">Tested-by:
      Marta Lewandowska <a class="moz-txt-link-rfc2396E"
        href="mailto:mlewando@redhat.com">&lt;mlewando@redhat.com&gt;</a></font>
  </body>
</html>

--------------jrhiz5K6sSZKlxuHUWYC3c2u--



--===============3438349325846711513==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3438349325846711513==--


