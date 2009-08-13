Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mbhe8-0004BL-Nk
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2009 17:15:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mbhe7-0004BA-RQ
	for grub-devel@gnu.org; Thu, 13 Aug 2009 17:15:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mbhe3-00049x-7l
	for grub-devel@gnu.org; Thu, 13 Aug 2009 17:15:39 -0400
Received: from [199.232.76.173] (port=42220 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mbhe3-00049f-1n
	for grub-devel@gnu.org; Thu, 13 Aug 2009 17:15:35 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:42159)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mbhe2-0004sJ-Oh
	for grub-devel@gnu.org; Thu, 13 Aug 2009 17:15:34 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1Mbhe3-00078L-Ej; Thu, 13 Aug 2009 21:15:35 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1Mbhdy-0000oK-00; Thu, 13 Aug 2009 22:15:30 +0100
Date: Thu, 13 Aug 2009 22:15:29 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090813211528.GK11691@riva.ucam.org>
References: <20090812153520.GA11691@riva.ucam.org>
	<d7ead6de0908120910u3b68dd76l39bf17a973b71d79@mail.gmail.com>
	<20090812221431.GD11691@riva.ucam.org>
	<20090813205205.GM22130@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090813205205.GM22130@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Kristian =?iso-8859-1?Q?H=F8gsberg?= <krh@redhat.com>
Subject: Re: [PATCH] Detect key modifier status in 'sleep --interruptible'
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
X-List-Received-Date: Thu, 13 Aug 2009 21:15:40 -0000

On Thu, Aug 13, 2009 at 10:52:05PM +0200, Robert Millan wrote:
> On Wed, Aug 12, 2009 at 11:14:31PM +0100, Colin Watson wrote:
> > On Wed, Aug 12, 2009 at 06:10:18PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> > > Colin Watson wrote:
> > > > This is based on previous work in GRUB Legacy by Kristian and Peter
> > > > (CCed). Peter tells me that Red Hat has an assignment already on file,
> > > > and it looks like mine is finally making some progress ...
> > > 
> > > We would need RedHat and Kristian to sign some papers.
> > 
> > Peter said they were already done, but if that's the case then fine.
> > Peter/Kristian, can you double-check this?
> 
> We don't have any assignment from any Kristian, nor Red Hat, but we do
> have one from a Peter.
> 
> Which Peter were you talking about?  I don't see him in CC.

Peter Jones, pjones at RH. I definitely CCed him in my mail but the
mailing list seems to have eaten the CC for some reason.

The CVS history suggests that Kristian was the original author, though.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


