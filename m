Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NxkPn-0001So-Jf
	for mharc-grub-devel@gnu.org; Fri, 02 Apr 2010 13:12:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NxkOg-0000WT-QX
	for grub-devel@gnu.org; Fri, 02 Apr 2010 13:11:06 -0400
Received: from [140.186.70.92] (port=44963 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NxkOf-0000Up-2V
	for grub-devel@gnu.org; Fri, 02 Apr 2010 13:11:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <scdbackup@gmx.net>) id 1NxkOd-0001hf-IY
	for grub-devel@gnu.org; Fri, 02 Apr 2010 13:11:04 -0400
Received: from mail.gmx.net ([213.165.64.20]:55453)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <scdbackup@gmx.net>) id 1NxkOd-0001h4-3y
	for grub-devel@gnu.org; Fri, 02 Apr 2010 13:11:03 -0400
Received: (qmail invoked by alias); 02 Apr 2010 17:10:57 -0000
Received: from 165.126.46.212.adsl.ncore.de (HELO 192.168.2.69)
	[212.46.126.165]
	by mail.gmx.net (mp008) with SMTP; 02 Apr 2010 19:10:57 +0200
X-Authenticated: #2145628
X-Provags-ID: V01U2FsdGVkX18tJ0NGNKQtk6i0l1D+DGfE9r3A4y+DLhJiVBtm2/
	ViVi8XNHg+aPdE
Date: Fri, 02 Apr 2010 19:10:10 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
References: <4BB5DA32.8000401@gmail.com>
In-Reply-To: <4BB5DA32.8000401@gmail.com>
Message-Id: <10582138382459@192.168.2.69>
X-Y-GMX-Trusted: 0
X-FuHaFi: 0.53000000000000003
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: Re: How to prepare an ISO 9660 CD for booting via GRUB ?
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
X-List-Received-Date: Fri, 02 Apr 2010 17:11:07 -0000

Hi,

Vladimir:
> 1.96 is way too old. Please disregard.

Ok. I got grub-1.98.tar.gz yesterday when looking
for the current grub-mkrescue.

> Feel free to ask. But please use current versions.

The urge to upgrade might earn you a whining user.

I will backup the 31.5 kB of pre-partition space
and the Debian partition. So hopefully i can
always roll back.


------------------------------------------------

> > What number of sectors/head and heads/cylinder
> 63/255 as its what is reported on most harddisks. Most modern tools will
> ignore this field altogether so putting just anything sane is enough
> [...]

Ok. I'll assume 63/255 and truncate C/H/S
shortly before 8 GB.


------------------------------------------------

> http://developer.apple.com/legacy/mac/library/documentation/mac/Files/Files-2.html

The interesting part seems to begin at
  http://developer.apple.com/legacy/mac/library/documentation/mac/Files/Files-99.html
(I hate that "Legacy Document" overlay)


> Bad news are that it needs B* trees

Do i find that in Knuth's "The Art of
Computer Programming" ?
Yep. Volume 3, page 474 looks very similar.
Brand new art of the 1970s. :))

> and isn't compatible with embedded
> boot trick.

Because of the Master Directory Block at
block 3 and because the Partition Map at
block 0 is not compatible with a PC MBR ?

> Just being sorted is mostly enough. Trouble is that HFS uses its own way
> of sorting.

We will have to learn how to express our file
objects as Node Records.
And how do the tree keys map to a hierarchical
file naming system with directories ?

------------------------------------------------


Have a nice day :)

Thomas



