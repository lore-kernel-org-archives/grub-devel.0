Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fso5g-0001Zp-9z
	for mharc-grub-devel@gnu.org; Thu, 23 Aug 2018 07:47:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39051)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julian.klode@canonical.com>) id 1fso5e-0001Zi-F0
	for grub-devel@gnu.org; Thu, 23 Aug 2018 07:47:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julian.klode@canonical.com>) id 1fso5a-0005LD-UC
	for grub-devel@gnu.org; Thu, 23 Aug 2018 07:47:50 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:36321)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <julian.klode@canonical.com>)
	id 1fso5a-0005Jd-ND
	for grub-devel@gnu.org; Thu, 23 Aug 2018 07:47:46 -0400
Received: from mail-wr1-f72.google.com ([209.85.221.72])
	by youngberry.canonical.com with esmtps
	(TLS1.0:RSA_AES_128_CBC_SHA1:16) (Exim 4.76)
	(envelope-from <julian.klode@canonical.com>) id 1fso5Z-0004dn-2B
	for grub-devel@gnu.org; Thu, 23 Aug 2018 11:47:45 +0000
Received: by mail-wr1-f72.google.com with SMTP id z77-v6so4597974wrb.20
	for <grub-devel@gnu.org>; Thu, 23 Aug 2018 04:47:45 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:subject:message-id:mime-version
	:content-disposition:accept-language:user-agent;
	bh=HrkUW/PW+fmtNo7qR7W6e1WdA2SbysoulsUV7DgnVsE=;
	b=Rf3cFI3NbyoO2fgFZXFHqzsEBUg98GtGSEpx1Rp+BeKO+sOdDNajhgDZA8Z+7Vj0+p
	kKHGvdpk/GWlPjXrrOFR36bB5bUhxEj+D5U4t9Uaiej2hyz5LxUzm9k8nSvyn9XNBQvr
	o72BqUTsRDO8numEAKYmFjFmvqkdyiD3CVhH7N8eWI5lE7ELikuCOPm2xAPhwieXcGb4
	XHoiJUMopysus+6XhD6nP4jk+hizBCVcf2Fzc/kpyj/fx7tyyaszSs0E9jqUPZ5YF/JO
	Y+6qRxxP58VIXSjkuWq5bODxU1m3RNrGKEsgjEORR8PGVXXWVCDPEzIDWCZ0NefrAa8W
	FkoQ==
X-Gm-Message-State: APzg51DnFqy1qxX/XpTwxjmMbApd/JaNp0c4yHFzMAcjCq5gdkMmPrJL
	eUsaiqFhyUJKlNBv4pQsFGH/UCbXNQM/kPm9OvU91sY4kcyng+Iyl9jPbeeBisvwPzEbPCeiQ1O
	YLCt40BywwnN3sLXGDF2UXaAwmWU4
X-Received: by 2002:adf:eaca:: with SMTP id
	o10-v6mr5608002wrn.98.1535024864600; 
	Thu, 23 Aug 2018 04:47:44 -0700 (PDT)
X-Google-Smtp-Source: ANB0VdYqBLRIrgBQR2+IQ3Cy0gT3FNzprK9PbnBhpbSBi7k7l0SDvaSKzqMuVE88nLG10TePwZVGrQ==
X-Received: by 2002:adf:eaca:: with SMTP id
	o10-v6mr5607992wrn.98.1535024864348; 
	Thu, 23 Aug 2018 04:47:44 -0700 (PDT)
Received: from jak-t480s
	(HSI-KBW-095-208-058-169.hsi5.kabel-badenwuerttemberg.de.
	[95.208.58.169]) by smtp.gmail.com with ESMTPSA id
	75-v6sm6560789wml.21.2018.08.23.04.47.43 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Thu, 23 Aug 2018 04:47:43 -0700 (PDT)
Date: Thu, 23 Aug 2018 13:46:17 +0200
From: Julian Andres Klode <julian.klode@canonical.com>
To: grub-devel@gnu.org
Subject: [PATCH] ofnet: Initialize structs in bootpath parser
Message-ID: <20180823114617.gxwxkvqqxlpnktsh@jak-t480s>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
X-List-Received-Date: Thu, 23 Aug 2018 11:47:51 -0000

Code later on checks if variables inside the struct are
0 to see if they have been set, like if there were addresses
in the bootpath.

The variables were not initialized however, so the check
might suceed with uninitialized data, and a new interface
with random addresses has been added. This caused a weird
bug in Ubuntu, because when booting from network, we now
had two interfaces with the same name, and net_default_mac
pointed to the random one.

Bug-Ubuntu: https://bugs.launchpad.net/bugs/1785859
---
 grub-core/net/drivers/ieee1275/ofnet.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/net/drivers/ieee1275/ofnet.c b/grub-core/net/drivers/ieee1275/ofnet.c
index 002446be1..00abc64bb 100644
--- a/grub-core/net/drivers/ieee1275/ofnet.c
+++ b/grub-core/net/drivers/ieee1275/ofnet.c
@@ -153,8 +153,8 @@ grub_ieee1275_parse_bootpath (const char *devpath, char *bootpath,
   char *comma_char = 0;
   char *equal_char = 0;
   grub_size_t field_counter = 0;
-  grub_net_network_level_address_t client_addr, gateway_addr, subnet_mask;
-  grub_net_link_level_address_t hw_addr;
+  grub_net_network_level_address_t client_addr = {}, gateway_addr = {}, subnet_mask = {};
+  grub_net_link_level_address_t hw_addr = {};
   grub_net_interface_flags_t flags = 0;
   struct grub_net_network_level_interface *inter = NULL;
   grub_uint16_t vlantag = 0;
-- 
2.17.1


-- 
debian developer - deb.li/jak | jak-linux.org - free software dev
ubuntu core developer                              i speak de, en

