Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1psOt5-0004P6-AC
	for mharc-grub-devel@gnu.org; Fri, 28 Apr 2023 10:15:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1psOt4-0004Ox-2L
 for grub-devel@gnu.org; Fri, 28 Apr 2023 10:15:50 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1psOt1-00040F-2I
 for grub-devel@gnu.org; Fri, 28 Apr 2023 10:15:49 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35080 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2176038AbjD1OP0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 28 Apr 2023 16:15:26 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 28 Apr 2023 16:15:24 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Roger Pau Monne via Grub-devel <grub-devel@gnu.org>
Cc: Roger Pau Monne <roger.pau@citrix.com>, daniel.kiper@oracle.com,
 alexander.burmashev@oracle.com, phcoder@gmail.com
Subject: Re: [PATCH] lib/relocator: always enforce the requested alignment in
 malloc_in_range()
Message-ID: <20230428141524.4c3yt5hi4vxf7fds@tomti.i.net-space.pl>
References: <20230427150654.75519-1-roger.pau@citrix.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20230427150654.75519-1-roger.pau@citrix.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 28 Apr 2023 14:15:50 -0000

On Thu, Apr 27, 2023 at 05:06:54PM +0200, Roger Pau Monne via Grub-devel wrote:
> On failure to allocate from grub_relocator_firmware_alloc_region() in
> malloc_in_range() the function would stop enforcing the alignment, and
> the following was returned:
>
> lib/relocator.c:431: trying to allocate in 0x200000-0xffbf9fff aligned 0x200000 size 0x406000
> lib/relocator.c:1197: allocated: 0x74de2000+0x406000
> lib/relocator.c:1407: allocated 0x74de2000/0x74de2000
>
> Fix this by making sure that target always contains a suitably aligned
> address.  After the change the return from the function is:
>
> lib/relocator.c:431: trying to allocate in 0x200000-0xffb87fff aligned 0x200000 size 0x478000
> lib/relocator.c:1204: allocated: 0x74c00000+0x478000
> lib/relocator.c:1414: allocated 0x74c00000/0x74c00000
>
> Fixes: 3a5768645c05 ('First version of allocation from firmware')
> Signed-off-by: Roger Pau Monné <roger.pau@citrix.com>

LGTM but I would like to hear Vladimir's opinion too.

Daniel

> ---
>  grub-core/lib/relocator.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/lib/relocator.c b/grub-core/lib/relocator.c
> index bfcc70dac3cc..d8840682c19c 100644
> --- a/grub-core/lib/relocator.c
> +++ b/grub-core/lib/relocator.c
> @@ -744,7 +744,7 @@ malloc_in_range (struct grub_relocator *rel,
>  	    {
>  	      target = starta;
>  	      if (target < start)
> -		target = start;
> +		target = ALIGN_UP (start, align);
>  	      if (target + size <= end && target + size <= events[j].pos)
>  		/* Found an usable address.  */
>  		goto found;
> @@ -761,7 +761,7 @@ malloc_in_range (struct grub_relocator *rel,
>  	    {
>  	      target = starta - size;
>  	      if (target > end - size)
> -		target = end - size;
> +		target = ALIGN_UP (end - size, align);
>  	      if (target >= start && target >= events[j].pos)
>  		goto found;
>  	    }

