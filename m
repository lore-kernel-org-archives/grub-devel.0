Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fuwFU-0001M0-SW
	for mharc-grub-devel@gnu.org; Wed, 29 Aug 2018 04:54:48 -0400
Received: from eggs.gnu.org ([208.118.235.92]:34418)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1fuwFQ-0001La-AZ
	for grub-devel@gnu.org; Wed, 29 Aug 2018 04:54:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1fuwCg-00036p-E0
	for grub-devel@gnu.org; Wed, 29 Aug 2018 04:51:58 -0400
Received: from smtp2.provo.novell.com ([137.65.250.81]:49090)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mchang@suse.com>) id 1fuwCg-00036Y-4y
	for grub-devel@gnu.org; Wed, 29 Aug 2018 04:51:54 -0400
Received: from mazu (prv-ext-foundry1int.gns.novell.com [137.65.251.240])
	by smtp2.provo.novell.com with ESMTP (TLS encrypted);
	Wed, 29 Aug 2018 02:51:49 -0600
Date: Wed, 29 Aug 2018 16:51:46 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Julian Andres Klode <julian.klode@canonical.com>
Subject: Re: [PATCH resend] ofnet: Initialize structs in bootpath parser
Message-ID: <20180829085146.waki4rxau733hfz6@mazu>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>,
	Julian Andres Klode <julian.klode@canonical.com>
References: <20180823114617.gxwxkvqqxlpnktsh@jak-t480s>
	<20180823121256.16764-1-julian.klode@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180823121256.16764-1-julian.klode@canonical.com>
User-Agent: NeoMutt/20170421 (1.8.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 137.65.250.81
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 29 Aug 2018 08:54:47 -0000

Actually I also have a similar patch posted one month ago for the very same
problem.

https://lists.gnu.org/archive/html/grub-devel/2018-07/msg00103.html

But as long as either way will do, I don't mind which one is going to be
reviewed and eventually merged. :)

On Thu, Aug 23, 2018 at 02:12:56PM +0200, Julian Andres Klode wrote:
> Code later on checks if variables inside the struct are
> 0 to see if they have been set, like if there were addresses
> in the bootpath.
> 
> The variables were not initialized however, so the check
> might suceed with uninitialized data, and a new interface
> with random addresses has been added. This caused a weird
> bug in Ubuntu, because when booting from network, we now
> had two interfaces with the same name, and net_default_mac
> pointed to the random one.
> 
> Bug-Ubuntu: https://bugs.launchpad.net/bugs/1785859
> Signed-off-by: Julian Andres Klode <julian.klode@canonical.com>
> ---
>  grub-core/net/drivers/ieee1275/ofnet.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/grub-core/net/drivers/ieee1275/ofnet.c b/grub-core/net/drivers/ieee1275/ofnet.c
> index 002446be1..00abc64bb 100644
> --- a/grub-core/net/drivers/ieee1275/ofnet.c
> +++ b/grub-core/net/drivers/ieee1275/ofnet.c
> @@ -153,8 +153,8 @@ grub_ieee1275_parse_bootpath (const char *devpath, char *bootpath,
>    char *comma_char = 0;
>    char *equal_char = 0;
>    grub_size_t field_counter = 0;
> -  grub_net_network_level_address_t client_addr, gateway_addr, subnet_mask;
> -  grub_net_link_level_address_t hw_addr;
> +  grub_net_network_level_address_t client_addr = {}, gateway_addr = {}, subnet_mask = {};
> +  grub_net_link_level_address_t hw_addr = {};

Well. I personally don't like the idea to use empty initializer list as some
compiler would reject it since it is not defined in ISO C standard to be useful
to initialize "rest" of the structure to zero, if only part of the initialzer
is provided.  The gcc accepts it but is an extenstion syntax anyway.

I think better to have at least one initialzer on the list, like {0} or
similar, which is standard compliant and also more readable.

Thanks,
Michael

>    grub_net_interface_flags_t flags = 0;
>    struct grub_net_network_level_interface *inter = NULL;
>    grub_uint16_t vlantag = 0;
> -- 
> 2.17.1
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

