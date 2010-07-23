Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OcQIr-0003SX-8y
	for mharc-grub-devel@gnu.org; Fri, 23 Jul 2010 18:01:13 -0400
Received: from [140.186.70.92] (port=36401 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OcQIn-0003RH-25
	for grub-devel@gnu.org; Fri, 23 Jul 2010 18:01:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <carles@pina.cat>) id 1OcQIl-0003fp-M4
	for grub-devel@gnu.org; Fri, 23 Jul 2010 18:01:08 -0400
Received: from relay2-d.mail.gandi.net ([217.70.183.194]:37261
	helo=mrelay2-d.mgt.gandi.net) by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <carles@pina.cat>) id 1OcQIl-0003fV-I3
	for grub-devel@gnu.org; Fri, 23 Jul 2010 18:01:07 -0400
X-Originating-IP: 217.70.178.42
Received: from mfilter2-d.gandi.net (mfilter2-d.gandi.net [217.70.178.42])
	by mrelay2-d.mgt.gandi.net (Postfix) with ESMTP id 073DE225142
	for <grub-devel@gnu.org>; Sat, 24 Jul 2010 00:01:04 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at mfilter2-d.gandi.net
Received: from mrelay2-d.mgt.gandi.net ([217.70.183.194])
	by mfilter2-d.gandi.net (mfilter2-d.gandi.net [217.70.178.42])
	(amavisd-new, port 10024)
	with ESMTP id IfJo5vlOIxmi for <grub-devel@gnu.org>;
	Sat, 24 Jul 2010 00:01:00 +0200 (CEST)
X-Originating-IP: 80.32.81.197
Received: from mail.pina.cat (197.Red-80-32-81.staticIP.rima-tde.net
	[80.32.81.197]) (Authenticated sender: pina@pina.cat)
	by mrelay2-d.mgt.gandi.net (Postfix) with ESMTPSA id 7F84C225141
	for <grub-devel@gnu.org>; Sat, 24 Jul 2010 00:01:00 +0200 (CEST)
Received: from pinux (cpc2-hari6-0-0-cust86.hari.cable.virginmedia.com
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTPA id 76DD9288F2F5A
	for <grub-devel@gnu.org>; Sat, 24 Jul 2010 00:00:59 +0200 (CEST)
Received: from pinux (localhost.localdomain [127.0.0.1])
	by pinux (Postfix) with ESMTP id A4C84894F9B
	for <grub-devel@gnu.org>; Fri, 23 Jul 2010 23:00:58 +0100 (BST)
Received: by pinux (Postfix, from userid 1000)
	id 8990C894F9A; Fri, 23 Jul 2010 22:59:58 +0100 (BST)
Date: Fri, 23 Jul 2010 22:59:58 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20100723215958.GA12105@pina.cat>
References: <20100723215344.GA11614@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100723215344.GA11614@pina.cat>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: gnulib argp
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
X-List-Received-Date: Fri, 23 Jul 2010 22:01:10 -0000


Hello,

Some time ago we talked about importing argp (to make it easier to add
gettext support for the --help strings):

http://lists.gnu.org/archive/html/grub-devel/2010-03/msg00100.html

I see that Vladimir imported gnulib argp module in revno 2282, so should
be ready to use in Grub.

Colin showed an example:
http://lists.gnu.org/archive/html/grub-devel/2010-03/msg00109.html

http://bazaar.launchpad.net/~cjwatson/man-db/trunk/annotate/head%3A/src/lexgrog_test.c

Any other thoughts about that? I can implement it in some Grub utility
to see how it goes. Actually I thought that Vladimir did but I cannot
find it.

Cheers,

-- 
Carles Pina i Estany
	http://pinux.info

