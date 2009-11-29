Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NEt6K-0002Oq-Ts
	for mharc-grub-devel@gnu.org; Sun, 29 Nov 2009 18:22:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NEt6I-0002N3-Qg
	for grub-devel@gnu.org; Sun, 29 Nov 2009 18:22:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NEt6D-0002JG-HD
	for grub-devel@gnu.org; Sun, 29 Nov 2009 18:22:41 -0500
Received: from [199.232.76.173] (port=36610 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NEt6D-0002JD-Bv
	for grub-devel@gnu.org; Sun, 29 Nov 2009 18:22:37 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:41791
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NEt6D-0006Jx-13
	for grub-devel@gnu.org; Sun, 29 Nov 2009 18:22:37 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id C0318288F30C3
	for <grub-devel@gnu.org>; Mon, 30 Nov 2009 00:22:35 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 3ABC2D52D; Sun, 29 Nov 2009 23:22:43 +0000 (GMT)
Date: Sun, 29 Nov 2009 23:22:43 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091129232243.GA29271@pina.cat>
References: <20091128111409.GA17183@pina.cat> <20091128190709.GC25683@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091128190709.GC25683@thorin>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: new function: grub_printfnl
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 29 Nov 2009 23:22:43 -0000


Hello,

On Nov/28/2009, Robert Millan wrote:
> On Sat, Nov 28, 2009 at 11:14:09AM +0000, Carles Pina i Estany wrote:
> > 
> > Hello,
> > 
> > Gettextizzing files I have a very common situation:
> > grub_printf ("Bla bla bla\n");
> > 
> > That I have to change to:
> > grub_printf (_("Bla bla bla"));
> > grub_putchar ('\n');
> 
> Uhm I wonder what's the common approach to this.  Maybe Jordi or
> someone else can tell?

I think that in util/mkisofs there is the same problem for lot of
strings (just checking grub.pot)

Have you thought some solution as well?

-- 
Carles Pina i Estany
	http://pinux.info


