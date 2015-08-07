Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZNdAh-0000xJ-KN
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2015 04:38:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35901)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZNdAf-0000xC-5o
	for grub-devel@gnu.org; Fri, 07 Aug 2015 04:38:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZNdAd-0008Dr-Go
	for grub-devel@gnu.org; Fri, 07 Aug 2015 04:38:32 -0400
Received: from mail-oi0-x229.google.com ([2607:f8b0:4003:c06::229]:33778)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZNdAd-0008Dn-Bm
	for grub-devel@gnu.org; Fri, 07 Aug 2015 04:38:31 -0400
Received: by oio137 with SMTP id 137so49703647oio.0
	for <grub-devel@gnu.org>; Fri, 07 Aug 2015 01:38:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=qwmpKSNEgJ3odQkatmLa/0q3/ah0O1eLxREPFsCsedc=;
	b=ezm6Fz/qFCYjY/vT92QfozRsVR7my2/TzsgCD3z7CYBYJYCyAw3nV6m0G8FTA1UGM4
	kYAxlf+48esa/YJrd8+7WARnT756Fr7iq9T2ojuuSpv44MJdKdUFdUyyhEtkXUVJDvr3
	sbnhmxpS4MfNe3hVUTmlFeTNShKmjtCsQYoFAs7hugrnK+dd/EJM9WqypluJv8Dj//U5
	6vM51GH+ZzY5AZuChP07rB9Bqkfyml6UBe9GwhrIoaP1sIPNjHucFLVp8T7O1dDw7dcM
	gQ+Kswdv3186yCDY9KlmdLWwk7Zxm4zRlfMkqVSGQb0LS3uqdsreEoi2X9A510BINu43
	TE/w==
MIME-Version: 1.0
X-Received: by 10.202.177.68 with SMTP id a65mr5384456oif.64.1438936710577;
	Fri, 07 Aug 2015 01:38:30 -0700 (PDT)
Received: by 10.202.214.12 with HTTP; Fri, 7 Aug 2015 01:38:30 -0700 (PDT)
In-Reply-To: <1438799799-32097-2-git-send-email-jbacik@fb.com>
References: <1438799799-32097-1-git-send-email-jbacik@fb.com>
	<1438799799-32097-2-git-send-email-jbacik@fb.com>
Date: Fri, 7 Aug 2015 11:38:30 +0300
Message-ID: <CAA91j0UXW7=T=rR90=zJZ7SSZ1gWKU7vwdT030KOk9_rXk455g@mail.gmail.com>
Subject: Re: [PATCH 2/3] net: add local route when creating link local ipv6
	interface
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Josef Bacik <jbacik@fb.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::229
Cc: =?UTF-8?B?5by15paH6I+v?= <mchang@suse.com>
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
X-List-Received-Date: Fri, 07 Aug 2015 08:38:34 -0000

On Wed, Aug 5, 2015 at 9:36 PM, Josef Bacik <jbacik@fb.com> wrote:
> In order to talk to link local ipv6 addresses we need to have a route out of the
> link local interface for this to work.  Thanks,
>
> Signed-off-by: Josef Bacik <jbacik@fb.com>
> ---
>  grub-core/net/net.c | 14 +++++++++++++-
>  1 file changed, 13 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/net/net.c b/grub-core/net/net.c
> index 21a4e94..f96297a 100644
> --- a/grub-core/net/net.c
> +++ b/grub-core/net/net.c
> @@ -297,7 +297,9 @@ grub_net_ipv6_get_link_local (struct grub_net_card *card,
>    struct grub_net_network_level_interface *inf;
>    char *name;
>    char *ptr;
> +  grub_err_t err;
>    grub_net_network_level_address_t addr;
> +  grub_net_network_level_netaddress_t netaddr;
>
>    name = grub_malloc (grub_strlen (card->name)
>                       + GRUB_NET_MAX_STR_HWADDR_LEN
> @@ -325,7 +327,17 @@ grub_net_ipv6_get_link_local (struct grub_net_card *card,
>        ptr += grub_strlen (ptr);
>      }
>    ptr = grub_stpcpy (ptr, ":link");
> -  return grub_net_add_addr_real (name, card, &addr, hwaddr, 0);
> +  inf = grub_net_add_addr_real (name, card, &addr, hwaddr, 0);
> +  if (!inf)
> +    return NULL;
> +  netaddr.type = GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
> +  netaddr.ipv6.base[0] = grub_cpu_to_be64_compile_time (0xfe80ULL << 48);
> +  netaddr.ipv6.base[1] = 0;
> +  netaddr.ipv6.masksize = 64;
> +  err = grub_net_add_route (name, netaddr, inf);

In case of multiple active interfaces it effectively directs all
link-local traffic to one interface only. It does not sound right.

Link-local is link local by definition so we do not really need
routing table at all; but we do need to know via which card to send
it. For the case of single active card we do not have choice, so can
proceed directly to sending.

For multiple active cards one possibility is to start neighbor
detection for link-local on all configured cards. Another to add
explicit host route to each received address pointing to interface via
which it was receieved.


> +  if (err != GRUB_ERR_NONE)
> +    return NULL;
> +  return inf;
>  }
>
>  /* FIXME: allow to specify mac address.  */
> --
> 2.1.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

