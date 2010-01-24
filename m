Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZ9Gz-0005gJ-Tw
	for mharc-grub-devel@gnu.org; Sun, 24 Jan 2010 15:41:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZ9Gy-0005fh-DG
	for grub-devel@gnu.org; Sun, 24 Jan 2010 15:41:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZ9Gt-0005fV-MR
	for grub-devel@gnu.org; Sun, 24 Jan 2010 15:41:28 -0500
Received: from [199.232.76.173] (port=34316 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZ9Gt-0005fS-DC
	for grub-devel@gnu.org; Sun, 24 Jan 2010 15:41:23 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:60092 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NZ9Gs-0007YC-HF
	for grub-devel@gnu.org; Sun, 24 Jan 2010 15:41:23 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NZ9Gp-0005Gb-Ih
	for grub-devel@gnu.org; Sun, 24 Jan 2010 21:41:19 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NZ9Go-0002fg-Ez
	for grub-devel@gnu.org; Sun, 24 Jan 2010 21:41:18 +0100
Date: Sun, 24 Jan 2010 21:41:18 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100124204118.GA10054@thorin>
References: <20090804201512.GA15811@thorin>
	<d7ead6de0908170600p418e4badu885a8245f2c33ce1@mail.gmail.com>
	<20090817140657.GP32551@thorin>
	<d7ead6de0908170734w5d0bd66dqc01fd427bb76c4a@mail.gmail.com>
	<d7ead6de0908231557k4d41cd6dh3aecb6167d4747ba@mail.gmail.com>
	<d7ead6de0908240639we4c66eeuf6084153f53c7d94@mail.gmail.com>
	<alpine.GSO.2.00.0908251335390.399388@oretfbsg.Jrfg.Fha.PBZ>
	<d7ead6de0908251412we8e0d3fy7c7b79be2e8df90a@mail.gmail.com>
	<20100122165300.GA14428@thorin> <4B59E869.700@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B59E869.700@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] nested partitions
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 24 Jan 2010 20:41:28 -0000

On Fri, Jan 22, 2010 at 07:03:21PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> > This can be done by extending "has_partitions" to be set to "yes" in those
> > specific partition types.  The implementation should be the least intrusive
> > possible, taking into account that this kind of situations are an oddity
> > rather than the norm.
> >
> >   
> Partition types are easily screwed. Why not just check for the presence
> of the label?

I have a feeling I already explained this somewhere.  Doesn't seem to be in
this thread, maybe on IRC?  Anyway, it won't hurt to ellaborate on it...

First of all, the whole label type proliferation problem is inherently
impossible to resolve by technical means.  Labels overlap each other,
they can coexist without any garantee that the user expects them to be
there at all or include meaningful data.

You *can't* reliably check for any partition label.  Partitions include a
set of arbitrary data.  Sometimes they will match one of the probes,
sometimes more than one.  GRUB has no way of determining if any of those
matches is correct, because only the *user* knows that.

This is a problem we already have, but it is bearable because worst case is
detecting a label where there isn't supposed to be one, or detecting a label
type different than the one user expected.  With this proposal, two things
happen:

  - has_partitions stops being useful.  When in top level, it's relatively
    easy to make assumptions about the existance of partitions.  If it is
    a hard disk, chances are it'll be partitioned;  If it's a CDROM, chances
    are it isn't (this is an unreliable check, but its purpose is to paliate
    the effect of using another unreliable check, so overall it's a gain).

  - False positives can be repeated ad nauseam.  It can even be exploited to
    force GRUB into reading several GiBs of data, effectively DoSing it.

If you look around, all approaches at dealing with this imply appliing enough
limit to keep it sane.  For example, they limit the number of label types, the
recursion depth, etc.

If we're going to support *all* possible combinations, I'd rather revisit
and solve our detection problem first.  Not by actually making detection
reliable (that's impossible), but by stop pretending GRUB can hide this mess
from the user.  When GRUB performs guesswork, sooner or later it'll get it
wrong anyway, and the fact that it was guessing creates a false expectation
that it somehow knows the correct result.  Users end up blaming GRUB for that.

So instead of supporting things like:

  (hd0,1)
  (hd0,2)

  (ambigous; what does this mean in an hybrid MSDOS/GPT ?  What about other
  hybrid schemes?  GRUB can't tell!)

... we could support:

  (hd0,msdos1)
  (hd0,gpt1)
  (hd0,msdos2)
  (hd0,gpt2)

whose meaning is pretty clear.  Then the user can nest as much as they like,
but they will also have to deal with the problem of identifiing the labels.

Minix: (hd0,msdos1,msdos1)

Solaris: (hd0,msdos2,sun1)

*BSD: (hd0,msdos3,bsd1)

With this approach, the burden is no longer in GRUB.  Then I don't care
how weird disk layouts can become, because GRUB doesn't have to probe
them.  We can even support things like this if it makes users happy:

  (hd0,bsd2,msdos1,sun1,apple4,msdos1)

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


