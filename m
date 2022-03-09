Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nRyjL-00022e-UM
	for mharc-grub-devel@gnu.org; Wed, 09 Mar 2022 11:00:12 -0500
Received: from eggs.gnu.org ([209.51.188.92]:58952)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nRyjJ-00020a-60
 for grub-devel@gnu.org; Wed, 09 Mar 2022 11:00:01 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:49907)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nRyjH-0006iK-FZ
 for grub-devel@gnu.org; Wed, 09 Mar 2022 11:00:00 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50966 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2131482AbiCIP7z (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 9 Mar 2022 16:59:55 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 9 Mar 2022 16:59:53 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] net: check against nb->tail in grub_netbuff_pull
Message-ID: <20220309155953.n5mrbr56sm2ay4zs@tomti.i.net-space.pl>
References: <20220304133904.2562231-1-dja@axtens.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220304133904.2562231-1-dja@axtens.net>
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
X-List-Received-Date: Wed, 09 Mar 2022 16:00:01 -0000

On Sat, Mar 05, 2022 at 12:39:04AM +1100, Daniel Axtens wrote:
> GRUB netbuff structure members track 2 different things: the extent of memory
> allocated for the packet, and the extent of memory currently being worked on.
> 
> This works out in the structure as follows:
> 
>  nb->head: beginning of the allocation
>  nb->data: beginning of the working data
>  nb->tail: end of the working data
>  nb->end:  end of the allocation
> 
> The head and end pointers are set in grub_netbuff_alloc and do not change.
> The data and tail pointers are initialised to point at start of the
> allocation (that is, head == data == tail initially), and are then
> manipulated by grub_netbuff_* functions. Key functions are as follows:
> 
>  - grub_netbuff_put: 'Put' more data into the packet - advance nb->tail.
>  - grub_netbuff_unput: trim the tail of the packet - retract nb->tail
>  - grub_netbuff_pull: 'consume' some packet data - advance nb->data
>  - grub_netbuff_reserve: reserve space for future headers - advance nb->data and
>                          nb->tail
>  - grub_netbuff_push: 'un-consume' data to allow headers to be written -
>                       retract nb->data.
> 
> Each of those functions does some form of error checking. For example,
> grub_netbuff_put does not allow nb->tail to exceed nb->end, and
> grub_netbuff_push does not allow nb->data to be before nb->head.
> 
> However, grub_netbuff_pull's error checking is a bit weird. It advances nb->data
> and checks that it does not exceed nb->end. That allows you to get into the
> situation where nb->data > nb->tail, which should not be.
> 
> Make grub_netbuff_pull check against both nb->tail and nb->end. In theory just
> checking against ->tail should be sufficient but the extra check should be
> cheap and seems like good defensive practice.
> 
> Signed-off-by: Daniel Axtens <dja@axtens.net>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

