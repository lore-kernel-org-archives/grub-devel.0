Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MHd38-0007Db-Ha
	for mharc-grub-devel@gnu.org; Fri, 19 Jun 2009 08:18:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MHd36-0007Bp-S3
	for grub-devel@gnu.org; Fri, 19 Jun 2009 08:18:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MHd31-0007BQ-Aa
	for grub-devel@gnu.org; Fri, 19 Jun 2009 08:18:27 -0400
Received: from [199.232.76.173] (port=41249 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MHd31-0007BN-8K
	for grub-devel@gnu.org; Fri, 19 Jun 2009 08:18:23 -0400
Received: from mail-fx0-f224.google.com ([209.85.220.224]:47948)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MHd30-0001vR-On
	for grub-devel@gnu.org; Fri, 19 Jun 2009 08:18:22 -0400
Received: by fxm24 with SMTP id 24so2383011fxm.42
	for <grub-devel@gnu.org>; Fri, 19 Jun 2009 05:18:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=wcKzxkXHv5YIdou8ih0bkXYHjzA3RK2xrciYjULRRy8=;
	b=aKhjyTEuARILHlOGWbJbB0JIciNSk0zBjPLI3m9CadxcAfmhkcINfcEv4uX0P01AQZ
	x2xhkvJGpJKWs38hK1MJV3E+K/j5p6gq8WdMZtuhCQR8aEjMly43/gn2yzbwR3qoGKoQ
	uZUZshDv+6Z46TcMF+EdRO3SCIblQEio1Aljo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=plTkWphKv81QIZ370b20MsiriWL+XTGhYbmmlqnKdsRcc8rK12YcaxgxyyDu2dzEFc
	98NlT10rnqonkB8+9kWbmK47WHoG45n0cJ+5j7/ccYH63oIV4tD7UDLEn/9MNbToB9aG
	Rta9L/UVyRfFDqZASDiS2mG2ceUfJ8DXrQtnc=
MIME-Version: 1.0
Received: by 10.204.66.69 with SMTP id m5mr2471597bki.174.1245413901665; Fri, 
	19 Jun 2009 05:18:21 -0700 (PDT)
Date: Fri, 19 Jun 2009 14:18:21 +0200
Message-ID: <d7ead6de0906190518v4aa6b15dy8d5a831df47238ed@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [RFC] Memory management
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
X-List-Received-Date: Fri, 19 Jun 2009 12:18:29 -0000

Hello. As appeared multiple times grub2's memory management can't
handle some problems.
1) First of all it manages grub_malloc and os_area separately which
forces initialisation code to split memory into two parts. Let's take
a case of initrd for linux and solaris both having size of 270 MiB.
And also a machine with 512 MiB memory. Linux loader puts initrd in
os_area but multiboot allocates memory with grub_malloc. So in this
configuration only one will work. One solution is to make multiboot
loader use os_area but then non-loaders may need big amounts of memory
too (e.g. graphics)
2) Cross-firmware. Currently every loader uses firmware functions to
claim memory ranges. These functions need to be abstracted and work
for systems where either grub (e.g. on BIOS) or firmware (e.g. on EFI)
is owner of memory
3) Hibernation. At least one loader (xnu) needs to supply a
hibernation image to the kernel. This is particularly nasty because it
has to be in one chunk and can be up to 100-epsilon percent of RAM.
So I propose the following adjustments:
1) When doing grub_memalign (); caller can optionally specify an
allocation policy. On BIOS there would be 3 allocation policies:
DEFAULT, KERNEL and LOWMEM.
DEFAULT will allocate starting at the end of memory, KERNEL starting
from the start of memory and ignoring everything upper than 4 GiB.
This decision is to make big allocation containing kernel and modules
needed for loader to be easily expandable when adding modules.
2) grub_request_cells will allow asking for a specified range to be
unmanaged by memory system. This would allow e.g. to load kernel at
1MiB mark
grub_request_cells can only request ranges aligned on cell boundaries.
A separate function grub_request available from a module will allow
sub-cell requests by maintaining a linked list of partialy allocated
cells.
You can see my current progress on
http://repo.or.cz/w/grub2/phcoder.git branch mm. Currently
grub_request is mapped to grub_request_cells. Everything compiles only
on bios and I haven't launched it at all yet. In other words you
shouldn't boot with it yet unless in vm you don't care about
-- 
Regards
Vladimir 'phcoder' Serbinenko


