Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FjHgU-00061H-L5
	for mharc-grub-devel@gnu.org; Thu, 25 May 2006 11:23:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FjHgS-0005yv-8S
	for grub-devel@gnu.org; Thu, 25 May 2006 11:23:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FjHgQ-0005x4-1Z
	for grub-devel@gnu.org; Thu, 25 May 2006 11:23:31 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FjHgP-0005ww-RS
	for grub-devel@gnu.org; Thu, 25 May 2006 11:23:29 -0400
Received: from [147.175.55.175] (helo=meta.morph.sk)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FjHl6-000346-Me
	for grub-devel@gnu.org; Thu, 25 May 2006 11:28:20 -0400
Received: by meta.morph.sk (Postfix, from userid 1018)
	id 0DFF8734; Thu, 25 May 2006 17:23:28 +0200 (CEST)
Date: Thu, 25 May 2006 17:23:28 +0200
From: Lubomir Kundrak <lkundrak@skosi.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20060525152328.GD12032@meta.morph.sk>
Mail-Followup-To: Lubomir Kundrak <lkundrak@skosi.org>,
	The development of GRUB 2 <grub-devel@gnu.org>
References: <20060522085146.GC70384@meta.morph.sk> <87odxqma72.fsf@xs4all.nl>
	<20060523104545.GB12032@meta.morph.sk>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20060523104545.GB12032@meta.morph.sk>
User-Agent: Mutt/1.4.2.1i
Subject: Re: Remote debugging GRUB over a serial line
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
X-List-Received-Date: Thu, 25 May 2006 15:23:32 -0000

Uff, I made a mistake -- of course following two files were
wrongly described as newly added in the changelog.
I am sorry for that:

	* include/grub/i386/pc/kernel.h: 
	(GRUB_KERNEL_MACHINE_RAW_SIZE): Portion of uncopressible code
	grew a bit.

	* kern/i386/pc/startup.S: (real_idt, prot_idt)
	(real_to_prot, prot_to_real): Preservation of protected mode
	IDT in real mode calls

-- 
  o	Lubomir Kundrak
 *O*	<lkundrak@skosi.org>, http://skosi.org/~lkundrak/
 (_)	SKOSI -- Slovak OpenSource Initiative


