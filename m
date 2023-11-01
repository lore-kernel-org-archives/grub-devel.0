Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0A641C4332F
	for <grub-devel@archiver.kernel.org>; Wed,  1 Nov 2023 08:11:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qy6K7-0001mU-HD; Wed, 01 Nov 2023 04:11:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1qy6K5-0001mC-Bd
 for grub-devel@gnu.org; Wed, 01 Nov 2023 04:11:33 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1qy6K2-0007Cq-BW
 for grub-devel@gnu.org; Wed, 01 Nov 2023 04:11:32 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1698826289;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=1UqrjISBXoSGVW3UkLIxOPq5+YK0OXi6iS8PifYAtRA=;
 b=dHbzhZcHYfhTA3kuTRLHUzK0VPiDW0kAix/ckayUfskiJ7HgQhIBE6CpXpoexHymHINjQy
 jog+Y01IQH+nV8vMyykGGn+DQ5Ap5OwOq0DjvCf8MPnVhFDu+7hpmZx26O4QsHb6QhkJRw
 SVIJT8/QZHCBOIyn0tK+9Gk4KZgWouM=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-128-eU9bT4voMPCa4AP5Mq8a5Q-1; Wed, 01 Nov 2023 04:11:28 -0400
X-MC-Unique: eU9bT4voMPCa4AP5Mq8a5Q-1
Received: by mail-lf1-f70.google.com with SMTP id
 2adb3069b0e04-5079fd9754cso7139039e87.0
 for <grub-devel@gnu.org>; Wed, 01 Nov 2023 01:11:27 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1698826286; x=1699431086;
 h=in-reply-to:from:references:to:content-language:subject:user-agent
 :mime-version:date:message-id:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to;
 bh=1UqrjISBXoSGVW3UkLIxOPq5+YK0OXi6iS8PifYAtRA=;
 b=fHMfvzocyui3ySRboMepFqKHJ1HsMDndVHOlcaeWMCOdnUWowaJGWgLNb4mAL9dHgT
 WesxWfi3R/UTQhbsMvrkDpNpZJ8AVCfLaAwyQIedmw4o0NdzCs6sDpKY9dJNjYSMO+D3
 iFeTEX/UY7V0VfSZKQ/Np9HU3fnwVc4rUi4F46l5bhKj2dl9Jt7xAzbs/D4b5bxAlWuS
 0WsE64hGGk+GpEQrDDS2QEtS8gF8xiycQ4tF5jVxm9uH8C5q7POFMhoYM6rDjnaLJJeD
 76g7UUF0cuIUciMFi8Zdh6R67Z3hAehvsW+AoMpJQFaTVnDLszP4rlWZwYysCaCVjlgW
 POAQ==
X-Gm-Message-State: AOJu0YzThkmO2tadj/Tao+01FpqRYZMMQ/FPMkRcUXWef7y7oXkuly3k
 2VNBxyff24al9RU5Sr0OI/R09Tah+faTXYMbQ5n4WFAUAMDBCmj+SkjkD7SxvDxZl+43MJLU8oF
 Dye2ZF7zNFOZpQZ15XJj2HH09+g03dJkePJX+2xm07mWxru/MmYnxukdpP7/hV5WiD1xsQXVwMA
 ==
X-Received: by 2002:ac2:522c:0:b0:507:9dfd:f846 with SMTP id
 i12-20020ac2522c000000b005079dfdf846mr10544824lfl.69.1698826286249; 
 Wed, 01 Nov 2023 01:11:26 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFOIcz1N6z+o4NrGMEg4RIz9C4uUBwvYE2ZWaS/RQW6wEB1YjM0kijNPWr8zKqBQFga+VBn2w==
X-Received: by 2002:ac2:522c:0:b0:507:9dfd:f846 with SMTP id
 i12-20020ac2522c000000b005079dfdf846mr10544809lfl.69.1698826285714; 
 Wed, 01 Nov 2023 01:11:25 -0700 (PDT)
Received: from [10.202.144.205] (nat-pool-brq-u.redhat.com. [213.175.37.12])
 by smtp.gmail.com with ESMTPSA id
 m8-20020a056000174800b0032f7865a4c7sm3526321wrf.21.2023.11.01.01.11.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 01 Nov 2023 01:11:25 -0700 (PDT)
