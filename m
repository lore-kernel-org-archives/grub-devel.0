Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJwNf-0007AW-9u
	for mharc-grub-devel@gnu.org; Thu, 25 Jun 2009 17:21:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJwNc-00079y-QA
	for grub-devel@gnu.org; Thu, 25 Jun 2009 17:21:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJwNY-00079m-2y
	for grub-devel@gnu.org; Thu, 25 Jun 2009 17:21:12 -0400
Received: from [199.232.76.173] (port=36355 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJwNX-00079j-TN
	for grub-devel@gnu.org; Thu, 25 Jun 2009 17:21:07 -0400
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:36698
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1MJwNW-00006I-Sm
	for grub-devel@gnu.org; Thu, 25 Jun 2009 17:21:07 -0400
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id A99972894568D
	for <grub-devel@gnu.org>; Thu, 25 Jun 2009 23:20:47 +0200 (CEST)
Received: by pinux (Postfix, from userid 1000)
	id 1251530E8; Thu, 25 Jun 2009 22:20:47 +0100 (BST)
Date: Thu, 25 Jun 2009 22:20:47 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090625212047.GA27921@pina.cat>
References: <20090616214709.GA31314@pina.cat>
	<d7ead6de0906170437g7472867nb28bf201160f64d4@mail.gmail.com>
	<20090618205607.GA20132@pina.cat> <20090619103747.GC19777@thorin>
	<d7ead6de0906190342n67921dffx9f98b082f73145de@mail.gmail.com>
	<20090621110757.GB27710@thorin> <20090621172236.GA23270@pina.cat>
	<20090621184230.GA21495@thorin> <1245611699.4250.19.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1245611699.4250.19.camel@mj>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Fw: gettext support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 25 Jun 2009 21:21:13 -0000


Hello,

On Jun/21/2009, Pavel Roskin wrote:

[picking up your message just to get one]

> Do we really need to localize the bootloader?  I think localization of
> the tools should be sufficient.

So, what we can do?:
a1) add i18n support to the userland scripts

b1) apply (and finish the building support) the patch to add gettext
support in Grub2 (patch is done, it needs to add the the building
support and add the gettext call to all srings -can be done gradually)

OR:

a2) add i18n support to the userland scripts

b2) change a bit Grub2 so the most public strings (initial instructions)
are variables in the grub2.cfg file, and Grub2 will get it from the file

I'm very interested to finish b1 or add support for b2. a1/a2 is the
same, I have done some tests and we needed to decide where the .mo files
will be. I will need some help for building stuff :(

IMHO: b1 looks more professional/nicer and complete than b2, that looks
like a quick-patch, no? But both has similar results.

Next 2 days I will have time to read/answer the mails but not for code.

Any option will take very long, once we have decided :-)

-- 
Carles Pina i Estany
	http://pinux.info


