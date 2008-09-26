Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KjCI0-00086R-CG
	for mharc-grub-devel@gnu.org; Fri, 26 Sep 2008 08:19:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KjCHz-000867-DG
	for grub-devel@gnu.org; Fri, 26 Sep 2008 08:19:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KjCHx-00085F-Gz
	for grub-devel@gnu.org; Fri, 26 Sep 2008 08:19:15 -0400
Received: from [199.232.76.173] (port=49384 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KjCHx-000859-9X
	for grub-devel@gnu.org; Fri, 26 Sep 2008 08:19:13 -0400
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:32792
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1KjCHx-00085t-Ec
	for grub-devel@gnu.org; Fri, 26 Sep 2008 08:19:13 -0400
Received: from pinux (60.61.221.87.dynamic.jazztel.es [87.221.61.60])
	by mail.pina.cat (Postfix) with ESMTP id 2890228904CA0
	for <grub-devel@gnu.org>; Fri, 26 Sep 2008 14:19:11 +0200 (CEST)
Received: by pinux (Postfix, from userid 1000)
	id B0CC9344E; Fri, 26 Sep 2008 14:19:09 +0200 (CEST)
Date: Fri, 26 Sep 2008 14:19:09 +0200
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080926121909.GB9530@pina.cat>
References: <20080926081627.GA8732@pina.cat> <20080926083411.GA8845@pina.cat>
	<1222427611.4210.1.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1222427611.4210.1.camel@fz.local>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: localization of Grub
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
X-List-Received-Date: Fri, 26 Sep 2008 12:19:15 -0000


Hi,

On Sep/26/2008, Felix Zielcke wrote:
> Am Freitag, den 26.09.2008, 10:34 +0200 schrieb Carles Pina i Estany:
> > Hello,
> > 
> > On Sep/26/2008, Carles Pina i Estany wrote:
> > 
> > > I just was wondering: what are your thoughts about localization and
> > > Grub?
> > 
> > Just to clarify: translate user strings, mainly in the booting screen
> > (or make mainly all streams part of a theme, etc. etc.)
> > 
> > > We don't have nothing because it's a decision (I would undertand) or we
> 
> For this wish we have a Debian bugreport, which is even over 9 years
> old.
> 
> http://bugs.debian.org/33723
> 
> This is wanted but nobody did work on this yet afaik.
> It would be good if there would be multiple keyboard layouts too I
> think.

I think that different keyboard layouts it's even more important than
different languages...

Do we have any plan? Maybe I will take a look (but during 20 days in
october I will not have lot of time :-( so not sure if I will do it
after October or not, I will see...)

Any suggestion for the implementation? How user would change the
keyboard layout? Or maybe at beginning some setting (variable) at
grub.cfg?

-- 
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


