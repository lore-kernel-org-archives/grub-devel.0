Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1BH0Wa-0004gp-CK
	for mharc-grub-devel@gnu.org; Fri, 23 Apr 2004 09:15:24 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1BH0WJ-0004ZF-AF
	for grub-devel@gnu.org; Fri, 23 Apr 2004 09:15:07 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1BH0Vg-00046i-A7
	for grub-devel@gnu.org; Fri, 23 Apr 2004 09:15:00 -0400
Received: from [80.190.231.112] (helo=khepri.openbios.org)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.30) id 1BH0HQ-0007xb-Dg
	for grub-devel@gnu.org; Fri, 23 Apr 2004 08:59:44 -0400
Received: from stepan by khepri.openbios.org with local (Exim 4.22)
	id 1BH0J8-00056V-G2
	for grub-devel@gnu.org; Fri, 23 Apr 2004 15:01:30 +0200
Date: Fri, 23 Apr 2004 15:01:30 +0200
From: Stefan Reinauer <stepan@openbios.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040423130130.GB18733@openbios.org>
References: <20040423034250.GA9407@cefala.org>
	<200404231342.10697.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200404231342.10697.okuji@enbug.org>
X-Operating-System: Linux 2.6.4-8-smp on an x86_64
User-Agent: Mutt/1.5.5.1i
X-Duff: Orig. Duff, Duff Lite, Duff Dry, Duff Dark,
	Raspberry Duff, Lady Duff, Red Duff, Tartar Control Duff, (Düff)
Subject: Re: creating a new driver
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 23 Apr 2004 13:15:10 -0000

* Yoshinori K. Okuji <okuji@enbug.org> [040423 13:42]:
> On Friday 23 April 2004 05:42, nwerneck@cefala.org wrote:
> > If I adapt a Linux driver for an ethernet card to Etherboot?s
> > specifications, how easy is it to make it work with GRUB?  I have 8
> > machines with ASUS a7n8x-e mainboards, and I?m willing to try the
> > challange...
> 
> GRUB 2 does not have network support yet, so I'm sure that it would be 
> hard work.

Has there been any discussion with the development folks of other bootloaders?
It'd sure enough make sense to coordinate such things with etherboot
and/or filo to prevent duplicate work being done.

I've been reusing the grub filesystem drivers in OpenBIOS and I was
really happy that it was so easy to get a vfs together to include those
without changes.

I've started cleaning them up to be both 64bit and big-endian clean, but
there's some places left that need further fixing. If grub2 aims at
being more than an x86-only project, it would make sense to include
these fixes in grub2 as well. Also the grub filesystem driver interface 
could use some cleanup to make it even simpler. Really rewriting things
from scratch would be overkill though..

   Regards,
     Stefan




