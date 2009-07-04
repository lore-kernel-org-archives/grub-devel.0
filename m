Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MNBkE-0005cF-PX
	for mharc-grub-devel@gnu.org; Sat, 04 Jul 2009 16:21:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MNBkD-0005cA-Bk
	for grub-devel@gnu.org; Sat, 04 Jul 2009 16:21:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MNBk8-0005aC-Tr
	for grub-devel@gnu.org; Sat, 04 Jul 2009 16:21:56 -0400
Received: from [199.232.76.173] (port=59398 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MNBk8-0005Zp-Ou
	for grub-devel@gnu.org; Sat, 04 Jul 2009 16:21:52 -0400
Received: from c60.cesmail.net ([216.154.195.49]:19858)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MNBk8-0008RO-8C
	for grub-devel@gnu.org; Sat, 04 Jul 2009 16:21:52 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 04 Jul 2009 16:21:52 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 92B0934C6A
	for <grub-devel@gnu.org>; Sat,  4 Jul 2009 16:29:45 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090704201109.GC27480@thorin>
References: <20090629131902.GA11839@thorin> <1246461295.15757.4.camel@mj>
	<20090704201109.GC27480@thorin>
Content-Type: text/plain
Date: Sat, 04 Jul 2009 16:21:48 -0400
Message-Id: <1246738908.28782.3.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.3 (2.26.3-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] get rid of util/$(target_cpu)/$(platform)/misc.c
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
X-List-Received-Date: Sat, 04 Jul 2009 20:21:57 -0000

On Sat, 2009-07-04 at 22:11 +0200, Robert Millan wrote:
> On Wed, Jul 01, 2009 at 11:14:55AM -0400, Pavel Roskin wrote:
> > On Mon, 2009-06-29 at 15:19 +0200, Robert Millan wrote:
> > > This patch gets rid of util/$(target_cpu)/$(platform)/misc.c by integrating
> > > them into util/misc.c.
> > > 
> > > It paves the way for unification of grub-emu.
> > 
> > The patch breaks compilation of any utilities other than grub-emu due to
> > undefined main_env :-(
> 
> I can't reproduce this.  In which port did you find it?

Actually, I applied that patch already.  It was happening on i386-pc.
The code moved from util/$(target_cpu)/$(platform)/misc.c belongs to
grub-emu only.

-- 
Regards,
Pavel Roskin


