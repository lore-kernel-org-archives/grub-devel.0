Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUlaV-0007No-4O
	for mharc-grub-devel@gnu.org; Sun, 17 Aug 2008 12:58:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUlaT-0007MU-TQ
	for grub-devel@gnu.org; Sun, 17 Aug 2008 12:58:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUlaS-0007M1-I8
	for grub-devel@gnu.org; Sun, 17 Aug 2008 12:58:41 -0400
Received: from [199.232.76.173] (port=52811 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUlaS-0007Ly-EG
	for grub-devel@gnu.org; Sun, 17 Aug 2008 12:58:40 -0400
Received: from moutng.kundenserver.de ([212.227.126.183]:62405)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KUlaR-0006xD-QO
	for grub-devel@gnu.org; Sun, 17 Aug 2008 12:58:40 -0400
Received: from [85.180.60.24] (e180060024.adsl.alicedsl.de [85.180.60.24])
	by mrelayeu.kundenserver.de (node=mrelayeu4) with ESMTP (Nemesis)
	id 0ML21M-1KUlaQ2VM1-0008OH; Sun, 17 Aug 2008 18:58:38 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080817163733.GB10862@thorin>
References: <1218654844.10474.13.camel@fz.local> <87zlngyszj.fsf@xs4all.nl>
	<1218699584.4065.26.camel@fz.local> <87r68syqeo.fsf@xs4all.nl>
	<20080814175415.GA5614@thorin> <1218899178.4036.3.camel@fz.local>
	<20080817150708.GC9153@thorin> <1218986647.4080.19.camel@fz.local>
	<20080817153419.GB9696@thorin> <1218988023.4080.31.camel@fz.local>
	<20080817163733.GB10862@thorin>
Content-Type: text/plain
Date: Sun, 17 Aug 2008 18:58:44 +0200
Message-Id: <1218992324.4080.43.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18Zi0mgyueSivisoBLMenV/DHxPPzmgdLijbZV
	x7ownjhwvHb7aJEYN0antFD/qOiWuYNRUhlmH9XrMRsid6GP+r
	KkW9Z5YlkzTpmA5P/yWA7UKAI+dIqol
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [RFC] change grub_print_error to use stderr for the utils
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
X-List-Received-Date: Sun, 17 Aug 2008 16:58:42 -0000

Am Sonntag, den 17.08.2008, 18:37 +0200 schrieb Robert Millan:
> 
> If I understood correctly, nvidia's is a _software_ RAID solution which is
> implemented in Linux, in BIOS and in Windows (via non-native drivers), and
> is marketed as if it were hardware RAID.

Bah normally I even say myself to this `fake hardware RAID'.
But yes, this is neither a real hardware RAID controller nor like real
software RAID like mdraid on Linux.

> Anyway, this doesn't answer the question on where is this "out of disk"
> error issued, and why.

This is just from grub-probe -vv / where / is even on my IDE disk.

/home/fz/grub/grub2-1.96+20080816/kern/disk.c:368: Reading `hd1,2'...
/home/fz/grub/grub2-1.96+20080816/kern/disk.c:375: Read out of range:
sector 0x100f9b45 (out of disk).
/home/fz/grub/grub2-1.96+20080816/kern/disk.c:312: Closing `hd1,2'.
/home/fz/grub/grub2-1.96+20080816/partmap/pc.c:143: partition 2: flag
0x0, type 0x0, start 0x0, len 0x0
/home/fz/grub/grub2-1.96+20080816/partmap/pc.c:143: partition 3: flag
0x0, type 0x0, start 0x0, len 0x0
/home/fz/grub/grub2-1.96+20080816/kern/disk.c:312: Closing `hd1'.
error: out of disk

> > Oh I should have said in my case.
> > The BIOS presents GRUB only one (hd0) for the combined 2 disks.
> 
> Ah, I see.  Sounds like a very nasty situation.  We'll probably need special
> logic at install time to sort this out?  At least, just to skip raid.mod
> inclussion and use UUIDs for the rest.

Yes not very easy.

> Anyway, how is this related to the "out of disk" error?

The partiton table is for both disks.
It says there are 160 GB, but grub-probe sees only 2 80 GB one.

> > error: out of disk
> > Installation finished. No error reported.
> 
> This "No error reported" seems to assume non-critical errors aren't
> possible.  How about we remove that part of the message?

Yes, would be at least better and I don't have yet a different idea.



