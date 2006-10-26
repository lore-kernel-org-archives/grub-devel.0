Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GdBND-00089d-JL
	for mharc-grub-devel@gnu.org; Thu, 26 Oct 2006 15:58:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GdBNB-00089B-2i
	for grub-devel@gnu.org; Thu, 26 Oct 2006 15:58:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GdBN7-00087g-LG
	for grub-devel@gnu.org; Thu, 26 Oct 2006 15:58:40 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GdBN7-00087W-Hy
	for grub-devel@gnu.org; Thu, 26 Oct 2006 15:58:37 -0400
Received: from [66.111.4.26] (helo=out2.smtp.messagingengine.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GdBN7-00005S-N0
	for grub-devel@gnu.org; Thu, 26 Oct 2006 15:58:37 -0400
Received: from db2.internal (db2.internal [10.202.2.12])
	by frontend1.messagingengine.com (Postfix) with ESMTP id 124ADDBA0CA
	for <grub-devel@gnu.org>; Thu, 26 Oct 2006 15:58:36 -0400 (EDT)
Received: from heartbeat1.messagingengine.com ([10.202.2.160])
	by db2.internal (MEProxy); Thu, 26 Oct 2006 15:58:38 -0400
X-Sasl-enc: k6AkgMUa9s8Ei2SjmpOErC6KPks8ykDURgQ+MAJwymJy 1161892718
Received: from basalt.austin.ibm.com (bi01p1.co.us.ibm.com [32.97.110.142])
	by mail.messagingengine.com (Postfix) with ESMTP id 2C5CF1D367
	for <grub-devel@gnu.org>; Thu, 26 Oct 2006 15:58:38 -0400 (EDT)
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Thu, 26 Oct 2006 14:58:35 -0500
Message-Id: <1161892715.17811.33.camel@basalt.austin.ibm.com>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.3 (2.6.3-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: some multiboot2 comments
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
X-List-Received-Date: Thu, 26 Oct 2006 19:58:41 -0000

http://grub.enbug.org/MultibootDraft

I'm looking at implementing this now.

Module:
Because of the 'length' field in the tag header, the 'reserved' field
isn't actually needed. The 'length' field makes every one of these tag
structures inherently variably sized. Any data added later to this tag
will be skipped over by the reader.

Memory Map:
I'm not sure if we need this. The OS can get this information from
firmware (e.g. BIOS e820 map or Open Firmware) as easily as we can,
right? In general, I don't think we should convert firmware information
into the multiboot structure.

-Hollis



