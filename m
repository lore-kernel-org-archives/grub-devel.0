Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CBPc8-00050H-FX
	for mharc-grub-devel@gnu.org; Sat, 25 Sep 2004 23:22:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CBPc7-0004zj-5w
	for grub-devel@gnu.org; Sat, 25 Sep 2004 23:22:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CBPc5-0004zX-GA
	for grub-devel@gnu.org; Sat, 25 Sep 2004 23:22:14 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CBPc5-0004zU-9F
	for grub-devel@gnu.org; Sat, 25 Sep 2004 23:22:13 -0400
Received: from [207.217.120.253] (helo=audiogram.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CBPVm-00011i-OE
	for grub-devel@gnu.org; Sat, 25 Sep 2004 23:15:42 -0400
Received: from bi01p1.co.us.ibm.com ([32.97.110.142] helo=[10.0.0.2])
	by audiogram.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1CBPVm-0004a6-96
	for grub-devel@gnu.org; Sat, 25 Sep 2004 20:15:42 -0700
Mime-Version: 1.0 (Apple Message framework v619)
Content-Transfer-Encoding: 7bit
Message-Id: <565AB1F4-0F6A-11D9-B5E6-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 25 Sep 2004 22:15:37 -0500
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7983bf6d19d1a40405ade1078342d762cd350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 32.97.110.142
Subject: [ppc] CHRP NOTE segment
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
X-List-Received-Date: Sun, 26 Sep 2004 03:22:15 -0000

Currently we have this in crt0.S:
         .section ".note"
         .align  2
.note_section_header:
         .long   8
         .long   24
         .long   0x1275
         .string "PowerPC"
.note_descriptor:
         .long   0x0             /* real-mode */
         .long   0xffffffff      /* real-base */
         .long   0xffffffff      /* real-size */
         .long   0xffffffff      /* virt-base */
         .long   0xffffffff      /* virt-size */
         .long   0x00030000      /* load-base */

It's a nice idea, but unfortunately doesn't work. I see that the CHRP 
binding is confusing here: it requires an "ELF Note section", but it 
also specifies type "PT_NOTE", which if you consult elf.h is in fact a 
segment type. A NOTE *segment* is required.

Also, as I understand it Apple OF becomes extremely unhappy if it finds 
a NOTE segment. I don't remember how bad exactly but it's possible it 
won't boot after that. Perhaps disconnecting the power and motherboard 
battery to allow PRAM settings to clear will fix it (see 
http://www.netbsd.org/Ports/macppc/faq.html#ofw-clear). It's possible 
that Apple's OF attempts to reconfigure itself (according to the NOTE) 
but ends up in an unbootable state. IBM OF, on the other hand, requires 
the NOTE segment.

In any case, the code above is useless and should be removed.

-Hollis



