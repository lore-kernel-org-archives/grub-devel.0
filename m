Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZQQS-0001vD-0K
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 10:28:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZQQQ-0001tl-V6
	for grub-devel@gnu.org; Fri, 07 Aug 2009 10:28:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZQQM-0001ic-8A
	for grub-devel@gnu.org; Fri, 07 Aug 2009 10:28:06 -0400
Received: from [199.232.76.173] (port=51007 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZQQM-0001iZ-4x
	for grub-devel@gnu.org; Fri, 07 Aug 2009 10:28:02 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:60899)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MZQQL-0006C4-H2
	for grub-devel@gnu.org; Fri, 07 Aug 2009 10:28:01 -0400
Received: from [85.180.15.107] (e180015107.adsl.alicedsl.de [85.180.15.107])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0MKv5w-1MZQQK278s-000b8U; Fri, 07 Aug 2009 16:28:00 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090807112732.GH6695@thorin>
References: <1248617131.25072.13.camel@fz.local>
	<20090728181234.GI32726@thorin> <1248857003.3729.0.camel@fz.local>
	<20090731160546.GF14675@thorin> <1249057611.3635.11.camel@fz.local>
	<20090804211955.GA16346@thorin> <1249453109.3549.6.camel@fz.local>
	<20090807112732.GH6695@thorin>
Content-Type: text/plain
Date: Fri, 07 Aug 2009 16:29:00 +0200
Message-Id: <1249655340.3592.12.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.5 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18L+vIEfwDbU65tRzpwDpso/SMVOBs30XQ12qs
	03lIDB8Wsyw4mT1emXqvKiFYEF+5rhlFSH72T/pm+4mHWAkgKh
	MFU9Tm+8RTkvcSnmLzeWw==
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
X-List-Received-Date: Fri, 07 Aug 2009 14:28:07 -0000

Am Freitag, den 07.08.2009, 13:27 +0200 schrieb Robert Millan:
> On Wed, Aug 05, 2009 at 08:18:29AM +0200, Felix Zielcke wrote:
> > Am Dienstag, den 04.08.2009, 23:19 +0200 schrieb Robert Millan:
> > > On Fri, Jul 31, 2009 at 06:26:51PM +0200, Felix Zielcke wrote:
> > > > 
> > > > If we'd do an arbitrary mapping then `grub-probe -t drive' would show
> > > > the wrong grub device.
> > > > But except from this I think that would be okay.
> > > 
> > > We can never garantee that `grub-probe -t drive' will show the "right" drive,
> > > at least on i386-pc, because we don't know how is BIOS going to order them.
> > 
> > Yes drive not, but the partition.
> 
> It's true, but we don't really make the distinction.  UUID search will find
> a filesystem, which is in a partition (usually), and doesn't rely on partitions
> being reliable.
> 
> That's fortunate!  It means we don't have to commit to partition numbers being
> reliable, even if they are right now.
> 
> Because of this (unless I missed something), at the end of the day the
> unreliability issue you described doesn't translate into any real problem
> for us.  It just adds more to a problem we already solved.
> 
> > Unfortunately we don't have UUID support on every filesystem we support
> > like JFS. But I think it's not that commonly used.
> 
> Adding UUID support to new filesystems is very easy.  I did the first ones
> with just 5-10 minutes of research and a few lines of coding.
> 
> Would you like to do JFS ?

I did it now for JFS.

I tried it now out with dos_part set to p + 2 with my find_by_uuid patch
and now I get a `no such partition' error on my dmraid device.
So we can't use an arbitary mapping in grub_util_biosdisk_get_grub_dev


-- 
Felix Zielcke
Proud Debian Maintainer



