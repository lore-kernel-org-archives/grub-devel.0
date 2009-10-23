Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1Kox-0007m3-GY
	for mharc-grub-devel@gnu.org; Fri, 23 Oct 2009 10:08:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1Kov-0007lx-VM
	for grub-devel@gnu.org; Fri, 23 Oct 2009 10:08:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1Koq-0007jc-FW
	for grub-devel@gnu.org; Fri, 23 Oct 2009 10:08:44 -0400
Received: from [199.232.76.173] (port=54612 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1Koq-0007jZ-Bb
	for grub-devel@gnu.org; Fri, 23 Oct 2009 10:08:40 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:47467)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1N1Kop-0006u3-VJ
	for grub-devel@gnu.org; Fri, 23 Oct 2009 10:08:40 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1N1Koo-0002hz-GO
	for grub-devel@gnu.org; Fri, 23 Oct 2009 14:08:38 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1N1Kon-0001xr-00; Fri, 23 Oct 2009 15:08:37 +0100
Date: Fri, 23 Oct 2009 15:08:37 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091023140837.GX28534@riva.ucam.org>
References: <ca0f59980910220217p11cfeb6x75895dd6c0935d89@mail.gmail.com>
	<20091022221708.GA8123@thorin>
	<ca0f59980910230006x7ae63b7fq5e220f98dccd83ca@mail.gmail.com>
	<20091023134528.GA7119@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091023134528.GA7119@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Experimental branch for GRUB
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
X-List-Received-Date: Fri, 23 Oct 2009 14:08:46 -0000

On Fri, Oct 23, 2009 at 03:45:28PM +0200, Robert Millan wrote:
> I've to go soon and can go in more detail later, but user branches work
> fine.  I put two of my local patchsets there just a few minutes ago,
> check http://bzr.savannah.gnu.org/lh/grub/people/robertmh/.
> 
> I think building deb from snapshots of this experimental branch is a good
> idea, and it can be done in any place you see fit, BUT if a proprietary
> solution is used, the GNU project can't endorse those (e.g. we wouldn't
> link to them).  I haven't followed the latest developments on which parts
> of Launchpad have been liberated.

Launchpad is entirely free software now (contrary to an earlier plan you
may have heard of which involved holding back a couple of components;
that plan was later discarded). I haven't thought much about whether it
would be actively better for GRUB development, but I don't think there's
an ideological reason preventing it nowadays.

I'd be overjoyed to make use of Bazaar for GRUB development; I use it
for as many Ubuntu projects as possible, and these days for most of my
personal projects too since it generally does a good job of not getting
in my way. It would be easiest to do so if the Debian source package
were maintained in it too, as a straightforward branch of the
appropriate upstream revision; that way, it would be possible to simply
'bzr merge' changes.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


