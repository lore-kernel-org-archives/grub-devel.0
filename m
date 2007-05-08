Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HlW0F-0001Py-1A
	for mharc-grub-devel@gnu.org; Tue, 08 May 2007 16:09:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HlW0D-0001Mf-OO
	for grub-devel@gnu.org; Tue, 08 May 2007 16:09:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HlW0B-0001C1-Qw
	for grub-devel@gnu.org; Tue, 08 May 2007 16:09:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HlW0B-0001Bg-NB
	for grub-devel@gnu.org; Tue, 08 May 2007 16:09:39 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1HlVt3-00013e-RZ
	for grub-devel@gnu.org; Tue, 08 May 2007 16:02:18 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 1CE003D15B578
	for <grub-devel@gnu.org>; Wed,  9 May 2007 02:02:55 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id DDE863D15B577
	for <grub-devel@gnu.org>; Wed,  9 May 2007 02:02:54 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 8 May 2007 22:02:13 +0200
User-Agent: KMail/1.9.4
References: <200705061558.l46Fw22b030347@correoredir01.dinaserver.com>
	<200705072148.29164.okuji@enbug.org>
	<20070508071510.GA8960@aragorn>
In-Reply-To: <20070508071510.GA8960@aragorn>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200705082202.14109.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000000, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: floppy image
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
X-List-Received-Date: Tue, 08 May 2007 20:09:41 -0000

On Tuesday 08 May 2007 09:15, Robert Millan wrote:
> On Mon, May 07, 2007 at 09:48:29PM +0200, Yoshinori K. Okuji wrote:
> > On Monday 07 May 2007 21:32, Yoshinori K. Okuji wrote:
> > > On Monday 07 May 2007 21:04, Robert Millan wrote:
> > > > Do you have an idea on how to build these floppy images?  The
> > > > instructions about concatenating boot.img with core.img don't work
> > > > here.
> > >
> > > Strange... it worked in the past, but doesn't now. There must be a bug.
> >
> > Ah, no. After I recompiled it from scratch, I can just create a floppy
> > image:
> >
> > $ cat boot.img core.img | dd of=foo.img seek=0 conv=notrunc
>
> Ah yes, works for me now.  I forgot to create my own core.img for this
> (what is included in the core.img that is installed in /usr/lib/grub ?)

core.img is not installed. It is generated on the fly by grub-mkimage.

Okuji


