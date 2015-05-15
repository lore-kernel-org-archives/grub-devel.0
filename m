Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YtGFi-0006yV-Lq
	for mharc-grub-devel@gnu.org; Fri, 15 May 2015 10:06:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41628)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YtGFf-0006uK-RU
	for grub-devel@gnu.org; Fri, 15 May 2015 10:06:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YtGFc-0003tN-Lu
	for grub-devel@gnu.org; Fri, 15 May 2015 10:06:11 -0400
Received: from mail-wi0-x235.google.com ([2a00:1450:400c:c05::235]:34476)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YtGFc-0003tH-FB
	for grub-devel@gnu.org; Fri, 15 May 2015 10:06:08 -0400
Received: by wicmc15 with SMTP id mc15so39700128wic.1
	for <grub-devel@gnu.org>; Fri, 15 May 2015 07:06:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:cc:subject:message-id:references:mime-version
	:content-type:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=IPw/V0b22f+dJQepqtibVZ1U79ZxOsnqfpNlEQ0iSs0=;
	b=sUG3IVQiHRdlXB0GgJ+F2cJk39cq8gWuYv8s2D7jladzmGy7fufobY339mBxX7e+sD
	GT01I0yGn4qFXQbiMt1Y/nSUjMMwHDe397V3Z4ky4HTfr9/wM+geV/OgwqQg/0q/93h/
	aQl7WZLeih+OLnkFtvjP+ovbOfiz17xIui+tNhMgDKZnShqfvP043McuTeTy7/2LmUmq
	7O/cDHgl7yuO/ZY3NCbi4p64N5AUJ3sIMyqVnCOMHxHJWx9uWSudrWr0dlG7H9Fsc7So
	To/DjtAfkxQx4StjSt/tDvRfokNROJMGTQ77kpvSfWl3yFR34v0ehAHZCP009UhlYZFU
	wrSw==
X-Received: by 10.180.92.161 with SMTP id cn1mr57783499wib.91.1431698766664;
	Fri, 15 May 2015 07:06:06 -0700 (PDT)
Received: from linux-dsax.tai.apac.novell.com (nat.nue.novell.com.
	[195.135.221.2])
	by mx.google.com with ESMTPSA id q4sm2656721wja.24.2015.05.15.07.06.04
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 15 May 2015 07:06:05 -0700 (PDT)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Fri, 15 May 2015 21:57:28 +0800
From: Michael Chang <mchang@suse.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH 1/3] Added net_bootp6 command
Message-ID: <20150515135728.GA12860@linux-dsax.tai.apac.novell.com>
References: <1431420590-7245-1-git-send-email-mchang@suse.com>
	<1431420590-7245-2-git-send-email-mchang@suse.com>
	<20150515092606.3efdf89e@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20150515092606.3efdf89e@opensuse.site>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::235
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
X-List-Received-Date: Fri, 15 May 2015 14:06:12 -0000

On Fri, May 15, 2015 at 09:26:06AM +0300, Andrei Borzenkov wrote:
> В Tue, 12 May 2015 16:49:48 +0800
> Michael Chang <mchang@suse.com> пишет:
> 
> > The net_bootp6 is used to configure the ipv6 network interface through the
> > DHCPv6 protocol Solict/Advertise/Request/Reply.
> > ---
> >  grub-core/net/bootp.c |  895 ++++++++++++++++++++++++++++++++++++++++++++++++-
> >  grub-core/net/ip.c    |   35 ++
> >  include/grub/net.h    |   19 +
> >  3 files changed, 948 insertions(+), 1 deletions(-)
> > 
> > diff --git a/grub-core/net/bootp.c b/grub-core/net/bootp.c
> > index 6136755..5c5eb6f 100644
> > --- a/grub-core/net/bootp.c
> > +++ b/grub-core/net/bootp.c
> > @@ -24,6 +24,8 @@
> >  #include <grub/net/netbuff.h>
> >  #include <grub/net/udp.h>
> >  #include <grub/datetime.h>
> > +#include <grub/time.h>
> > +#include <grub/list.h>
> >  
> >  static void
> >  parse_dhcp_vendor (const char *name, const void *vend, int limit, int *mask)
> > @@ -256,6 +258,646 @@ grub_net_configure_by_dhcp_ack (const char *name,
> >    return inter;
> >  }
> >  
> > +struct grub_dhcpv6_option {
> > +  grub_uint16_t code;
> > +  grub_uint16_t len;
> 
> Won't do; options in packet are unaligned (see below) so you have to
> walk byte buffer using get_unaligned and

I don't get it. Wouldn't the structure attribute GRUB_PACKED do the
trick for us?

> 
> grub_uint8_t code[2]
> grub_uint8_t len[2]
> 
> > +  grub_uint8_t data[0];
> > +} GRUB_PACKED;
> > +
> > +
> > +struct grub_dhcpv6_iana_option {
> > +  grub_uint32_t iaid;
> > +  grub_uint32_t t1;
> > +  grub_uint32_t t2;
> > +  grub_uint8_t data[0];
> > +} GRUB_PACKED;
> > +
> > +struct grub_dhcpv6_iaaddr_option {
> > +  grub_uint8_t addr[16];
> > +  grub_uint32_t preferred_lifetime;
> > +  grub_uint32_t valid_lifetime;
> > +  grub_uint8_t data[0];
> > +} GRUB_PACKED;
> > +
> > +struct grub_DUID_LL
> > +{
> > +  grub_uint16_t type;
> > +  grub_uint16_t hw_type;
> > +  grub_uint8_t hwaddr[6];
> > +} GRUB_PACKED;
> > +
> 
> Probably the same applies to all option definitions.

That would require quite a lot of rewritting basically. (So I'd like it
to be clear to me in the first).

Thanks,
Michael