Message-ID: <3dcf135e-d407-cbdc-3538-879ee20cc884@redhat.com>
Date: Wed, 1 Nov 2023 09:11:24 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.8.0
Subject: Re: [PATCH v4] fs/xfs: Fix XFS directory extent parsing
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Jon DeVree <nuxi@vault24.org>
References: <20231018030347.36174-1-nuxi@vault24.org>
From: Marta Lewandowska <mlewando@redhat.com>
In-Reply-To: <20231018030347.36174-1-nuxi@vault24.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mlewando@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -55
X-Spam_score: -5.6
X-Spam_bar: -----
X-Spam_report: (-5.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.481,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, NICE_REPLY_A=-3.053, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============8942352789413155929=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is a multi-part message in MIME format.
--===============8942352789413155929==
Content-Type: multipart/alternative;
 boundary="------------Y7fpfNjN0TynPwINEsWohkUP"
Content-Language: en-US

This is a multi-part message in MIME format.
--------------Y7fpfNjN0TynPwINEsWohkUP
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/18/23 05:03, Jon DeVree wrote:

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
>     information. (The previous bounds checking set the end pointer to the
>     start of the trailer, so this is actually a small improvement.)
> 3. Set the entries variable to the expected number of directory entries.
>
> For the multiple extent case:
> 1. Set the end pointer to the end of the block.
> 2. Do not set up the entries variable. Figuring out how many entries are
>     in each individual block is complex and does not seem worth it when
>     it appears to be safe to just iterate over the entire block.
>
> The bounds check itself was also dependent upon the faulty XFS parser
> because it accidentally used "filename + length - 1". Presumably this
> was able to pass the fuzzer because in the old parser there was always 8
> bytes of slack space between the tail pointer and the actual end of the
> block. Since this is no longer the case the bounds check needs to be
> updated to "filename + length + 1" in order to prevent a regressionn in
> the handling of corrupt fliesystems.
>
> Notes:
> * When there is only one extent there will only ever be one block. If
>    more than one block is required then XFS will always switch to holding
>    leaf information in a separate extent.
> * B-tree based directories seems to be parsed properly by the same code
>    that handles multiple extents. This is unlikely to ever occur within
>    /boot though because its only used when there are an extremely large
>    number of directory entries.
>
> Fixes: ef7850c75 (fs/xfs: Fix issues found while fuzzing the XFS filesystem)
> Fixes: b2499b29c (Adds support for the XFS filesystem.)
> Fixes:https://savannah.gnu.org/bugs/?64376
>
> Signed-off-by: Jon DeVree<nuxi@vault24.org>
> ---
>   grub-core/fs/xfs.c | 51 +++++++++++++++++++++++++++++++++-------------
>   1 file changed, 37 insertions(+), 14 deletions(-)
>
> diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
> index b91cd32b4..acdfb1a7b 100644
> --- a/grub-core/fs/xfs.c
> +++ b/grub-core/fs/xfs.c
> @@ -223,6 +223,12 @@ struct grub_xfs_inode
>   /* Size of struct grub_xfs_inode v2, up to unused4 member included. */
>   #define XFS_V2_INODE_SIZE	(XFS_V3_INODE_SIZE - 76)
>   
> +struct grub_xfs_dir_leaf_entry
> +{
> +  grub_uint32_t hashval;
> +  grub_uint32_t address;
> +} GRUB_PACKED;
> +
>   struct grub_xfs_dirblock_tail
>   {
>     grub_uint32_t leaf_count;
> @@ -877,9 +883,8 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
>   	  {
>   	    struct grub_xfs_dir2_entry *direntry =
>   					grub_xfs_first_de(dir->data, dirblock);
> -	    int entries;
> -	    struct grub_xfs_dirblock_tail *tail =
> -					grub_xfs_dir_tail(dir->data, dirblock);
> +	    int entries = -1;
> +	    char *end = dirblock + dirblk_size;
>   
>   	    numread = grub_xfs_read_file (dir, 0, 0,
>   					  blk << dirblk_log2,
> @@ -890,14 +895,27 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
>   	        return 0;
>   	      }
>   
> -	    entries = (grub_be_to_cpu32 (tail->leaf_count)
> -		       - grub_be_to_cpu32 (tail->leaf_stale));
> +	    /* leaf and tail information are only in the data block if the number
> +	     * of extents is 1 */
> +	    if (dir->inode.nextents == grub_cpu_to_be32_compile_time (1))
> +	      {
> +		struct grub_xfs_dirblock_tail *tail =
> +		                               grub_xfs_dir_tail(dir->data, dirblock);
> +		end = (char *)tail;
>   
> -	    if (!entries)
> -	      continue;
> +		/* subtract the space used by leaf nodes */
> +		end -= grub_be_to_cpu32 (tail->leaf_count) *
> +		       sizeof (struct grub_xfs_dir_leaf_entry);
> +
> +		entries = (grub_be_to_cpu32 (tail->leaf_count)
> +		           - grub_be_to_cpu32 (tail->leaf_stale));
> +
> +		if (!entries)
> +		  continue;
> +	      }
>   
>   	    /* Iterate over all entries within this block.  */
> -	    while ((char *)direntry < (char *)tail)
> +	    while ((char *)direntry < (char *)end)
>   	      {
>   		grub_uint8_t *freetag;
>   		char *filename;
> @@ -917,7 +935,7 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
>   		  }
>   
>   		filename = (char *)(direntry + 1);
> -		if (filename + direntry->len - 1 > (char *) tail)
> +		if (filename + direntry->len + 1 > (char *) end)
>   		  return grub_error (GRUB_ERR_BAD_FS, "invalid XFS directory entry");
>   
>   		/* The byte after the filename is for the filetype, padding, or
> @@ -931,11 +949,16 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
>   		    return 1;
>   		  }
>   
> -		/* Check if last direntry in this block is
> -		   reached.  */
> -		entries--;
> -		if (!entries)
> -		  break;
> +		/* the expected number of directory entries is only tracked for the
> +		 * single extent case */
> +		if (dir->inode.nextents == grub_cpu_to_be32_compile_time (1))
> +		  {
> +		    /* Check if last direntry in this block is
> +		       reached.  */
> +		    entries--;
> +		    if (!entries)
> +		      break;
> +		  }
>   
>   		/* Select the next directory entry.  */
>   		direntry = grub_xfs_next_de(dir->data, direntry);
Tested-by: Marta Lewandowska <mlewando@redhat.com>
--------------Y7fpfNjN0TynPwINEsWohkUP
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><font size="2" face="Courier New, Courier, monospace">On 10/18/23
        05:03, Jon DeVree wrote:</font><br>
    </p>
    <blockquote type="cite"
      cite="mid:20231018030347.36174-1-nuxi@vault24.org">
      <pre class="moz-quote-pre" wrap="">The XFS directory entry parsing code has never been completely correct
for extent based directories. The parser correctly handles the case
where the directory is contained in a single extent, but then mistakenly
assumes the data blocks for the multiple extent case are each identical
to the single extent case. The difference in the format of the data
blocks between the two cases is tiny enough that its gone unnoticed for
a very long time.

A recent change introduced some additional bounds checking into the XFS
parser. Like GRUB's existing parser, it is correct for the single extent
case but incorrect for the multiple extent case. When parsing a
directory with multiple extents, this new bounds checking is sometimes
(but not always) tripped and triggers an "invalid XFS diretory entry"
error. This probably would have continued to go unnoticed but the
/boot/grub/&lt;arch&gt; directory is large enough that it often has multiple
extents.

The difference between the two cases is that when there are multiple
extents, the data blocks do not contain a trailer nor do they contain
any leaf information. That information is stored in a separate set of
extents dedicated to just the leaf information. These extents come after
the directory entry extents and are not included in the inode size. So
the existing parser already ignores the leaf extents.

The only reason to read the trailer/leaf information at all is so that
the parser can avoid misinterpreting that data as directory entries. So
this updates the parser as follows:

For the single extent case the parser doesn't change much:
1. Read the size of the leaf information from the trailer
2. Set the end pointer for the parser to the start of the leaf
   information. (The previous bounds checking set the end pointer to the
   start of the trailer, so this is actually a small improvement.)
3. Set the entries variable to the expected number of directory entries.

For the multiple extent case:
1. Set the end pointer to the end of the block.
2. Do not set up the entries variable. Figuring out how many entries are
   in each individual block is complex and does not seem worth it when
   it appears to be safe to just iterate over the entire block.

The bounds check itself was also dependent upon the faulty XFS parser
because it accidentally used "filename + length - 1". Presumably this
was able to pass the fuzzer because in the old parser there was always 8
bytes of slack space between the tail pointer and the actual end of the
block. Since this is no longer the case the bounds check needs to be
updated to "filename + length + 1" in order to prevent a regressionn in
the handling of corrupt fliesystems.

Notes:
* When there is only one extent there will only ever be one block. If
  more than one block is required then XFS will always switch to holding
  leaf information in a separate extent.
* B-tree based directories seems to be parsed properly by the same code
  that handles multiple extents. This is unlikely to ever occur within
  /boot though because its only used when there are an extremely large
  number of directory entries.

Fixes: ef7850c75 (fs/xfs: Fix issues found while fuzzing the XFS filesystem)
Fixes: b2499b29c (Adds support for the XFS filesystem.)
Fixes: <a class="moz-txt-link-freetext" href="https://savannah.gnu.org/bugs/?64376">https://savannah.gnu.org/bugs/?64376</a>

Signed-off-by: Jon DeVree <a class="moz-txt-link-rfc2396E" href="mailto:nuxi@vault24.org">&lt;nuxi@vault24.org&gt;</a>
---
 grub-core/fs/xfs.c | 51 +++++++++++++++++++++++++++++++++-------------
 1 file changed, 37 insertions(+), 14 deletions(-)

diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
index b91cd32b4..acdfb1a7b 100644
--- a/grub-core/fs/xfs.c
+++ b/grub-core/fs/xfs.c
@@ -223,6 +223,12 @@ struct grub_xfs_inode
 /* Size of struct grub_xfs_inode v2, up to unused4 member included. */
 #define XFS_V2_INODE_SIZE	(XFS_V3_INODE_SIZE - 76)
 
+struct grub_xfs_dir_leaf_entry
+{
+  grub_uint32_t hashval;
+  grub_uint32_t address;
+} GRUB_PACKED;
+
 struct grub_xfs_dirblock_tail
 {
   grub_uint32_t leaf_count;
@@ -877,9 +883,8 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
 	  {
 	    struct grub_xfs_dir2_entry *direntry =
 					grub_xfs_first_de(dir-&gt;data, dirblock);
-	    int entries;
-	    struct grub_xfs_dirblock_tail *tail =
-					grub_xfs_dir_tail(dir-&gt;data, dirblock);
+	    int entries = -1;
+	    char *end = dirblock + dirblk_size;
 
 	    numread = grub_xfs_read_file (dir, 0, 0,
 					  blk &lt;&lt; dirblk_log2,
@@ -890,14 +895,27 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
 	        return 0;
 	      }
 
-	    entries = (grub_be_to_cpu32 (tail-&gt;leaf_count)
-		       - grub_be_to_cpu32 (tail-&gt;leaf_stale));
+	    /* leaf and tail information are only in the data block if the number
+	     * of extents is 1 */
+	    if (dir-&gt;inode.nextents == grub_cpu_to_be32_compile_time (1))
+	      {
+		struct grub_xfs_dirblock_tail *tail =
+		                               grub_xfs_dir_tail(dir-&gt;data, dirblock);
+		end = (char *)tail;
 
-	    if (!entries)
-	      continue;
+		/* subtract the space used by leaf nodes */
+		end -= grub_be_to_cpu32 (tail-&gt;leaf_count) *
+		       sizeof (struct grub_xfs_dir_leaf_entry);
+
+		entries = (grub_be_to_cpu32 (tail-&gt;leaf_count)
+		           - grub_be_to_cpu32 (tail-&gt;leaf_stale));
+
+		if (!entries)
+		  continue;
+	      }
 
 	    /* Iterate over all entries within this block.  */
-	    while ((char *)direntry &lt; (char *)tail)
+	    while ((char *)direntry &lt; (char *)end)
 	      {
 		grub_uint8_t *freetag;
 		char *filename;
@@ -917,7 +935,7 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
 		  }
 
 		filename = (char *)(direntry + 1);
-		if (filename + direntry-&gt;len - 1 &gt; (char *) tail)
+		if (filename + direntry-&gt;len + 1 &gt; (char *) end)
 		  return grub_error (GRUB_ERR_BAD_FS, "invalid XFS directory entry");
 
 		/* The byte after the filename is for the filetype, padding, or
@@ -931,11 +949,16 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
 		    return 1;
 		  }
 
-		/* Check if last direntry in this block is
-		   reached.  */
-		entries--;
-		if (!entries)
-		  break;
+		/* the expected number of directory entries is only tracked for the
+		 * single extent case */
+		if (dir-&gt;inode.nextents == grub_cpu_to_be32_compile_time (1))
+		  {
+		    /* Check if last direntry in this block is
+		       reached.  */
+		    entries--;
+		    if (!entries)
+		      break;
+		  }
 
 		/* Select the next directory entry.  */
 		direntry = grub_xfs_next_de(dir-&gt;data, direntry);</pre>
    </blockquote>
    <font size="2" face="Courier New, Courier, monospace">Tested-by:
      Marta Lewandowska <a class="moz-txt-link-rfc2396E" href="mailto:mlewando@redhat.com">&lt;mlewando@redhat.com&gt;</a></font><br>
  </body>
</html>

--------------Y7fpfNjN0TynPwINEsWohkUP--



--===============8942352789413155929==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8942352789413155929==--


