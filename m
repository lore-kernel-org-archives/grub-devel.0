Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJYrn-0003yt-UB
	for mharc-grub-devel@gnu.org; Thu, 17 Jul 2008 15:10:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJYrm-0003yD-KB
	for grub-devel@gnu.org; Thu, 17 Jul 2008 15:10:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJYrl-0003xW-K7
	for grub-devel@gnu.org; Thu, 17 Jul 2008 15:10:13 -0400
Received: from [199.232.76.173] (port=46580 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJYrl-0003xT-E1
	for grub-devel@gnu.org; Thu, 17 Jul 2008 15:10:13 -0400
Received: from c60.cesmail.net ([216.154.195.49]:49582)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KJYrl-0003U4-0x
	for grub-devel@gnu.org; Thu, 17 Jul 2008 15:10:13 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 17 Jul 2008 15:10:12 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 008B24F1869
	for <grub-devel@gnu.org>; Thu, 17 Jul 2008 15:10:11 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080716215929.1423e9e0@gibibit.com>
References: <200807130354.44386.okuji@enbug.org>
	<1216039065.9995.28.camel@dv> <200807152302.44888.okuji@enbug.org>
	<1216160633.8266.19.camel@dv>
	<ca0f59980807162020w49de165fhfcbdce99736d76c@mail.gmail.com>
	<20080716215929.1423e9e0@gibibit.com>
Content-Type: text/plain
Date: Thu, 17 Jul 2008 15:10:11 -0400
Message-Id: <1216321811.2285.14.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: subversion repository structure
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
X-List-Received-Date: Thu, 17 Jul 2008 19:10:14 -0000

On Wed, 2008-07-16 at 21:59 -0700, Colin D Bennett wrote:
> > If we're using branches, I suggest the following layout:
> > 
> > branches
> >    grub-legacy
> > trunk
> > tags
> >   grub-0.97
> >   grub-1.96
> >   ...
> > 
> > trunk is grub2, the current develop branch, and grub-legacy is under
> > branches.
> 
> This layout makes perfect sense if we are treating GRUB legacy and GRUB
> 2 as the same project, but where GRUB 2 is now the development mainline
> and GRUB legacy is a past release codeline.
> 
> On the other hand, if GRUB legacy and GRUB 2 are considered separate
> projects, then having completely separate sub-trees like:

GRUB 2 and GRUB Legacy have consistent version numbering.  They are
developed by the same people.  They serve the same purpose.  Users
checking out GRUB trunk don't expect to get GRUB Legacy.

Let's take another project and look at it as outsiders to get some
perspective.  Suppose gcc 5 is rewritten in Haskell.  Do we expect it to
be in a separate repository?  Do we expect to get both gcc 4 and gcc 5
when checking out gcc trunk?  I don't think so.  Calling the project
"gcc 5" means that the lineage continues, the standard commit procedures
remain in place, older versions are in branches and security updates are
cut from those branches, be it gcc 3 or gcc 4.  Having gcc 3 in a branch
but gcc 4 and gcc 5 in the trunk would be perverse.

-- 
Regards,
Pavel Roskin


