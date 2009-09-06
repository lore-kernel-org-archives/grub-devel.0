Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MkJHL-0004us-9y
	for mharc-grub-devel@gnu.org; Sun, 06 Sep 2009 11:03:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MkJHJ-0004ud-Ua
	for grub-devel@gnu.org; Sun, 06 Sep 2009 11:03:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MkJHE-0004uR-Oz
	for grub-devel@gnu.org; Sun, 06 Sep 2009 11:03:41 -0400
Received: from [199.232.76.173] (port=51885 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MkJHE-0004uO-LO
	for grub-devel@gnu.org; Sun, 06 Sep 2009 11:03:36 -0400
Received: from csmail.ucc.ie ([143.239.75.220]:59196)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <caffer@cs.ucc.ie>) id 1MkJHE-0002Sk-3l
	for grub-devel@gnu.org; Sun, 06 Sep 2009 11:03:36 -0400
Received: by csmail.ucc.ie (Postfix, from userid 4060)
	id 0082A5C002; Sun,  6 Sep 2009 16:03:28 +0100 (BST)
Date: Sun, 6 Sep 2009 16:03:28 +0100
From: Neil Cafferkey <n.cafferkey@cs.ucc.ie>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090906150328.GA2394@csmail.ucc.ie>
References: <d7ead6de0909010644v72251ee3j4d015dfad253d1bd@mail.gmail.com>
	<ca0f59980909010704l4d8bee3ewfa723212c0999c88@mail.gmail.com>
	<d7ead6de0909010712h441e45a5t967f053b0327b39b@mail.gmail.com>
	<20090901.152301.07080588.davem@davemloft.net>
	<20090903142155.GD6656@thorin>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090903142155.GD6656@thorin>
User-Agent: Mutt/1.4.2.1i
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: Require at least gcc 4.2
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
X-List-Received-Date: Sun, 06 Sep 2009 15:03:42 -0000

On Thu, Sep 03, 2009 at 04:21:55PM +0200, Robert Millan wrote:
> On Tue, Sep 01, 2009 at 03:23:01PM -0700, David Miller wrote:
> > From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
> > Date: Tue, 1 Sep 2009 16:12:20 +0200
> > 
> > > Even if gcc<4.2 seem to work ok I think we shouldn't waste resources
> > > on it and officially declare a minimal requirement ("you're free to go
> > > under requirement but don't post bugreports if you do")
> > 
> > You're making it such that I won't be able to do development on my
> > main sparc development machine, which is using gcc-4.1.3
> > 
> > In my view, this is going a bit overboard as a method to address this
> > problem.
> 
> Why not just skip the check?  (e.g. --disable-gcc-check)

The central issue IMO isn't whether this is enforced by configure, but
whether it's legitimate to report failure to build with older compilers
as a bug.

No offence, but this proposal strikes me as slightly lazy. In other words,
I think these bugs should be identified instead of being "fixed" by
declaring "your compiler is too old".

FWIW, I still use i386-elf-gcc 3.4.3 under Mac OS X, because (last time I
checked) it's the most recent version available from macports. The fact is
that a lot of people outside those who install a new version of Linux
every six months or so are still using these old compilers.

Regards,
Neil


