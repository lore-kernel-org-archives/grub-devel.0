Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IRn4w-0006lS-Bu
	for mharc-grub-devel@gnu.org; Sun, 02 Sep 2007 06:53:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IRn4u-0006l7-V3
	for grub-devel@gnu.org; Sun, 02 Sep 2007 06:53:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IRn4t-0006kj-DN
	for grub-devel@gnu.org; Sun, 02 Sep 2007 06:53:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IRn4t-0006kg-B8
	for grub-devel@gnu.org; Sun, 02 Sep 2007 06:53:15 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IRn4s-0004fV-Qm
	for grub-devel@gnu.org; Sun, 02 Sep 2007 06:53:15 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IRn4q-0003Lb-Ac
	for grub-devel@gnu.org; Sun, 02 Sep 2007 12:53:12 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IRn4Y-0004nx-OR
	for grub-devel@gnu.org; Sun, 02 Sep 2007 12:52:54 +0200
Date: Sun, 2 Sep 2007 12:52:54 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070902105254.GA18126@thorin>
References: <20070831144219.GA27818@thorin> <20070831144714.GB28075@thorin>
	<200709021202.11339.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200709021202.11339.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Detected-Kernel: Genre and OS details not recognized.
Subject: Re: buggy BIOSes (Re: pretty colors in gfxterm)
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
X-List-Received-Date: Sun, 02 Sep 2007 10:53:17 -0000

On Sun, Sep 02, 2007 at 12:02:10PM +0200, Yoshinori K. Okuji wrote:
> On Friday 31 August 2007 16:47, Robert Millan wrote:
> > > Besides that, it is really necessary to check what workarounds for buggy
> > > BIOSes are missing in GRUB 2. The current bootstrap code on PC is based
> > > on somewhere around GRUB 0.96, so it is a bit outdated.
> >
> > I just had a look.  Is there something other than:
> 
> I also looked at the ChangeLog, and found nothing else. So can we assume that 
> all workarounds have been applied to GRUB 2 as well?

In GRUB 2 we have:

2005-03-18  Yoshinori K. Okuji  <okuji@enbug.org>

	* fs/fat.c (grub_fat_mount): Ignore the 3rd bit of a media
	descriptor. This is ported from GRUB Legacy.

but I couldn't find this one from GRUB Legacy:

2005-02-15  Yoshinori K. Okuji  <okuji@enbug.org>

	* stage2/builtins.c (install_func): If DEST_DRIVE is a hard
	disk, enable the workaround in Stage 1 by replacing the jmp
	with double nop's.

	* stage1/stage1.h (STAGE1_BOOT_DRIVE_CHECK): New macro.
	(STAGE1_BOOT_DRIVE_MASK): Removed.

	* stage1/stage1.S (boot_drive_check): New label. This implements
	a different workaround for buggy BIOSes which don't pass boot
	drive correctly. This is effective for BIOSes which pass a value
	without the seventh bit (0x80).
	(boot_drive_mask): Removed.

As for other changes, I can't find them.  Did you have anything else in mind
when you mentioned these workarounds?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


