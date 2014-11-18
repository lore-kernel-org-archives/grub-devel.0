Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xqdkb-0003E7-Cl
	for mharc-grub-devel@gnu.org; Tue, 18 Nov 2014 03:03:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54788)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1XqdkU-0002wN-Fq
	for grub-devel@gnu.org; Tue, 18 Nov 2014 03:03:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1XqdkO-0004YE-Pl
	for grub-devel@gnu.org; Tue, 18 Nov 2014 03:02:54 -0500
Received: from mail-ob0-x235.google.com ([2607:f8b0:4003:c01::235]:65040)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1XqdkO-0004X2-Je
	for grub-devel@gnu.org; Tue, 18 Nov 2014 03:02:48 -0500
Received: by mail-ob0-f181.google.com with SMTP id gq1so4501591obb.26
	for <grub-devel@gnu.org>; Tue, 18 Nov 2014 00:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:cc:subject:message-id:references:mime-version
	:content-type:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=9Azv90vurJ4P8rMB2k1yPD656erYxh46NYLcBvmxcxk=;
	b=v78XDA7hjPYpJe6JwC+izW9vRXe5yCz51kYdZIMZvSr+9JPDeuWdBNLQcRYeL6NaHk
	l0SkErQTBotZSNzeXsq6RclrEpuSGhRbTZl1/XnLhCQEnqewyJaiauwqET2WjUkm1hMW
	FLg/P1qV5F7vh7EHsQJ9Pp/nLcx1jKZYCO0S4TTnU88T/t0ECnEE1JgCUlYOyUcp8FNN
	kJqfDxbb/R4mrqsXaiyeezHj7XdxQ2ccHiTMmRSz0dTfcyaSCcy3Q+Mav0LycClZpfoN
	7jGg+NivvGnPz/QMbe6R4OJsqAAouC5agx1cewqgG/t60zmJLda5SD9kSoQqxPyPTSf2
	0H7g==
X-Received: by 10.202.51.67 with SMTP id z64mr5629920oiz.57.1416297767433;
	Tue, 18 Nov 2014 00:02:47 -0800 (PST)
Received: from linux-dsax.tai.apac.novell.com ([130.57.30.250])
	by mx.google.com with ESMTPSA id
	kv10sm5584878obb.15.2014.11.18.00.02.45 for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 18 Nov 2014 00:02:46 -0800 (PST)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Tue, 18 Nov 2014 15:56:03 +0800
From: Michael Chang <mchang@suse.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH] send router solicitation for ipv6 address autoconf
Message-ID: <20141118075603.GB8691@linux-dsax.tai.apac.novell.com>
References: <1415871743-17879-1-git-send-email-mchang@suse.com>
	<20141115195442.66f0e786@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20141115195442.66f0e786@opensuse.site>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::235
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Tue, 18 Nov 2014 08:03:00 -0000

On Sat, Nov 15, 2014 at 07:54:42PM +0300, Andrei Borzenkov wrote:
> В Thu, 13 Nov 2014 17:42:23 +0800
> Michael Chang <mchang@suse.com> пишет:
> 
> > Many routers have long router advertisment interval configured by
> > default. The Neighbor Discovery protocol (RFC4861) has defined default
> > MaxRtrAdvInterval value as 600 seconds and
> > MinRtrAdvInterval as 0.33*MaxRtrAdvInterval. This makes
> > net_ipv6_autoconf fails more often than not as currently it passively
> > listens the RA message to perfom address autoconfiguration.
> > 
> > This patch tries to send router solicitation to overcome the problem of
> > long RA interval.
> > ---
> >  grub-core/net/icmp6.c |   81 +++++++++++++++++++++++++++++++++++++++++++++++++
> >  grub-core/net/net.c   |    4 ++-
> >  include/grub/net/ip.h |    2 +
> >  3 files changed, 86 insertions(+), 1 deletions(-)
> > 
> > diff --git a/grub-core/net/icmp6.c b/grub-core/net/icmp6.c
> > index 796d549..87b264f 100644
> > --- a/grub-core/net/icmp6.c
> > +++ b/grub-core/net/icmp6.c
> > @@ -72,6 +72,11 @@ struct neighbour_advertise
> >    grub_uint64_t target[2];
> >  } GRUB_PACKED;
> >  
> > +struct router_solicit
> > +{
> > +  grub_uint32_t reserved;
> > +} GRUB_PACKED;
> > +
> >  enum
> >    {
> >      FLAG_SLAAC = 0x40
> > @@ -81,6 +86,7 @@ enum
> >    {
> >      ICMP6_ECHO = 128,
> >      ICMP6_ECHO_REPLY = 129,
> > +    ICMP6_ROUTER_SOLICIT = 133,
> >      ICMP6_ROUTER_ADVERTISE = 134,
> >      ICMP6_NEIGHBOUR_SOLICIT = 135,
> >      ICMP6_NEIGHBOUR_ADVERTISE = 136,
> > @@ -533,3 +539,78 @@ grub_net_icmp6_send_request (struct grub_net_network_level_interface *inf,
> >    grub_netbuff_free (nb);
> >    return err;
> >  }
> > +
> > +grub_err_t
> > +grub_net_icmp6_send_router_solicit (struct grub_net_network_level_interface *inf)
> > +{
> > +  struct grub_net_buff *nb;
> > +  grub_err_t err = GRUB_ERR_NONE;
> > +  grub_net_network_level_address_t multicast;
> > +  grub_net_link_level_address_t ll_multicast;
> > +  struct option_header *ohdr;
> > +  struct router_solicit *sol;
> > +  struct icmp_header *icmphr;
> > +
> > +  multicast.type = GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6;
> > +  multicast.ipv6[0] = grub_be_to_cpu64_compile_time (0xff02ULL << 48);
> > +  multicast.ipv6[1] = grub_be_to_cpu64_compile_time (0x02ULL);
> > +
> 
> Could you use cpu_to_be variant; it makes it less confusing (that is
> what we do here).

Agreed. But how about to define hton and ntoh family ?

> 
> > +  err = grub_net_link_layer_resolve (inf, &multicast, &ll_multicast);
> > +  if (err)
> > +    return err;
> > +
> > +  nb = grub_netbuff_alloc (sizeof (struct router_solicit)
> > +			   + sizeof (struct option_header)
> > +			   + 6
> > +			   + sizeof (struct icmp_header)
> > +			   + GRUB_NET_OUR_IPV6_HEADER_SIZE
> > +			   + GRUB_NET_MAX_LINK_HEADER_SIZE);
> > +  if (!nb)
> > +    return grub_errno;
> > +  err = grub_netbuff_reserve (nb,
> > +			      sizeof (struct router_solicit)
> > +			      + sizeof (struct option_header)
> > +			      + 6
> > +			      + sizeof (struct icmp_header)
> > +			      + GRUB_NET_OUR_IPV6_HEADER_SIZE
> > +			      + GRUB_NET_MAX_LINK_HEADER_SIZE);
> > +
> 
> Error check?

OK. I'll add it.

> 
> Otherwise personally I'm fine with it.

Thanks for review, I'll submit second version soon.

Regards,
Michael

