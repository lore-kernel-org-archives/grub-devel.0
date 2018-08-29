Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fuxBX-0005qf-QR
	for mharc-grub-devel@gnu.org; Wed, 29 Aug 2018 05:54:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38898)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julian.klode@canonical.com>) id 1fuxBS-0005TA-5j
	for grub-devel@gnu.org; Wed, 29 Aug 2018 05:54:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julian.klode@canonical.com>) id 1fux0I-00042G-0M
	for grub-devel@gnu.org; Wed, 29 Aug 2018 05:43:13 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:48456)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <julian.klode@canonical.com>)
	id 1fux0H-0003ut-Oq
	for grub-devel@gnu.org; Wed, 29 Aug 2018 05:43:09 -0400
Received: from mail-wr1-f71.google.com ([209.85.221.71])
	by youngberry.canonical.com with esmtps
	(TLS1.0:RSA_AES_128_CBC_SHA1:16) (Exim 4.76)
	(envelope-from <julian.klode@canonical.com>) id 1fux0G-0003bm-7g
	for grub-devel@gnu.org; Wed, 29 Aug 2018 09:43:08 +0000
Received: by mail-wr1-f71.google.com with SMTP id b17-v6so3128575wrq.0
	for <grub-devel@gnu.org>; Wed, 29 Aug 2018 02:43:08 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:accept-language
	:user-agent;
	bh=jErUk4bq7QR8IkDNrjk/p+fLmULtQ5efTnU/qm6RvvU=;
	b=FjVF0lVOGPs2HB8EO5LYBNk/NhoE7Km4Bz+SvIvn2nOD5cHEBlp+mZ6XwxI2eXKbsI
	VYJUIR5MTaSZkiYbbxM/6UENGeW3edjJ/RvlXN0CJHQN1Ujuj81VyOne9dT3s+69023K
	i8559kkTy+ZrbzwJ2gQvjbtUGiaDOPhPW3xSMiu1ICP7FtVZILbcgNXFVGkyx6vE/sFY
	siXcIhYOfYfooesbaOb+iPIKjAW/OCA7HKrp0A6Rl+zuMDycvt02inJSGRfrm1qQGU2G
	6imrmZkEawcYsW1hpW2VvHGy/TN8KUpZrhA/2tmoshey+31MxODuTe3syiiZ3QpEFLpt
	dGCw==
X-Gm-Message-State: APzg51CYWReohZBPVuOMcjGeyDTK2GpH+QUpU4oXRKzrChJ3IA0NIhIP
	mJqPbVgFKIqIBiPyN1IfhcgwytSYvLqYEI7KgcsCAt4VTzfLcRYc4chhRk00SGG4jseAEgeB2d5
	DaOXQ1ykyGmqePxnK3WP8jhKD5c02
X-Received: by 2002:adf:9244:: with SMTP id 62-v6mr3489989wrj.62.1535535787767;
	Wed, 29 Aug 2018 02:43:07 -0700 (PDT)
X-Google-Smtp-Source: ANB0VdapMcpilCYhhnNefzQNDm0DvEFgvPcPbYK2Wtu1odx3zAlQPd1FyF+hxLSZDvYP8vcyakEzLA==
X-Received: by 2002:adf:9244:: with SMTP id 62-v6mr3489977wrj.62.1535535787502;
	Wed, 29 Aug 2018 02:43:07 -0700 (PDT)
Received: from jak-t480s ([2a02:908:2814:ce60:6035:a3b4:7053:43e0])
	by smtp.gmail.com with ESMTPSA id
	j133-v6sm7576908wmd.12.2018.08.29.02.43.06 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Wed, 29 Aug 2018 02:43:06 -0700 (PDT)
Date: Wed, 29 Aug 2018 11:43:04 +0200
From: Julian Andres Klode <julian.klode@canonical.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH resend] ofnet: Initialize structs in bootpath parser
Message-ID: <20180829094304.uppiy6ccgqy7d5pu@jak-t480s>
References: <20180823114617.gxwxkvqqxlpnktsh@jak-t480s>
	<20180823121256.16764-1-julian.klode@canonical.com>
	<20180829085146.waki4rxau733hfz6@mazu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180829085146.waki4rxau733hfz6@mazu>
Accept-Language: de-DE, de, en-GB, en-US, en
User-Agent: NeoMutt/20180716
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 91.189.89.112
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
X-List-Received-Date: Wed, 29 Aug 2018 09:54:46 -0000

On Wed, Aug 29, 2018 at 04:51:46PM +0800, Michael Chang wrote:
> Actually I also have a similar patch posted one month ago for the very same
> problem.
> 
> https://lists.gnu.org/archive/html/grub-devel/2018-07/msg00103.html
> 
> But as long as either way will do, I don't mind which one is going to be
> reviewed and eventually merged. :)

I need to send the one with the fixed message. The problem I see with
your approach is that some fields might still be uninitialized and maybe
used later, hence I went with the full-on zeroes everywhere approach.

> 
> On Thu, Aug 23, 2018 at 02:12:56PM +0200, Julian Andres Klode wrote:
> > Code later on checks if variables inside the struct are
> > 0 to see if they have been set, like if there were addresses
> > in the bootpath.
> > 
> > The variables were not initialized however, so the check
> > might suceed with uninitialized data, and a new interface
> > with random addresses has been added. This caused a weird
> > bug in Ubuntu, because when booting from network, we now
> > had two interfaces with the same name, and net_default_mac
> > pointed to the random one.
> > 
> > Bug-Ubuntu: https://bugs.launchpad.net/bugs/1785859
> > Signed-off-by: Julian Andres Klode <julian.klode@canonical.com>
> > ---
> >  grub-core/net/drivers/ieee1275/ofnet.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> > 
> > diff --git a/grub-core/net/drivers/ieee1275/ofnet.c b/grub-core/net/drivers/ieee1275/ofnet.c
> > index 002446be1..00abc64bb 100644
> > --- a/grub-core/net/drivers/ieee1275/ofnet.c
> > +++ b/grub-core/net/drivers/ieee1275/ofnet.c
> > @@ -153,8 +153,8 @@ grub_ieee1275_parse_bootpath (const char *devpath, char *bootpath,
> >    char *comma_char = 0;
> >    char *equal_char = 0;
> >    grub_size_t field_counter = 0;
> > -  grub_net_network_level_address_t client_addr, gateway_addr, subnet_mask;
> > -  grub_net_link_level_address_t hw_addr;
> > +  grub_net_network_level_address_t client_addr = {}, gateway_addr = {}, subnet_mask = {};
> > +  grub_net_link_level_address_t hw_addr = {};
> 
> Well. I personally don't like the idea to use empty initializer list as some
> compiler would reject it since it is not defined in ISO C standard to be useful
> to initialize "rest" of the structure to zero, if only part of the initialzer
> is provided.  The gcc accepts it but is an extenstion syntax anyway.

grub requires gcc(-style) compilers, though, and makes use of GNU C throughout
the code.

> 
> I think better to have at least one initialzer on the list, like {0} or
> similar, which is standard compliant and also more readable.

Then you have a problem if the structure layout changes, unless you use
a named initializer.

-- 
debian developer - deb.li/jak | jak-linux.org - free software dev
ubuntu core developer                              i speak de, en

