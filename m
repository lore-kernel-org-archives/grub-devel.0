Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GcSlw-0002XQ-Hl
	for mharc-grub-devel@gnu.org; Tue, 24 Oct 2006 16:21:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GcSlu-0002UO-Km
	for grub-devel@gnu.org; Tue, 24 Oct 2006 16:21:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GcSlt-0002SB-Q7
	for grub-devel@gnu.org; Tue, 24 Oct 2006 16:21:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GcSlt-0002Rv-Fd
	for grub-devel@gnu.org; Tue, 24 Oct 2006 16:21:13 -0400
Received: from [66.111.4.26] (helo=out2.smtp.messagingengine.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GcSlt-0005np-1c
	for grub-devel@gnu.org; Tue, 24 Oct 2006 16:21:13 -0400
Received: from db2.internal (db2.internal [10.202.2.12])
	by frontend1.messagingengine.com (Postfix) with ESMTP id A1604DB8D3A
	for <grub-devel@gnu.org>; Tue, 24 Oct 2006 16:21:11 -0400 (EDT)
Received: from heartbeat1.messagingengine.com ([10.202.2.160])
	by db2.internal (MEProxy); Tue, 24 Oct 2006 16:21:14 -0400
X-Sasl-enc: tM5pMq9isTB9ERKwxa4fe1rQrslenUwBuyMrmLbZotnf 1161721273
Received: from basalt.austin.ibm.com (bi01p1.co.us.ibm.com [32.97.110.142])
	by mail.messagingengine.com (Postfix) with ESMTP id 26F571BDFD
	for <grub-devel@gnu.org>; Tue, 24 Oct 2006 16:21:11 -0400 (EDT)
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <3E68BD4534D7FC4995E20ECE949EA0C72DA67B@pdsmsx412.ccr.corp.intel.com>
References: <3E68BD4534D7FC4995E20ECE949EA0C72DA67B@pdsmsx412.ccr.corp.intel.com>
Content-Type: text/plain
Date: Tue, 24 Oct 2006 15:21:07 -0500
Message-Id: <1161721267.23331.39.camel@basalt.austin.ibm.com>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.3 (2.6.3-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: RE: [PATCH] generic ELF loading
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
X-List-Received-Date: Tue, 24 Oct 2006 20:21:15 -0000

On Sat, 2006-10-14 at 11:03 +0800, Mao, Bibo wrote:
>    I do not know whether it is possible to add one element in
> structure grub_elf_file structure to identify ELF type
> (ELFCLASS32/ELFCLASS64) and ELF machine type, this element can be set
> at function grub_elf_open.

I'm not sure it saves much, since you'd still want a wrapper function,
and the info is already present in `ehdr' anyways. It comes down to
        int grub_elf_is_elf32 (grub_elf_t elf)
        {
          return elf->ehdr.ehdr32.e_ident[EI_CLASS] == ELFCLASS32;
        }
vs
        int grub_elf_is_elf32 (grub_elf_t elf)
        {
          return elf->class == ELFCLASS32;
        }

-Hollis



