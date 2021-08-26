Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJGbr-0004Fw-OJ
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2021 10:44:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52842)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cmaiolino@redhat.com>)
 id 1mJFOp-0007kk-Fk
 for grub-devel@gnu.org; Thu, 26 Aug 2021 09:26:31 -0400
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:57558)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cmaiolino@redhat.com>)
 id 1mJFOk-0002Ye-LN
 for grub-devel@gnu.org; Thu, 26 Aug 2021 09:26:29 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1629984383;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=vB851Eif9WEpPLPqjRDCGFQxpwpl8DZb4qzYnF71tq8=;
 b=PMxSq4AdX1omnTBxLm0R+EHVqP7WZjuU+OTM6ZSa3WAwjNpUqLLRjGVYl0vDj0azXMZ/YI
 mF626VHDOovFb1J6d64iZa27cCFtt9WT1/dUM/3Z6i0xko8uPCmu26q4aUxn2W/DEreouf
 mLUquQ1+JjE4qiww1KCZfMy1XgWMqSU=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-535-bL9MLK2XMbazC4V_uOpqxw-1; Thu, 26 Aug 2021 09:26:19 -0400
X-MC-Unique: bL9MLK2XMbazC4V_uOpqxw-1
Received: by mail-wr1-f72.google.com with SMTP id
 v6-20020adfe4c6000000b001574f9d8336so830480wrm.15
 for <grub-devel@gnu.org>; Thu, 26 Aug 2021 06:26:19 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:content-transfer-encoding
 :in-reply-to;
 bh=vB851Eif9WEpPLPqjRDCGFQxpwpl8DZb4qzYnF71tq8=;
 b=Ee9dOm8qJkFaZUl3b3QL4GRJywk7msX+RrydoAcuoY9XJXZfGT1kM0rDMGjv3QbJHz
 l9glIekqHtkWg9NzwCRPUnkw64tOD9UkF6p/uBMCdYtdBcDL+wBIcnk70p6XfAORv72q
 EAGTC7I5vL7Z+pcPRInS/982cbgXuBE+3IRzQEESwHx/o1mpYmTCrYmpb8RL8YAh5Pv0
 zn1vVmdh2pSpLCOgwp3WB9Ln06/WUrTTCgbkHc2ydAAlkBZpdUhRs5tgyMUGQWwKNe+Z
 pRPOG+/Z6cuanToe+Ree9GRfflU64HvtAqgSCvIhNIBiYl75eE4+EsfQKN6pPv1NTLqA
 Sxag==
X-Gm-Message-State: AOAM533WsaQsQuvi9IlmidKk2zDIMcqW/mjo++39opB9ykQEDRJpohVA
 vW2h1IhsfJwwNGchEwLFsemvg0CA2/xuE0wVD7nGeqORM4LzRWk99NxoikLTTlvF8EWOHxy32tf
 BaS2uDDEEEeo=
X-Received: by 2002:adf:dc0b:: with SMTP id t11mr3863688wri.259.1629984378701; 
 Thu, 26 Aug 2021 06:26:18 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJz52hkwdvZAlk1vfnxbBYmXFN1MGFUYkC6TV9REI0s9FfwpFycbbM0sZ+6/RZTYlLLhgzZUow==
X-Received: by 2002:adf:dc0b:: with SMTP id t11mr3863661wri.259.1629984378433; 
 Thu, 26 Aug 2021 06:26:18 -0700 (PDT)
Received: from omega.lan (ip4-46-39-172-19.cust.nbox.cz. [46.39.172.19])
 by smtp.gmail.com with ESMTPSA id a5sm2697153wmj.30.2021.08.26.06.26.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 26 Aug 2021 06:26:17 -0700 (PDT)
Date: Thu, 26 Aug 2021 15:26:16 +0200
From: Carlos Maiolino <cmaiolino@redhat.com>
To: Erwan Velu <erwanaliasr1@gmail.com>
Cc: grub-devel@gnu.org, a.rougemont@criteo.com, Erwan Velu <e.velu@criteo.com>
Subject: Re: [PATCH] fs/xfs: Avoid unreadble filesystem if V4 superblock
Message-ID: <20210826132616.dhhiwdowapcolrdr@omega.lan>
References: <20210825133152.1165682-1-e.velu@criteo.com>
 <CAL2JzuxvRL+P3V9XyPk8zgetF9Soy0E7XeMM2x8RPiLpihLtVQ@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAL2JzuxvRL+P3V9XyPk8zgetF9Soy0E7XeMM2x8RPiLpihLtVQ@mail.gmail.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=cmaiolino@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=216.205.24.124; envelope-from=cmaiolino@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.742,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 26 Aug 2021 10:44:02 -0400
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
X-List-Received-Date: Thu, 26 Aug 2021 13:26:32 -0000

On Thu, Aug 26, 2021 at 09:54:59AM +0200, Erwan Velu wrote:
>    I should have cc Carlos Maiolino who authored this patch.
>    This is now done.
> 
>    Le mer. 25 août 2021 à 15:32, Erwan Velu <[1]erwanaliasr1@gmail.com> a
>    écrit :
> 
>      Commit 8b1e5d1936fffc490510e85c95f93248453586c1 introduced the
>      support
>      of bigtime by adding the some features in inodes V3.
>      This change extended grub_xfs_inode struct by 76 bytes but also
>      changed the
>      computation of XFS_V3_INODE_SIZE & XFS_V2_INODE_SIZE.
>      Prior this commit, XFS_V2_INODE_SIZE was 100 bytes, after the commit
>      it's 84 bytes.
>      XFS_V2_INODE_SIZE becomes 16 bytes too small.
>      As a result, the data structure aren't properly aligned and
>      generates
>      "attempt to read or write outside of partition" errors when trying
>      to
>      read the filesystem.

