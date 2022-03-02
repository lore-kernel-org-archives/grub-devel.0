Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nPTsr-0001hF-Em
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2022 13:39:34 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39332)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nPTsi-0001dG-Kw
 for grub-devel@gnu.org; Wed, 02 Mar 2022 13:39:30 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43341)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nPTsd-0001hX-G5
 for grub-devel@gnu.org; Wed, 02 Mar 2022 13:39:21 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43054 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1970757AbiCBSjO (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 2 Mar 2022 19:39:14 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 2 Mar 2022 19:39:11 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Chad Kimes <chkimes@github.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Fix vlan networking on little-endian systems
Message-ID: <20220302183911.blkvv4vxjoa242tu@tomti.i.net-space.pl>
References: <20220301161852.248546-1-chkimes@github.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220301161852.248546-1-chkimes@github.com>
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
X-List-Received-Date: Wed, 02 Mar 2022 18:39:32 -0000

On Tue, Mar 01, 2022 at 11:18:52AM -0500, Chad Kimes via Grub-devel wrote:
> Vlan configuration seems to have never worked on little-endian systems. This is
> likely because VLANTAG_IDENTIFIER is not byte-swapped before copying into the
> net buffer, nor is vlantag. We can resolve this by using grub_cpu_to_be16 and
> its inverse when copying vlan info to/from the net buffer.

Please add your Signed-off-by tag here.

> ---
>  grub-core/net/ethernet.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/net/ethernet.c b/grub-core/net/ethernet.c
> index 4d7ceed6f..e49ccc940 100644
> --- a/grub-core/net/ethernet.c
> +++ b/grub-core/net/ethernet.c
> @@ -58,7 +58,7 @@ send_ethernet_packet (struct grub_net_network_level_interface *inf,
>    struct etherhdr *eth;
>    grub_err_t err;
>    grub_uint8_t etherhdr_size;
> -  grub_uint16_t vlantag_id = VLANTAG_IDENTIFIER;
> +  grub_uint16_t vlantag_id = grub_cpu_to_be16 (VLANTAG_IDENTIFIER);

s/grub_cpu_to_be16/grub_cpu_to_be16_compile_time/

>    etherhdr_size = sizeof (*eth);
>    COMPILE_TIME_ASSERT (sizeof (*eth) + 4 < GRUB_NET_MAX_LINK_HEADER_SIZE);
> @@ -93,8 +93,9 @@ send_ethernet_packet (struct grub_net_network_level_interface *inf,
>                     (char *) nb->data + etherhdr_size - 6, 2);
>
>        /* Add the tag in the middle */
> +      grub_uint16_t vlan = grub_cpu_to_be16 (inf->vlantag);
>        grub_memcpy ((char *) nb->data + etherhdr_size - 6, &vlantag_id, 2);
> -      grub_memcpy ((char *) nb->data + etherhdr_size - 4, (char *) &(inf->vlantag), 2);
> +      grub_memcpy ((char *) nb->data + etherhdr_size - 4, &vlan, 2);
>      }
>
>    return inf->card->driver->send (inf->card, nb);
> @@ -118,9 +119,9 @@ grub_net_recv_ethernet_packet (struct grub_net_buff *nb,
>    /* Check if a vlan-tag is present. If so, the ethernet header is 4 bytes */
>    /* longer than the original one. The vlantag id is extracted and the header */
>    /* is reseted to the original size. */
> -  if (grub_get_unaligned16 (nb->data + etherhdr_size - 2) == VLANTAG_IDENTIFIER)
> +  if (grub_get_unaligned16 (nb->data + etherhdr_size - 2) == grub_cpu_to_be16 (VLANTAG_IDENTIFIER))

Ditto.

>      {
> -      vlantag = grub_get_unaligned16 (nb->data + etherhdr_size);
> +      vlantag = grub_be_to_cpu16 (grub_get_unaligned16 (nb->data + etherhdr_size));
>        etherhdr_size += 4;
>        /* Move eth type to the original position */
>        grub_memcpy((char *) nb->data + etherhdr_size - 6,

Daniel

