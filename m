Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KsPPf-0007vM-02
	for mharc-grub-devel@gnu.org; Tue, 21 Oct 2008 18:09:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KsPPd-0007uc-47
	for grub-devel@gnu.org; Tue, 21 Oct 2008 18:09:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KsPPc-0007uQ-HM
	for grub-devel@gnu.org; Tue, 21 Oct 2008 18:09:12 -0400
Received: from [199.232.76.173] (port=52718 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KsPPc-0007uM-Cq
	for grub-devel@gnu.org; Tue, 21 Oct 2008 18:09:12 -0400
Received: from c60.cesmail.net ([216.154.195.49]:21546)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KsPPb-00069w-J3
	for grub-devel@gnu.org; Tue, 21 Oct 2008 18:09:11 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 21 Oct 2008 18:09:08 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 9577A618FDE
	for <grub-devel@gnu.org>; Tue, 21 Oct 2008 18:09:08 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20081021183959.GA12487@pina.cat>
References: <20080920203745.GA27562@pina.cat> <20080924103424.GK6973@thorin>
	<20080924160724.GA10087@pina.cat> <20080924163322.GA31610@thorin>
	<20080924165056.GA24548@pina.cat>  <20081021183959.GA12487@pina.cat>
Content-Type: text/plain
Date: Tue, 21 Oct 2008 18:09:07 -0400
Message-Id: <1224626947.3267.21.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Tue, 21 Oct 2008 22:09:13 -0000

On Tue, 2008-10-21 at 20:39 +0200, Carles Pina i Estany wrote:
> Hello,
> 
> On Sep/24/2008, Carles Pina i Estany wrote:
> 
> > On Sep/24/2008, Robert Millan wrote:
> > > On Wed, Sep 24, 2008 at 06:07:24PM +0200, Carles Pina i Estany wrote:
> > > > 
> > > > New patch is attached. I also improved some other thing.
> > > > 
> > > > Feedback is welcomed :-)
> > > 
> > > There seems to be an off-by-one problem.  Try with the attached grub.cfg.
> > 
> > should be fine now, sorry.
> 
> pinging... somebody has had time to check it?

I can commit it if there are no objections and my testing finds no
problems.

-- 
Regards,
Pavel Roskin


