Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GYVGU-0006Ma-Ua
	for mharc-grub-devel@gnu.org; Fri, 13 Oct 2006 18:12:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GYVGT-0006MF-6p
	for grub-devel@gnu.org; Fri, 13 Oct 2006 18:12:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GYVGR-0006Lm-Ee
	for grub-devel@gnu.org; Fri, 13 Oct 2006 18:12:24 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GYVGR-0006Lj-C1
	for grub-devel@gnu.org; Fri, 13 Oct 2006 18:12:23 -0400
Received: from [66.111.4.25] (helo=out1.smtp.messagingengine.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GYVOy-0001vH-PB
	for grub-devel@gnu.org; Fri, 13 Oct 2006 18:21:12 -0400
Received: from db2.internal (db2.internal [10.202.2.12])
	by frontend1.messagingengine.com (Postfix) with ESMTP id D8A64DB218E
	for <grub-devel@gnu.org>; Fri, 13 Oct 2006 18:12:21 -0400 (EDT)
Received: from heartbeat2.messagingengine.com ([10.202.2.161])
	by db2.internal (MEProxy); Fri, 13 Oct 2006 18:12:24 -0400
X-Sasl-enc: nEkefloG9YuHyLToviBlPS+Io6l48ViposS0TjAWXIxO 1160777544
Received: from basalt.austin.ibm.com (bi01p1.co.us.ibm.com [32.97.110.142])
	by mail.messagingengine.com (Postfix) with ESMTP id 28944BB6A
	for <grub-devel@gnu.org>; Fri, 13 Oct 2006 18:12:24 -0400 (EDT)
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <5FF10AD5-EFA2-4BE6-9F4F-F51CECB45B3D@gmail.com>
References: <1160768651.21017.39.camel@basalt.austin.ibm.com>
	<5CF1F36C-E30B-4950-AF47-9C8CB5274863@gmail.com>
	<1160772909.21017.48.camel@basalt.austin.ibm.com>
	<5FF10AD5-EFA2-4BE6-9F4F-F51CECB45B3D@gmail.com>
Content-Type: text/plain
Date: Fri, 13 Oct 2006 17:12:14 -0500
Message-Id: <1160777534.21017.51.camel@basalt.austin.ibm.com>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.3 (2.6.3-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: Re: multiboot for PowerPC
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
X-List-Received-Date: Fri, 13 Oct 2006 22:12:25 -0000

On Fri, 2006-10-13 at 16:18 -0500, Andrei E. Warkentin wrote:
> 
> > I don't intend to put any Open Firmware information into the
> multiboot
> > structure, since OF will still be live when the OS is executed.
> 
> Ah okay, so just store the OF entry pointer or EFI system table with  
> key-value. Okay. That makes sense. 

Actually, even better would be to preserve it just as if firmware had
loaded the OS directly. For PowerPC, that means maintaining the entry
vector in GPR5. This way, OSs don't need to know anything about
multiboot at all (the embedded multiboot header is another
conversation).

-Hollis



