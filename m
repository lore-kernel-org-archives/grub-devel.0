Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdSx5-0001kg-AZ
	for mharc-grub-devel@gnu.org; Tue, 18 Aug 2009 13:58:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdSx2-0001h2-Jf
	for grub-devel@gnu.org; Tue, 18 Aug 2009 13:58:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdSwy-0001Zd-6c
	for grub-devel@gnu.org; Tue, 18 Aug 2009 13:58:28 -0400
Received: from [199.232.76.173] (port=39313 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdSwx-0001ZJ-Sq
	for grub-devel@gnu.org; Tue, 18 Aug 2009 13:58:23 -0400
Received: from c60.cesmail.net ([216.154.195.49]:33521)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MdSwx-0007bE-BI
	for grub-devel@gnu.org; Tue, 18 Aug 2009 13:58:23 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 18 Aug 2009 13:58:22 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id D92AF34C6A
	for <grub-devel@gnu.org>; Tue, 18 Aug 2009 14:12:52 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1250232280.3572.0.camel@fz.local>
References: <1244022215.3429.17.camel@fz.local>
	<1244062540.20653.11.camel@mj> <1244067102.3407.51.camel@fz.local>
	<1244579094.3477.18.camel@fz.local>
	<20090611210904.xhw8ky4io0sck8cw-cebfxv@webmail.spamcop.net>
	<1250232280.3572.0.camel@fz.local>
Content-Type: text/plain
Date: Tue, 18 Aug 2009 13:58:19 -0400
Message-Id: <1250618299.3810.17.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.3 (2.26.3-1.fc11) 
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Tue, 18 Aug 2009 17:58:29 -0000

On Fri, 2009-08-14 at 08:44 +0200, Felix Zielcke wrote:
> Am Donnerstag, den 11.06.2009, 21:09 -0400 schrieb Pavel Roskin:
> > Quoting Felix Zielcke <fzielcke@z-51.de>:
> > 
> > >> So you would prefer something like the attached patch?
> > >> Though then we'll need to tell people to explicit enable gfxterm.
> > >
> > > Pavel? Seems like you missed my mail.
> > 
> > No, it's still in my INBOX.  The patch looks reasonable, but I didn't  
> > have a chance to test it yet.
> > 
> 
> So what do we do know with this?
> If we're going to make gfxterm not the default then I think it would be
> good to have this changed before 1.97 is released.

You are right.

I have applied your patch, as there were no objections.  Sorry that it
took so long.

-- 
Regards,
Pavel Roskin


