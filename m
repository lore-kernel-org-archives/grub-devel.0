Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ONVwf-00047C-Iy
	for mharc-grub-devel@gnu.org; Sat, 12 Jun 2010 15:00:41 -0400
Received: from [140.186.70.92] (port=38762 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ONVwW-0002p2-HQ
	for grub-devel@gnu.org; Sat, 12 Jun 2010 15:00:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1ONVvy-0000IS-R6
	for grub-devel@gnu.org; Sat, 12 Jun 2010 15:00:00 -0400
Received: from smtp-out4.iol.cz ([194.228.2.92]:42169)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1ONVvy-0000I2-HU
	for grub-devel@gnu.org; Sat, 12 Jun 2010 14:59:58 -0400
Received: from antivir6.iol.cz (unknown [192.168.30.215])
	by smtp-out4.iol.cz (Postfix) with ESMTP id 6DE6ECE4153
	for <grub-devel@gnu.org>; Sat, 12 Jun 2010 18:59:56 +0000 (UTC)
Received: from localhost (antivir6.iol.cz [127.0.0.1])
	by antivir6.iol.cz (Postfix) with ESMTP id 5A0FF720057
	for <grub-devel@gnu.org>; Sat, 12 Jun 2010 20:59:56 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir6.iol.cz ([127.0.0.1])
	by localhost (antivir6.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id AdeDvbtzbnuE for <grub-devel@gnu.org>;
	Sat, 12 Jun 2010 20:59:56 +0200 (CEST)
Received: from port2.iol.cz (unknown [192.168.30.92])
	by antivir6.iol.cz (Postfix) with ESMTP id 377C2720055
	for <grub-devel@gnu.org>; Sat, 12 Jun 2010 20:59:56 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AsUDANJ1E0xVRnXk/2dsb2JhbAAHhBfZV4UaBA
Received: from 228.117.broadband3.iol.cz (HELO [192.168.6.160])
	([85.70.117.228])
	by port2.iol.cz with ESMTP; 12 Jun 2010 20:59:56 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <1276362326.27490.75.camel@pracovna>
References: <1268605383.2839.26.camel@homenes1> <4BB657BB.60801@gmail.com>
	<1270669741.2732.129.camel@homenes1> <4BBCED68.3080900@gmail.com>
	<1270762038.2730.37.camel@homenes1> <4BC892C3.3090507@gmail.com>
	<1271794445.4221.93.camel@pracovna>	<1274485618.18038.56.camel@pracovna>
	<4BF86523.4090509@gmail.com> <1274610426.5231.67.camel@pracovna>
	<4BF93F58.3080307@gmail.com> <1274634978.6742.13.camel@pracovna>
	<4BF9839A.2030704@gmail.com> <1274813892.18826.36.camel@pracovna>
	<1275238274.6704.21.camel@pracovna> <4C02E60A.3060407@gmail.com>
	<4C03AA29.2020807@gmail.com> <1275342853.4170.133.camel@pracovna>
	<4C0451C4.90409@gmail.com> <1275426853.4968.64.camel@pracovna>
	<4C05A579.7080106@gmail.com> <4C05C9AB.4010209@gmail.com>
	<1275507597.4401.71.camel@pracovna>  <4C06BB8D.3040300@gmail.com>
	<1276362326.27490.75.camel@pracovna>
Content-Type: text/plain
Date: Sat, 12 Jun 2010 20:59:49 +0200
Message-Id: <1276369189.4935.5.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: [RFT] Re: [Patch] [bug #26237] multiple problems with usb
	devices - faster OHCI
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 12 Jun 2010 19:00:40 -0000

Hi,

I am sorry, there is small mistake inside ohci.c - I forgot delete
testing code in lines 442-443 in ohci.c, code

442 /* Test - remove it !!! */
443 o->bad_OHCI = 1;

should be removed !
(Code is functional also with this mistake but in "emergency" mode,
o->bad_OHCI == TRUE enables workarounds for broken OHCI reported by
Vladimir.)

Best regards
Ales


