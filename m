Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KsM9I-0006GY-Jy
	for mharc-grub-devel@gnu.org; Tue, 21 Oct 2008 14:40:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KsM9H-0006GH-AE
	for grub-devel@gnu.org; Tue, 21 Oct 2008 14:40:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KsM9E-0006Fa-OV
	for grub-devel@gnu.org; Tue, 21 Oct 2008 14:40:06 -0400
Received: from [199.232.76.173] (port=33022 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KsM9E-0006FX-IB
	for grub-devel@gnu.org; Tue, 21 Oct 2008 14:40:04 -0400
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:38516
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1KsM9E-0004BB-22
	for grub-devel@gnu.org; Tue, 21 Oct 2008 14:40:04 -0400
Received: from pinux (250.61.221.87.dynamic.jazztel.es [87.221.61.250])
	by mail.pina.cat (Postfix) with ESMTP id 6917D28904CA0
	for <grub-devel@gnu.org>; Tue, 21 Oct 2008 20:40:00 +0200 (CEST)
Received: by pinux (Postfix, from userid 1000)
	id 68A711AD29; Tue, 21 Oct 2008 20:39:59 +0200 (CEST)
Date: Tue, 21 Oct 2008 20:39:59 +0200
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081021183959.GA12487@pina.cat>
References: <20080920203745.GA27562@pina.cat> <20080924103424.GK6973@thorin>
	<20080924160724.GA10087@pina.cat> <20080924163322.GA31610@thorin>
	<20080924165056.GA24548@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080924165056.GA24548@pina.cat>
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
X-List-Received-Date: Tue, 21 Oct 2008 18:40:07 -0000


Hello,

On Sep/24/2008, Carles Pina i Estany wrote:

> On Sep/24/2008, Robert Millan wrote:
> > On Wed, Sep 24, 2008 at 06:07:24PM +0200, Carles Pina i Estany wrote:
> > > 
> > > New patch is attached. I also improved some other thing.
> > > 
> > > Feedback is welcomed :-)
> > 
> > There seems to be an off-by-one problem.  Try with the attached grub.cfg.
> 
> should be fine now, sorry.

pinging... somebody has had time to check it?


-- 
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


