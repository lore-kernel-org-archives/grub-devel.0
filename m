Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KtoPN-0005e6-G9
	for mharc-grub-devel@gnu.org; Sat, 25 Oct 2008 15:02:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KtoPL-0005cD-Nh
	for grub-devel@gnu.org; Sat, 25 Oct 2008 15:02:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KtoPF-0005WF-Tf
	for grub-devel@gnu.org; Sat, 25 Oct 2008 15:02:43 -0400
Received: from [199.232.76.173] (port=37181 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KtoPF-0005Vy-P3
	for grub-devel@gnu.org; Sat, 25 Oct 2008 15:02:37 -0400
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:50019
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1KtoPF-0002jA-4H
	for grub-devel@gnu.org; Sat, 25 Oct 2008 15:02:37 -0400
Received: from pinux (unknown [192.168.0.67])
	by mail.pina.cat (Postfix) with ESMTP id B74752890653C
	for <grub-devel@gnu.org>; Sat, 25 Oct 2008 21:02:29 +0200 (CEST)
Received: by pinux (Postfix, from userid 1000)
	id 72B0631DC; Sat, 25 Oct 2008 21:02:27 +0200 (CEST)
Date: Sat, 25 Oct 2008 21:02:27 +0200
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081025190227.GB4743@pina.cat>
References: <20080920203745.GA27562@pina.cat> <20080924103424.GK6973@thorin>
	<20080924160724.GA10087@pina.cat> <20080924163322.GA31610@thorin>
	<20080924165056.GA24548@pina.cat>
	<20081021183959.GA12487@pina.cat> <1224626947.3267.21.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1224626947.3267.21.camel@dv>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Menu control for NPAGE and PPAGE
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
X-List-Received-Date: Sat, 25 Oct 2008 19:02:44 -0000


Hi,

On Oct/21/2008, Pavel Roskin wrote:
> On Tue, 2008-10-21 at 20:39 +0200, Carles Pina i Estany wrote:
> > Hello,
> > 
> > On Sep/24/2008, Carles Pina i Estany wrote:
> > 
> > > On Sep/24/2008, Robert Millan wrote:
> > > > On Wed, Sep 24, 2008 at 06:07:24PM +0200, Carles Pina i Estany wrote:
> > > > > 
> > > > > New patch is attached. I also improved some other thing.
> > > > > 
> > > > > Feedback is welcomed :-)
> > > > 
> > > > There seems to be an off-by-one problem.  Try with the attached grub.cfg.
> > > 
> > > should be fine now, sorry.
> > 
> > pinging... somebody has had time to check it?
> 
> I can commit it if there are no objections and my testing finds no
> problems.

I don't think that will be objections, we talked about it some time ago.

I did some testing and Robert did some too (I think), if you test it and
you find some problems report it to me, I will fix and we can commit
soon or later.

Thanks,

-- 
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


