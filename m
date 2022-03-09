Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nRynS-0004xF-UD
	for mharc-grub-devel@gnu.org; Wed, 09 Mar 2022 11:04:19 -0500
Received: from eggs.gnu.org ([209.51.188.92]:60238)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nRynQ-0004vu-Pp
 for grub-devel@gnu.org; Wed, 09 Mar 2022 11:04:16 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:49916)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nRynO-0007mx-CA
 for grub-devel@gnu.org; Wed, 09 Mar 2022 11:04:15 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50976 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2131482AbiCIQEK (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 9 Mar 2022 17:04:10 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 9 Mar 2022 17:04:08 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: Qiumiao Zhang via Grub-devel <grub-devel@gnu.org>,
 Qiumiao Zhang <zhangqiumiao1@huawei.com>, fengtao40@huawei.com,
 rose.chen@huawei.com, yanan@huawei.com
Subject: Re: [PATCH] net: fix null pointer dereference when parsing
 ICMP6_ROUTER_ADVERTISE messages
Message-ID: <20220309160408.cycfjipn4qqitgdw@tomti.i.net-space.pl>
References: <20220217134858.1997-1-zhangqiumiao1@huawei.com>
 <20220217153252.14af7e8e@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220217153252.14af7e8e@crass-HP-ZBook-15-G2>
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
X-List-Received-Date: Wed, 09 Mar 2022 16:04:17 -0000

On Thu, Feb 17, 2022 at 03:32:52PM -0600, Glenn Washburn wrote:
> On Thu, 17 Feb 2022 21:48:58 +0800
> Qiumiao Zhang via Grub-devel <grub-devel@gnu.org> wrote:
>
> > During UEFI PXE boot in IPv6 network, if the DHCP server adopts stateful automatic
> > configuration, when the client receives the ICMP6_ROUTER_ADVERTISE message multicast
> > from the server, it will cause the problem of dereference null
> > pointer and cause the grub2 program to crash.
>
> This commit message could be more clear. Maybe have something like:
>
>   During UEFI PXE boot in IPv6 network, if the DHCP server adopts
>   stateful automatic configuration, then the client receives a
>   ICMP6_ROUTER_ADVERTISE multicast message from the server. This may be
>   received without the interfaced having a configured network address,
>   so orig_inf will be null, which can lead to a null dereference when
>   creating the default route.
>
> Of course, assuming that the above is in fact correct.
>
> >
> > Fixes bug: https://savannah.gnu.org/bugs/index.php?62072
> > ---
> >  grub-core/net/icmp6.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/grub-core/net/icmp6.c b/grub-core/net/icmp6.c
> > index 2cbd95d..264fc4a 100644
> > --- a/grub-core/net/icmp6.c
> > +++ b/grub-core/net/icmp6.c
> > @@ -477,7 +477,7 @@ grub_net_recv_icmp6_packet (struct grub_net_buff *nb,
> >
> >  	    /* May not have gotten slaac info, find a global address on this
> >  	      card.  */
> > -	    if (route_inf == NULL)
> > +	    if (route_inf == NULL && orig_inf != NULL)
>
> So if orig_inf == NULL and route_inf == NULL here, we do not set a
> default route. Does this have any implications to be concerned about?
>
> In this case, can we still find a good route interface and setup a
> default route?

Qiumiao, I am happy to take this patch but before that please address
Glenn's concerns.

Daniel