Thanks for spotting this!

>                                   GNU GRUB  version 2.11
>              ....
>              grub> set debug=efi,gpt,xfs
>              grub> insmod part_gpt
>              grub> ls (hd0,gpt1)/
>              partmap/gpt.c:93: Read a valid GPT header
>              partmap/gpt.c:115: GPT entry 0: start=4096, length=1953125
>              fs/xfs.c:931: Reading sb
>              fs/xfs.c:270: Validating superblock
>              fs/xfs.c:295: XFS v4 superblock detected
>              fs/xfs.c:962: Reading root ino 128
>              fs/xfs.c:515: Reading inode (128) - 64, 0
>              fs/xfs.c:515: Reading inode (739521961424144223) -
>      344365866970255880, 3840
>              error: attempt to read or write outside of partition.
>      This commit change the XFS_V2_INODE_SIZE computation by substracting
>      76
>      instead of 92 from the actual size of grub_xfs_inode.
>      This 76 value is coming from the added :
>              20 uint8   unused5
>               1 uint64  flags2
>              48 uint8   unused6
>      This patch explicit the split between the v2 and v3 parts of
>      structure.
>      The unused4 is still ending to the v2 structures and the v3 starts
>      at unused5.
>      This will avoid future corruption of v2 or v3.
>      The XFS_V2_INODE_SIZE is returning to its expected size and the
>      filesystem is back to a readable state.
>                            GNU GRUB  version 2.11
>              ....
>              grub> set debug=efi,gpt,xfs
>              grub> insmod part_gpt
>              grub> ls (hd0,gpt1)/
>              partmap/gpt.c:93: Read a valid GPT header
>              partmap/gpt.c:115: GPT entry 0: start=4096, length=1953125
>              fs/xfs.c:931: Reading sb
>              fs/xfs.c:270: Validating superblock
>              fs/xfs.c:295: XFS v4 superblock detected
>              fs/xfs.c:962: Reading root ino 128
>              fs/xfs.c:515: Reading inode (128) - 64, 0
>              fs/xfs.c:515: Reading inode (128) - 64, 0
>              fs/xfs.c:931: Reading sb
>              fs/xfs.c:270: Validating superblock
>              fs/xfs.c:295: XFS v4 superblock detected
>              fs/xfs.c:962: Reading root ino 128
>              fs/xfs.c:515: Reading inode (128) - 64, 0
>              fs/xfs.c:515: Reading inode (128) - 64, 0
>              fs/xfs.c:515: Reading inode (128) - 64, 0
>              fs/xfs.c:515: Reading inode (131) - 64, 768
>              efi/ fs/xfs.c:515: Reading inode (3145856) - 1464904, 0
>              grub2/ fs/xfs.c:515: Reading inode (132) - 64, 1024
>              grub/ fs/xfs.c:515: Reading inode (139) - 64, 2816
>              grub>
>      Signed-off-by: Erwan Velu <[2]e.velu@criteo.com>
>      ---
>       grub-core/fs/xfs.c | 10 ++++++----
>       1 file changed, 6 insertions(+), 4 deletions(-)
>      diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
>      index 0f524c3a8a61..becea5bcdf61 100644
>      --- a/grub-core/fs/xfs.c
>      +++ b/grub-core/fs/xfs.c
>      @@ -192,6 +192,7 @@ struct grub_xfs_time_legacy
>         grub_uint32_t nanosec;
>       } GRUB_PACKED;
>      +// From
>      [3]https://mirrors.edge.kernel.org/pub/linux/utils/fs/xfs/docs/xfs_f
>      ilesystem_structure.pdf about 'struct xfs_dinode_core'
>       struct grub_xfs_inode
>       {
>         grub_uint8_t magic[2];
>      @@ -208,14 +209,15 @@ struct grub_xfs_inode
>         grub_uint32_t nextents;
>         grub_uint16_t unused3;
>         grub_uint8_t fork_offset;
>      -  grub_uint8_t unused4[37];
>      +  grub_uint8_t unused4[17]; // Last member of inode v2
>      +  grub_uint8_t unused5[20]; // First member of inode v3
>         grub_uint64_t flags2;
>      -  grub_uint8_t unused5[48];
>      +  grub_uint8_t unused6[48]; // Last member of inode v3
>       } GRUB_PACKED;
>       #define XFS_V3_INODE_SIZE      sizeof(struct grub_xfs_inode)
>      -/* Size of struct grub_xfs_inode until fork_offset (included). */
>      -#define XFS_V2_INODE_SIZE      (XFS_V3_INODE_SIZE - 92)
>      +/* Size of struct grub_xfs_inode v2, up to unused4 included */
>      +#define XFS_V2_INODE_SIZE      (XFS_V3_INODE_SIZE - 76)
>       struct grub_xfs_dirblock_tail
>       {
>      --
>      2.25.1
> 
> References
> 
>    1. mailto:erwanaliasr1@gmail.com
>    2. mailto:e.velu@criteo.com
>    3. https://mirrors.edge.kernel.org/pub/linux/utils/fs/xfs/docs/xfs_filesystem_structure.pdf

-- 
Carlos


