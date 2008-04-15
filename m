Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jllnj-0003RP-Vh
	for mharc-grub-devel@gnu.org; Tue, 15 Apr 2008 10:06:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jllnj-0003QX-4k
	for grub-devel@gnu.org; Tue, 15 Apr 2008 10:06:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jllnh-0003OG-MP
	for grub-devel@gnu.org; Tue, 15 Apr 2008 10:06:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jllnh-0003O6-6e
	for grub-devel@gnu.org; Tue, 15 Apr 2008 10:06:21 -0400
Received: from [96.56.121.228] (helo=orac.ofobscurity.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <Chris.Knadle@coredump.us>)
	id 1Jllng-0005HM-QF
	for grub-devel@gnu.org; Tue, 15 Apr 2008 10:06:20 -0400
Received: from user-160u3fb.cable.mindspring.com ([76.15.13.235]
	helo=anon7.local) by orac.ofobscurity.com with esmtp (Exim 4.63)
	(envelope-from <Chris.Knadle@coredump.us>) id 1Jllnc-0004Gw-FO
	for grub-devel@gnu.org; Tue, 15 Apr 2008 10:06:16 -0400
From: Chris Knadle <Chris.Knadle@coredump.us>
Organization: CoreDump.us
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 15 Apr 2008 10:06:13 -0400
User-Agent: KMail/1.9.9
References: <200804131734.50447.Chris.Knadle@coredump.us>
	<200804141021.49995.Chris.Knadle@coredump.us>
	<1208193649.4027.19.camel@dv>
In-Reply-To: <1208193649.4027.19.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200804151006.13598.Chris.Knadle@coredump.us>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub-probe fails to find PC partition due to Apple disklabel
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
X-List-Received-Date: Tue, 15 Apr 2008 14:06:23 -0000

On Monday 14 April 2008, Pavel Roskin wrote:
> On Mon, 2008-04-14 at 10:21 -0400, Chris Knadle wrote:
> >    Instead of probing for partmaps in a particular order, it seems that
> > solving for this might best be done by probing for all of the possible
> > partmaps for the architecture and trying to figure out which one best
> > fits. grub2's grub-probe is clearly already doing this; _however_,
> > somehow the PC partmap probe is subtly different depending on whether
> > partmap/apple.c is included in the search.
>
> Apple and PC partition maps can coexist.  The place occupied by the PC
> partition and the PC magic is not used by the Apple partition.
>
> The way to differentiate them would be to check at the first sector.  If
> it starts with 0x45 0x52, then it's an Apple partition.  A PC partition
> would have an executable entry there.

   I can verify that this disk does not have 0x45 0x52 in the first sector.  
To check I used 'hexedit /dev/hde' as root, and I've copy-pasted the relevant 
text of the first 2120 bytes.

   Rather than attach it (some mailing lists don't appreciate attachments -- 
let me know if you'd prefer an attachment), I've placed the above file at the 
link below if you want to have a look.  Regardless of the fact that there are 
bits of text like "Apple", "Apple_partition_map", "Apple_Free", "Apple_HFS", 
etc, I assure you that this disk is not in an Apple and has been in my 
Desktop IBM PC for six months as the main boot disk.

   I regularly build and install new Linux kernels on this disk, and grub + 
update-grub handled all of those very well up until this point, which in 
itself is amazing given that the first couple of sectors seem to be full of 
false information as far as reading it as a human being goes.  ;-)

      ftp://ftp.coredump.us/grub-debug/Linux-apple-disk_2120bytes.txt

   -- Chris

-- 

Chris Knadle
Chris.Knadle@coredump.us


