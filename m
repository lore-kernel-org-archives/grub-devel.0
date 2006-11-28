Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GowUS-0003q6-EF
	for mharc-grub-devel@gnu.org; Tue, 28 Nov 2006 01:30:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GowUP-0003la-7W
	for grub-devel@gnu.org; Tue, 28 Nov 2006 01:30:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GowUL-0003hu-RZ
	for grub-devel@gnu.org; Tue, 28 Nov 2006 01:30:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GowUL-0003hU-DG
	for grub-devel@gnu.org; Tue, 28 Nov 2006 01:30:41 -0500
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GowUL-0008VS-8V
	for grub-devel@gnu.org; Tue, 28 Nov 2006 01:30:41 -0500
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1GowTa-0000Td-RM; Tue, 28 Nov 2006 07:29:56 +0100
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1GowVj-0006sG-Kx; Tue, 28 Nov 2006 07:32:07 +0100
Date: Tue, 28 Nov 2006 07:32:07 +0100
From: Robert Millan <rmh@aybabtu.com>
To: Jason Thomas <jason@debian.org>
Message-ID: <20061128063207.GB26355@aragorn>
References: <20061015101842.GC4265@khazad.dyndns.org>
	<20061127170016.GA5132@aragorn>
	<20061127214807.GA23613@linkinnovations.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20061127214807.GA23613@linkinnovations.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
Cc: grub-devel@gnu.org, otavio@debian.org,
	pkg-grub-devel@lists.alioth.debian.org
Subject: Re: ping (update-grub2)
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
X-List-Received-Date: Tue, 28 Nov 2006 06:30:45 -0000

On Tue, Nov 28, 2006 at 08:48:08AM +1100, Jason Thomas wrote:
> I think now is the time. Lets do it.

You mean in Debian?  If upstream is not interested, I'd really prefer an
explicit answer, just to be sure.

> On Mon, Nov 27, 2006 at 06:00:16PM +0100, Robert Millan wrote:
> > 
> > No comments?  Are you interested in getting this into the main grub tree? In my
> > opinion, since update-grub needs a rewrite it's a good oportunity to merge this
> > now and unify grub.cfg generation across distributions (something that wasn't
> > possible with the old update-grub because of copyright issues).
> > 
> > That said, if you don't like the idea then we could proceed adding it in debian,
> > but that might close the door to merging in the future (maintaining the script
> > in debian ourselves implies accepting contributions from many people without any
> > paperwork arrangements).
> > 
> > On Sun, Oct 15, 2006 at 12:18:42PM +0200, Robert Millan wrote:
> > > 
> > > Hi there,
> > > 
> > > This is my proposal for a new dessign in update-grub.  As you might know,
> > > update-grub is a script used in Debian to generate GRUB config file.  Over time,
> > > we've found that the monolithic dessign of that script made it difficult to
> > > maintain and extend, and it ultimately has become bloated.  I'm redessigning it
> > > to be simple, modular and easily extensible.
> > > 
> > > With this work, we solve another problem: the copyright for original update-grub
> > > was held by several people and it was too difficult to attain the paperwork FSF
> > > projects require for submitting the script to you.
> > > 
> > > The script I'm attaching is mostly meant as proof of concept to show the
> > > proposed framework for generating the config file and allowing third-party apps
> > > (memtest86, etc) to hook their stuff in.
> > > 
> > > Please send me your feedback and tell wether you like it.  I think it'd be very
> > > good if a unified solution for this were provided from GRUB upstream, instead of
> > > each distributor cooking up their own.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.


