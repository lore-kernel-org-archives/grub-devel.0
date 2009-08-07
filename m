Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZV1B-0007VL-4B
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 15:22:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZV19-0007Uw-Tn
	for grub-devel@gnu.org; Fri, 07 Aug 2009 15:22:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZV15-0007TI-BB
	for grub-devel@gnu.org; Fri, 07 Aug 2009 15:22:19 -0400
Received: from [199.232.76.173] (port=50417 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZV15-0007TD-2V
	for grub-devel@gnu.org; Fri, 07 Aug 2009 15:22:15 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:59936 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MZV14-0004nn-Fd
	for grub-devel@gnu.org; Fri, 07 Aug 2009 15:22:14 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZV12-0007JL-Tr
	for grub-devel@gnu.org; Fri, 07 Aug 2009 21:22:13 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZV12-0003mA-8H
	for grub-devel@gnu.org; Fri, 07 Aug 2009 21:22:12 +0200
Date: Fri, 7 Aug 2009 21:22:12 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090807192212.GB14498@thorin>
References: <1248617131.25072.13.camel@fz.local>
	<20090728181234.GI32726@thorin> <1248857003.3729.0.camel@fz.local>
	<20090731160546.GF14675@thorin> <1249057611.3635.11.camel@fz.local>
	<20090804211955.GA16346@thorin> <1249453109.3549.6.camel@fz.local>
	<20090807112732.GH6695@thorin> <1249655340.3592.12.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1249655340.3592.12.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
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
X-List-Received-Date: Fri, 07 Aug 2009 19:22:20 -0000

On Fri, Aug 07, 2009 at 04:29:00PM +0200, Felix Zielcke wrote:
> Am Freitag, den 07.08.2009, 13:27 +0200 schrieb Robert Millan:
> > On Wed, Aug 05, 2009 at 08:18:29AM +0200, Felix Zielcke wrote:
> > > Am Dienstag, den 04.08.2009, 23:19 +0200 schrieb Robert Millan:
> > > > On Fri, Jul 31, 2009 at 06:26:51PM +0200, Felix Zielcke wrote:
> > > > > 
> > > > > If we'd do an arbitrary mapping then `grub-probe -t drive' would show
> > > > > the wrong grub device.
> > > > > But except from this I think that would be okay.
> > > > 
> > > > We can never garantee that `grub-probe -t drive' will show the "right" drive,
> > > > at least on i386-pc, because we don't know how is BIOS going to order them.
> > > 
> > > Yes drive not, but the partition.
> > 
> > It's true, but we don't really make the distinction.  UUID search will find
> > a filesystem, which is in a partition (usually), and doesn't rely on partitions
> > being reliable.
> > 
> > That's fortunate!  It means we don't have to commit to partition numbers being
> > reliable, even if they are right now.
> > 
> > Because of this (unless I missed something), at the end of the day the
> > unreliability issue you described doesn't translate into any real problem
> > for us.  It just adds more to a problem we already solved.
> > 
> > > Unfortunately we don't have UUID support on every filesystem we support
> > > like JFS. But I think it's not that commonly used.
> > 
> > Adding UUID support to new filesystems is very easy.  I did the first ones
> > with just 5-10 minutes of research and a few lines of coding.
> > 
> > Would you like to do JFS ?
> 
> I did it now for JFS.
> 
> I tried it now out with dos_part set to p + 2 with my find_by_uuid patch
> and now I get a `no such partition' error on my dmraid device.
> So we can't use an arbitary mapping in grub_util_biosdisk_get_grub_dev

Why not?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


