Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nUyz4-0002DS-Gd
	for mharc-grub-devel@gnu.org; Thu, 17 Mar 2022 18:52:42 -0400
Received: from eggs.gnu.org ([209.51.188.92]:56506)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nUyz2-0002D8-Kq
 for grub-devel@gnu.org; Thu, 17 Mar 2022 18:52:40 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:60226)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nUyz0-0005y2-RA
 for grub-devel@gnu.org; Thu, 17 Mar 2022 18:52:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36084 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2136607AbiCQWwe (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 17 Mar 2022 23:52:34 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 17 Mar 2022 23:52:31 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Chad Kimes <chkimes@github.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/2] Add vlan information to net_ls_addr output
Message-ID: <20220317225231.mfrrgufhrkvek6dk@tomti.i.net-space.pl>
References: <20220305034636.316835-1-chkimes@github.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220305034636.316835-1-chkimes@github.com>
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
X-List-Received-Date: Thu, 17 Mar 2022 22:52:41 -0000

Hey,

First of all, if you send multiple patches please add cover letter to
the patch series. Her is a good example [1].

On Fri, Mar 04, 2022 at 10:46:35PM -0500, Chad Kimes via Grub-devel wrote:
> Example output:
>   grub> net_ls_addr
>   efinet1 00:11:22:33:44:55 192.168.0.100 vlan100

If you give examples please use addresses from example IP network,
192.0.2.0/24 [2].

> Signed-off-by: Chad Kimes <chkimes@github.com>
> ---
>  grub-core/net/net.c | 18 +++++++++++++++++-
>  include/grub/net.h  |  8 ++++++++
>  2 files changed, 25 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/net/net.c b/grub-core/net/net.c
> index 4d3eb5c1a..33e35d5b5 100644
> --- a/grub-core/net/net.c
> +++ b/grub-core/net/net.c
> @@ -781,6 +781,20 @@ grub_net_hwaddr_to_str (const grub_net_link_level_address_t *addr, char *str)
>    grub_printf (_("Unsupported hw address type %d\n"), addr->type);
>  }
>
> +void
> +grub_net_vlan_to_str (grub_uint16_t vlantag, char *str)
> +{
> +  str[0] = 0;
> +
> +  /* 12 bits are used to identify the vlan in 802.1Q */
> +  vlantag = vlantag & 0xFFF;
> +
> +  if (vlantag == 0)
> +    return;
> +
> +  grub_snprintf (str, GRUB_NET_MAX_STR_VLAN_LEN, "vlan%u", vlantag);
> +}
> +
>  int
>  grub_net_hwaddr_cmp (const grub_net_link_level_address_t *a,
>  		     const grub_net_link_level_address_t *b)
> @@ -1250,9 +1264,11 @@ grub_cmd_listaddrs (struct grub_command *cmd __attribute__ ((unused)),
>    {
>      char bufh[GRUB_NET_MAX_STR_HWADDR_LEN];
>      char bufn[GRUB_NET_MAX_STR_ADDR_LEN];
> +    char bufv[GRUB_NET_MAX_STR_VLAN_LEN];

Please add empty line here.

>      grub_net_hwaddr_to_str (&inf->hwaddress, bufh);
>      grub_net_addr_to_str (&inf->address, bufn);
> -    grub_printf ("%s %s %s\n", inf->name, bufh, bufn);
> +    grub_net_vlan_to_str (inf->vlantag, bufv);
> +    grub_printf ("%s %s %s %s\n", inf->name, bufh, bufn, bufv);
>    }
>    return GRUB_ERR_NONE;
>  }
> diff --git a/include/grub/net.h b/include/grub/net.h
> index 7ae4b6bd8..7fccad8ec 100644
> --- a/include/grub/net.h
> +++ b/include/grub/net.h
> @@ -512,12 +512,20 @@ grub_net_addr_cmp (const grub_net_network_level_address_t *a,
>
>  #define GRUB_NET_MAX_STR_HWADDR_LEN (sizeof ("XX:XX:XX:XX:XX:XX"))
>
> +/*
> +  Max VLAN id = 4094
> + */

Please fix this comment [3].

> +#define GRUB_NET_MAX_STR_VLAN_LEN (sizeof ("vlanXXXX"))

Daniel

[1] https://lists.gnu.org/archive/html/grub-devel/2022-03/msg00081.html
[2] https://datatracker.ietf.org/doc/html/rfc5737
[3] https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Comments

