Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KROdx-0002Mi-Dl
	for mharc-grub-devel@gnu.org; Fri, 08 Aug 2008 05:52:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KROdt-0002KF-49
	for grub-devel@gnu.org; Fri, 08 Aug 2008 05:52:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KROdq-0002Hs-TO
	for grub-devel@gnu.org; Fri, 08 Aug 2008 05:52:16 -0400
Received: from [199.232.76.173] (port=58458 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KROdq-0002Hd-OT
	for grub-devel@gnu.org; Fri, 08 Aug 2008 05:52:14 -0400
Received: from smtp-vbr3.xs4all.nl ([194.109.24.23]:1577)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KROdq-0002KZ-G9
	for grub-devel@gnu.org; Fri, 08 Aug 2008 05:52:14 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr3.xs4all.nl (8.13.8/8.13.8) with ESMTP id m789q965001841
	for <grub-devel@gnu.org>; Fri, 8 Aug 2008 11:52:12 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87myjoqtg3.fsf@xs4all.nl> <1218183250.4059.6.camel@fz.local>
	<87wsirc1d1.fsf@xs4all.nl> <1218187595.4059.33.camel@fz.local>
	<1218188069.4059.37.camel@fz.local>
Mail-Copies-To: mgerards@xs4all.nl
Date: Fri, 08 Aug 2008 11:55:09 +0200
In-Reply-To: <1218188069.4059.37.camel@fz.local> (Felix Zielcke's message of
	"Fri, 08 Aug 2008 11:34:29 +0200")
Message-ID: <87sktfbzlu.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: ATA update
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
X-List-Received-Date: Fri, 08 Aug 2008 09:52:17 -0000

Felix Zielcke <fzielcke@z-51.de> writes:

>> I currently always boot directly from my Raid 0
>> GRUB + Vista bootmgr + Vista \Windows\ is on Raid 0 
>> my Linux / and so /boot is on my PATA disk.
>> This works totally fine for booting Vista and Linux.
>
> Oh and I forgot the Vista bootmgr file is 326 KB big,
> so even with my (probable big) chunksize of 256 KB this file lies on
> both disks.

Can't raid.mod be used for this, somehow?

--
Marco



