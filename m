Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrCIw-0002U1-Nu
	for mharc-grub-devel@gnu.org; Fri, 25 Sep 2009 11:01:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrCIt-0002QI-1m
	for grub-devel@gnu.org; Fri, 25 Sep 2009 11:01:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrCIo-0002LX-2C
	for grub-devel@gnu.org; Fri, 25 Sep 2009 11:01:46 -0400
Received: from [199.232.76.173] (port=38297 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrCIn-0002LH-Qs
	for grub-devel@gnu.org; Fri, 25 Sep 2009 11:01:41 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:56759)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1MrCIn-0007nn-6R
	for grub-devel@gnu.org; Fri, 25 Sep 2009 11:01:41 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1MrCIj-0004Jd-5v; Fri, 25 Sep 2009 15:01:37 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1MrCIi-00048K-00; Fri, 25 Sep 2009 16:01:36 +0100
Date: Fri, 25 Sep 2009 16:01:36 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090925150136.GQ13423@riva.ucam.org>
References: <4ABBC1F5.70808@redhat.com> <20090924202146.GA16412@thorin>
	<20090924223810.GA2638@brong.net> <20090925140951.GA6318@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090925140951.GA6318@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Bron Gondwana <brong@fastmail.fm>, Ric Wheeler <rwheeler@redhat.com>,
	The development of BTRFS <linux-btrfs@vger.kernel.org>,
	Chris Mason <chris.mason@oracle.com>
Subject: Re: grub-0.97: btrfs multidevice  support [PATCH]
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
X-List-Received-Date: Fri, 25 Sep 2009 15:01:47 -0000

On Fri, Sep 25, 2009 at 04:09:51PM +0200, Robert Millan wrote:
> On Fri, Sep 25, 2009 at 08:38:10AM +1000, Bron Gondwana wrote:
> > On Thu, Sep 24, 2009 at 10:21:46PM +0200, Robert Millan wrote:
> > > I'm sorry but GRUB Legacy is not maintained.  At least not by us;  we've
> > > deprecated it in favour of GRUB 2.
> > > 
> > > It is also being abandoned by distributors, so I wouldn't recommend that you
> > > put any effort in developing for it.
> > 
> > You've been spouting this line for years, and yet my Ubuntu 10.4 machine
> > uses, guess what, GRUB 1.

I assume you typoed, since there's no such thing as Ubuntu 10.4 yet.
When there is (well, 10.04 anyway), it will use GRUB 2 by default.

> > Edward - please do continue to develop patches for GRUB 1 (the one that
> > still actually works plenty well enough for lots of people) and ignore the
> > naysayers who are happy to throw out backwards compatibility.

It would be great if somebody could take up Edward's work and port it to
GRUB 2. If nobody else does then I'd be interested in doing so myself,
although I will not be able to start for a month or two from now.


Robert is working hard on making GRUB 2 usable, and is just advising
Edward that, right now, there is no upstream for GRUB Legacy who could
either accept or usefully comment on his patch. It would of course be
possible for some people (presumably mostly the distributors who rely on
it) to get together and declare themselves the new upstream for GRUB
Legacy, but most of the people who might be interested in such things
seem to have either lost interest or thrown their weight behind GRUB 2
upstream. Certainly this distributor right here is in the latter camp as
it seems much more likely to produce a result that meets our needs in
the end. (Plus, I think such a revitalised upstream would be a caretaker
at best, and wouldn't really be able to effectively work on some of the
major issues that have dogged distributors of GRUB Legacy for years
without reinventing the wheel of GRUB 2.)

This isn't naysaying those people who post patches for GRUB Legacy - but
given the reality that nobody is maintaining GRUB Legacy upstream right
now, which is better, to have your patch ignored or to receive a note
saying that it's against an unmaintained target? I'd go for not being
ignored any day.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


