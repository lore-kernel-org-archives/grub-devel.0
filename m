Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIVa3-0002fo-7k
	for mharc-grub-devel@gnu.org; Sun, 21 Jun 2009 18:32:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIVa0-0002eZ-R6
	for grub-devel@gnu.org; Sun, 21 Jun 2009 18:32:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIVZw-0002bu-B1
	for grub-devel@gnu.org; Sun, 21 Jun 2009 18:32:04 -0400
Received: from [199.232.76.173] (port=48676 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIVZw-0002bX-1g
	for grub-devel@gnu.org; Sun, 21 Jun 2009 18:32:00 -0400
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:44245
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1MIVZv-0001vL-Fi
	for grub-devel@gnu.org; Sun, 21 Jun 2009 18:31:59 -0400
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id 9448028904CA1
	for <grub-devel@gnu.org>; Mon, 22 Jun 2009 00:31:58 +0200 (CEST)
Received: by pinux (Postfix, from userid 1000)
	id E0B6824890; Sun, 21 Jun 2009 23:31:57 +0100 (BST)
Date: Sun, 21 Jun 2009 23:31:57 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090621223157.GA32496@pina.cat>
References: <20090619103747.GC19777@thorin>
	<d7ead6de0906190342n67921dffx9f98b082f73145de@mail.gmail.com>
	<20090621110757.GB27710@thorin> <20090621172236.GA23270@pina.cat>
	<20090621184230.GA21495@thorin> <1245611699.4250.19.camel@mj>
	<20090621210914.GB30440@pina.cat> <20090621211808.GA26117@thorin>
	<20090621212855.GA31110@pina.cat>
	<d7ead6de0906211503s5902d0c0o26dac422cab6d31e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0906211503s5902d0c0o26dac422cab6d31e@mail.gmail.com>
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
X-List-Received-Date: Sun, 21 Jun 2009 22:32:05 -0000


Hi,

On Jun/22/2009, Vladimir 'phcoder' Serbinenko wrote:
> On Sun, Jun 21, 2009 at 11:28 PM, Carles Pina i Estany <carles@pina.cat>wrote:
> 
> >
> > Hi,
> >
> > On Jun/21/2009, Robert Millan wrote:
> >
> > > Sounds like an interesting option.  It's a pity you already spent the
> > effort
> > > on implementing gettext in grub side, though :-(
> >
> > Yes it's pity, but I will not force to use what I implemented if now we
> > think something better. So we can discuss that I will not get upset for
> > it.
> >
> Actually I think it would be a good move to provide translations of e.g.
> error strings, output and help texts even if I personally will never use
> this feature. In other words I would translate the same parts as are
> translated in a typical linux counterparts. But I would like to discuss
> other possibilities as well.

same feelings here

Robert, I think that Ubuntu people was interested to translate Grub. Do
they want to translate only the frontcover or all messages? (for
example, to do something as easy as adding init=/bin/bash in one
operating system entry, that users may have to do even if Grub is
working...)

The patch to translate Grub (booting time) is not very big and should
not add problems in terms of Grub mantainability (when it's done). 

Regards,

-- 
Carles Pina i Estany
	http://pinux.info


