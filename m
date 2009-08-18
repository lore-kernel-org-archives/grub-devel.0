Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdT8B-0006eM-BA
	for mharc-grub-devel@gnu.org; Tue, 18 Aug 2009 14:09:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdT89-0006dU-Ed
	for grub-devel@gnu.org; Tue, 18 Aug 2009 14:09:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdT84-0006aZ-Tw
	for grub-devel@gnu.org; Tue, 18 Aug 2009 14:09:57 -0400
Received: from [199.232.76.173] (port=38177 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdT84-0006aQ-Ij
	for grub-devel@gnu.org; Tue, 18 Aug 2009 14:09:52 -0400
Received: from moutng.kundenserver.de ([212.227.126.186]:60916)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MdT83-00015q-Qr
	for grub-devel@gnu.org; Tue, 18 Aug 2009 14:09:52 -0400
Received: from [85.180.1.212] (e180001212.adsl.alicedsl.de [85.180.1.212])
	by mrelayeu.kundenserver.de (node=mreu0) with ESMTP (Nemesis)
	id 0MKuxg-1MdT82401y-000QmR; Tue, 18 Aug 2009 20:09:51 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1250618299.3810.17.camel@mj>
References: <1244022215.3429.17.camel@fz.local>
	<1244062540.20653.11.camel@mj> <1244067102.3407.51.camel@fz.local>
	<1244579094.3477.18.camel@fz.local>
	<20090611210904.xhw8ky4io0sck8cw-cebfxv@webmail.spamcop.net>
	<1250232280.3572.0.camel@fz.local>  <1250618299.3810.17.camel@mj>
Content-Type: text/plain
Date: Tue, 18 Aug 2009 20:09:50 +0200
Message-Id: <1250618990.3601.1.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.90 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19BGjBfknO6JC3wkbV0rJesqi7kcm1d0813stO
	wJF/VYTBj2L8kiEXX6DT7rjkqhI6S0uGbkDtAHSbbzydHdJDAY
	1dO9YQxHlzDbaoQLtwEBQ==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-mkconfig fails on every non i386-pc because of gfxterm/vbe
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
X-List-Received-Date: Tue, 18 Aug 2009 18:09:57 -0000

Am Dienstag, den 18.08.2009, 13:58 -0400 schrieb Pavel Roskin:
> On Fri, 2009-08-14 at 08:44 +0200, Felix Zielcke wrote:
> > Am Donnerstag, den 11.06.2009, 21:09 -0400 schrieb Pavel Roskin:
> > > Quoting Felix Zielcke <fzielcke@z-51.de>:
> > > 
> > > >> So you would prefer something like the attached patch?
> > > >> Though then we'll need to tell people to explicit enable gfxterm.
> > > >
> > > > Pavel? Seems like you missed my mail.
> > > 
> > > No, it's still in my INBOX.  The patch looks reasonable, but I didn't  
> > > have a chance to test it yet.
> > > 
> > 
> > So what do we do know with this?
> > If we're going to make gfxterm not the default then I think it would be
> > good to have this changed before 1.97 is released.
> 
> You are right.
> 
> I have applied your patch, as there were no objections.  Sorry that it
> took so long.
> 

No problem. Thanks for directly commiting it.
Now I only need to talk with Robert how we deal with this change in
Debian now, so we don't get many complaints :)



