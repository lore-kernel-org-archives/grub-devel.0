Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZeEI-0005PT-9Y
	for mharc-grub-devel@gnu.org; Sat, 08 Aug 2009 01:12:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZeEG-0005Oz-9O
	for grub-devel@gnu.org; Sat, 08 Aug 2009 01:12:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZeEB-0005O0-FV
	for grub-devel@gnu.org; Sat, 08 Aug 2009 01:12:27 -0400
Received: from [199.232.76.173] (port=35324 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZeEB-0005Nv-5K
	for grub-devel@gnu.org; Sat, 08 Aug 2009 01:12:23 -0400
Received: from moutng.kundenserver.de ([212.227.17.10]:54702)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MZeEA-0004ob-Le
	for grub-devel@gnu.org; Sat, 08 Aug 2009 01:12:23 -0400
Received: from [85.180.53.154] (e180053154.adsl.alicedsl.de [85.180.53.154])
	by mrelayeu.kundenserver.de (node=mrbap2) with ESMTP (Nemesis)
	id 0MKt72-1MZeE82imG-000o4Y; Sat, 08 Aug 2009 07:12:21 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090807192212.GB14498@thorin>
References: <1248617131.25072.13.camel@fz.local>
	<20090728181234.GI32726@thorin> <1248857003.3729.0.camel@fz.local>
	<20090731160546.GF14675@thorin> <1249057611.3635.11.camel@fz.local>
	<20090804211955.GA16346@thorin> <1249453109.3549.6.camel@fz.local>
	<20090807112732.GH6695@thorin> <1249655340.3592.12.camel@fz.local>
	<20090807192212.GB14498@thorin>
Content-Type: text/plain
Date: Sat, 08 Aug 2009 07:13:20 +0200
Message-Id: <1249708400.3537.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.5 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/QAumHGOl4hNhYM8NKpN12gMGg9umIetFWwk7
	+Tm9j9zDvknLRWpIQ7FQAP5PDX8PIU4sBpiVna9DZbmm7RnFHk
	qHxVtdLAa+XJaoZWcFCy6iGvS8cgOyT
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] use UUID to map system devices to grub devices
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
X-List-Received-Date: Sat, 08 Aug 2009 05:12:28 -0000

Am Freitag, den 07.08.2009, 21:22 +0200 schrieb Robert Millan:
> On Fri, Aug 07, 2009 at 04:29:00PM +0200, Felix Zielcke wrote:
> > Am Freitag, den 07.08.2009, 13:27 +0200 schrieb Robert Millan:
> > > On Wed, Aug 05, 2009 at 08:18:29AM +0200, Felix Zielcke wrote:
> > > > Am Dienstag, den 04.08.2009, 23:19 +0200 schrieb Robert Millan:
> > > > > On Fri, Jul 31, 2009 at 06:26:51PM +0200, Felix Zielcke wrote:
> > > > > > 
> > > > > > If we'd do an arbitrary mapping then `grub-probe -t drive' would show
> > > > > > the wrong grub device.
> > > > > > But except from this I think that would be okay.
> > > > > 
> > > > > We can never garantee that `grub-probe -t drive' will show the "right" drive,
> > > > > at least on i386-pc, because we don't know how is BIOS going to order them.
> > > > 
> > > > Yes drive not, but the partition.
> > > 
> > > It's true, but we don't really make the distinction.  UUID search will find
> > > a filesystem, which is in a partition (usually), and doesn't rely on partitions
> > > being reliable.
> > > 
> > > That's fortunate!  It means we don't have to commit to partition numbers being
> > > reliable, even if they are right now.
> > > 
> > > Because of this (unless I missed something), at the end of the day the
> > > unreliability issue you described doesn't translate into any real problem
> > > for us.  It just adds more to a problem we already solved.
> > > 
> > > > Unfortunately we don't have UUID support on every filesystem we support
> > > > like JFS. But I think it's not that commonly used.
> > > 
> > > Adding UUID support to new filesystems is very easy.  I did the first ones
> > > with just 5-10 minutes of research and a few lines of coding.
> > > 
> > > Would you like to do JFS ?
> > 
> > I did it now for JFS.
> > 
> > I tried it now out with dos_part set to p + 2 with my find_by_uuid patch
> > and now I get a `no such partition' error on my dmraid device.
> > So we can't use an arbitary mapping in grub_util_biosdisk_get_grub_dev
> 
> Why not?

well then we would need to change the partition table parsing code to
use the same arbitary mapping for GRUB_UTIL && LINUX then
grub_util_biosdisk_get_grub_dev and I think that's not really a proper
solution.


-- 
Felix Zielcke
Proud Debian Maintainer



