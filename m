Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZCWUm-00023a-Pm
	for mharc-grub-devel@gnu.org; Tue, 07 Jul 2015 13:17:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57371)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ZCWUj-0001x5-NW
	for grub-devel@gnu.org; Tue, 07 Jul 2015 13:17:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ZCWUg-0006oo-9G
	for grub-devel@gnu.org; Tue, 07 Jul 2015 13:17:21 -0400
Received: from mail-wi0-f174.google.com ([209.85.212.174]:32897)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ZCWUg-0006le-3t
	for grub-devel@gnu.org; Tue, 07 Jul 2015 13:17:18 -0400
Received: by wiwl6 with SMTP id l6so321243700wiw.0
	for <grub-devel@gnu.org>; Tue, 07 Jul 2015 10:17:16 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=qahhBw+IgdS1MW3DDRd6EkREbsZG27q1mV6Q2pAIM4Y=;
	b=Xl8curPDpr+NPo8RC3lTec2+bLOUcVOd8zQpaaRjuGylohWCcnqdFIRlhJRSx0tEKI
	v8cWFXA+MZaIA7b8WP2nbT9bRD4wk+UMHZNwivKkX7CSGr2V4WtUN+lhCHJrducDq9uv
	rbDL+ZY6R30tr2pz240yduhGSgcTghlP8LQqsQn0yI3o4tNEfcNdWgdmcOcGrhmoVrIp
	jY3zq+wd/Rky0G5xZ1UU8re/+jFOXXMs63JAE1eSn7eH8gAtIFYM0Q1cwGelcm+VGXsk
	+g9vkRspHVWeWxxrzQUCfvLksux/ErFjGqnGk0Bu7oMtz089Hv0h3OOGmril8a5XV6Jh
	eM5Q==
X-Gm-Message-State: ALoCoQk+yWA3MKKc8dY1f2KyuVbO30tLcROL8V4JMHr6uMmVy6NT/dZAc0f1x4tTERZ+T8mXy8mt
X-Received: by 10.180.208.7 with SMTP id ma7mr107208007wic.0.1436289436772;
	Tue, 07 Jul 2015 10:17:16 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by mx.google.com with ESMTPSA id d5sm910644wiz.24.2015.07.07.10.17.15
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Tue, 07 Jul 2015 10:17:15 -0700 (PDT)
Date: Tue, 7 Jul 2015 18:17:13 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] zfs: fix compilation failure with clang due to alignment
Message-ID: <20150707171713.GB8790@bivouac.eciton.net>
References: <1435950347-20073-1-git-send-email-arvidjaar@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1435950347-20073-1-git-send-email-arvidjaar@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.174
Cc: jack@suse.cz
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 07 Jul 2015 17:17:23 -0000

On Fri, Jul 03, 2015 at 10:05:47PM +0300, Andrei Borzenkov wrote:
> I do not claim I understand why clang complains, but this patch does
> fix it.
> 
> fs/xfs.c:452:25: error: cast from 'struct grub_xfs_btree_node *' to
>       'grub_uint64_t *' (aka 'unsigned long long *') increases required
>       alignment from 1 to 8 [-Werror,-Wcast-align]
>   grub_uint64_t *keys = (grub_uint64_t *)(leaf + 1);
>                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~
> 1 error generated.
> 
> ---
> 
> Jan, do you have any idea what's wrong and whether this is proper fix?
> Or should I raise it with clang?

Well, the problem is that struct grub_xfs_btree_node is defined with
GRUB_PACKED - forcing a 1-byte alignment requirement as opposed to the
8-byte requirement that would naturally be enforced by the struct
contents. And apparently clang objects to this, whereas gcc thinks
everything is fine ... even though -Wcast-align is explicitly used.

Now, grub_xfs_btree_keys() is only called by grub_xfs_read_block(),
where it is immediately stuffed back into another 8-byte aligned
pointer. And then the alignment is immediately discarded again by
casting it to a (char *) for an arithmetic operation.

If the alignment is indeed not required, it may be worth explicitly
marking that pointer as one to a potentially unaligned location.
But we don't currently appear to have a GRUB_UNALIGNED macro, to match
the GRUB_PACKED for structs. Should we?

If so, something like the following could be added to your patch for a
more complete fix:
--- a/grub-core/fs/xfs.c
+++ b/grub-core/fs/xfs.c
@@ -488,7 +488,7 @@ grub_xfs_read_block (grub_fshelp_node_t node,
grub_disk_addr_t fileblock)
   if (node->inode.format == XFS_INODE_FORMAT_BTREE)
     {
       struct grub_xfs_btree_root *root;
-      const grub_uint64_t *keys;
+      const grub_uint64_t *keys GRUB_UNALIGNED;
       int recoffset;
 
       leaf = grub_malloc (node->data->bsize);
diff --git a/include/grub/types.h b/include/grub/types.h
index e732efb..720e236 100644
--- a/include/grub/types.h
+++ b/include/grub/types.h
@@ -30,6 +30,8 @@
 #define GRUB_PACKED __attribute__ ((packed))
 #endif
 
+#define GRUB_UNALIGNED __attribute__ ((aligned (1)))
+
 #ifdef GRUB_BUILD
 # define GRUB_CPU_SIZEOF_VOID_P        BUILD_SIZEOF_VOID_P
 # define GRUB_CPU_SIZEOF_LONG  BUILD_SIZEOF_LONG

/
    Leif

>  grub-core/fs/xfs.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
> index 7249291..ea8cf7e 100644
> --- a/grub-core/fs/xfs.c
> +++ b/grub-core/fs/xfs.c
> @@ -445,14 +445,14 @@ grub_xfs_next_de(struct grub_xfs_data *data, struct grub_xfs_dir2_entry *de)
>    return (struct grub_xfs_dir2_entry *)(((char *)de) + ALIGN_UP(size, 8));
>  }
>  
> -static grub_uint64_t *
> +static void *
>  grub_xfs_btree_keys(struct grub_xfs_data *data,
>  		    struct grub_xfs_btree_node *leaf)
>  {
> -  grub_uint64_t *keys = (grub_uint64_t *)(leaf + 1);
> +  char *keys = (char *)leaf + sizeof (*leaf);
>  
>    if (data->hascrc)
> -    keys += 6;	/* skip crc, uuid, ... */
> +    keys += 6 * sizeof (grub_uint64_t);	/* skip crc, uuid, ... */
>    return keys;
>  }
>  
> -- 
> tg: (7a21030..) u/xfs-clang-align (depends on: master)
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

