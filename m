Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KwFoc-0000AE-PC
	for mharc-grub-devel@gnu.org; Sat, 01 Nov 2008 08:42:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KwFob-0000A4-9B
	for grub-devel@gnu.org; Sat, 01 Nov 2008 08:42:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KwFoa-00009S-5t
	for grub-devel@gnu.org; Sat, 01 Nov 2008 08:42:52 -0400
Received: from [199.232.76.173] (port=46974 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KwFoa-00009O-42
	for grub-devel@gnu.org; Sat, 01 Nov 2008 08:42:52 -0400
Received: from aybabtu.com ([69.60.117.155]:36271)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KwFoZ-00079L-OS
	for grub-devel@gnu.org; Sat, 01 Nov 2008 08:42:52 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KwFoN-0006yN-HX
	for grub-devel@gnu.org; Sat, 01 Nov 2008 13:42:40 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KwFoF-0006CO-OZ
	for grub-devel@gnu.org; Sat, 01 Nov 2008 13:42:31 +0100
Date: Sat, 1 Nov 2008 13:42:31 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081101124231.GA14721@thorin>
References: <20080920203745.GA27562@pina.cat> <20080924103424.GK6973@thorin>
	<20080924160724.GA10087@pina.cat> <20080924163322.GA31610@thorin>
	<20080924165056.GA24548@pina.cat>
	<20081021183959.GA12487@pina.cat> <1224626947.3267.21.camel@dv>
	<20081025190227.GB4743@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20081025190227.GB4743@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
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
X-List-Received-Date: Sat, 01 Nov 2008 12:42:53 -0000

On Sat, Oct 25, 2008 at 09:02:27PM +0200, Carles Pina i Estany wrote:
> 
> Hi,
> 
> On Oct/21/2008, Pavel Roskin wrote:
> > On Tue, 2008-10-21 at 20:39 +0200, Carles Pina i Estany wrote:
> > > Hello,
> > > 
> > > On Sep/24/2008, Carles Pina i Estany wrote:
> > > 
> > > > On Sep/24/2008, Robert Millan wrote:
> > > > > On Wed, Sep 24, 2008 at 06:07:24PM +0200, Carles Pina i Estany wrote:
> > > > > > 
> > > > > > New patch is attached. I also improved some other thing.
> > > > > > 
> > > > > > Feedback is welcomed :-)
> > > > > 
> > > > > There seems to be an off-by-one problem.  Try with the attached grub.cfg.
> > > > 
> > > > should be fine now, sorry.
> > > 
> > > pinging... somebody has had time to check it?
> > 
> > I can commit it if there are no objections and my testing finds no
> > problems.
> 
> I don't think that will be objections, we talked about it some time ago.
> 
> I did some testing and Robert did some too (I think), if you test it and
> you find some problems report it to me, I will fix and we can commit
> soon or later.

Hi,

Sorry for the delay, I checked this in.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


