Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I8GMN-0008Qa-JX
	for mharc-grub-devel@gnu.org; Tue, 10 Jul 2007 10:06:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I8GMM-0008Pj-1u
	for grub-devel@gnu.org; Tue, 10 Jul 2007 10:06:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I8GMK-0008OO-0T
	for grub-devel@gnu.org; Tue, 10 Jul 2007 10:06:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I8GMJ-0008OJ-SW
	for grub-devel@gnu.org; Tue, 10 Jul 2007 10:06:31 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1I8GMJ-0004Pd-Fv
	for grub-devel@gnu.org; Tue, 10 Jul 2007 10:06:31 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1I8GMB-0004pp-JN
	for grub-devel@gnu.org; Tue, 10 Jul 2007 16:06:24 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1I8GO7-0002Qt-QU
	for grub-devel@gnu.org; Tue, 10 Jul 2007 16:08:24 +0200
Date: Tue, 10 Jul 2007 16:08:23 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070710140823.GA8909@aragorn>
References: <1183565937.7721.41.camel@diesel>
	<20070710100444.GA5222@sahara.iti.upv.es>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070710100444.GA5222@sahara.iti.upv.es>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: memory management issue (Re: another regression on Efika)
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
X-List-Received-Date: Tue, 10 Jul 2007 14:06:34 -0000

On Tue, Jul 10, 2007 at 12:04:44PM +0200, Jordi Mallach wrote:
> Hey,
> 
> On Wed, Jul 04, 2007, Hollis said:
> > This problem could be caused by firmware presenting an
> > incorrect /memory/available property. I would instrument
> > grub_available_iterate() and heap_init() to confirm.
> > 
> > That property lists unclaimed areas of memory, which are free for us to
> > use as heap. The memory used for firmware itself (including exception
> > handlers at 0), and the memory used by the loaded ELF file (GRUB), are
> > missing from /memory/available, so we know not to try to use those
> > regions for the heap.
> > 
> > If that is in fact the problem (which wouldn't surprise me given this
> > particular firmware's track record), then we'll have to add some
> > hardcoded hack particularly for Efika in grub_machine_init(), bypassing
> > the more general code we have now.
> 
> I'm afraid there must be more to this.
> 
> [...]
> 
> When the package was later on updated to a CVS snapshot of 20070505,
> GRUB started dropping me to OF at boot time. On Saturday, Robert helped
> me track this regression down to this same commit. After reverting and
> regenerating grub, I'm happy to report that for the first time my
> Powerbook G4 laptop was able to boot with me pressing no keys at all,
> using GRUB.
> 
> In short, whatever is causing these crashes is not only an Efika issue.
> I suspect Apple, or Apple powerbooks at least, are also affected. I got
> Sjoerd to try this on his powerbook, and he confirms this fixes for him.
> Paul also tried, with the same results. Not all the powerbooks are the
> very same model, there are different model revisions involved.

The error Jordi was seeing before reverting your commits was very similar to
what I get on my Efika (something like "claim failed").

Hollis, do you still think this is a firmware bug?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


