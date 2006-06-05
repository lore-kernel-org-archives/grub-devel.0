Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FnKWL-0004zo-Ah
	for mharc-grub-devel@gnu.org; Mon, 05 Jun 2006 15:13:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FnKWJ-0004zM-K6
	for grub-devel@gnu.org; Mon, 05 Jun 2006 15:13:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FnKWH-0004yR-35
	for grub-devel@gnu.org; Mon, 05 Jun 2006 15:13:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FnKWG-0004yN-VR
	for grub-devel@gnu.org; Mon, 05 Jun 2006 15:13:44 -0400
Received: from [66.111.4.27] (helo=out3.smtp.messagingengine.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FnKdT-00008q-Q8
	for grub-devel@gnu.org; Mon, 05 Jun 2006 15:21:11 -0400
Received: from frontend3.internal (frontend3.internal [10.202.2.152])
	by frontend1.messagingengine.com (Postfix) with ESMTP id AAA5CD697DB
	for <grub-devel@gnu.org>; Mon,  5 Jun 2006 15:13:42 -0400 (EDT)
Received: from heartbeat2.messagingengine.com ([10.202.2.161])
	by frontend3.internal (MEProxy); Mon, 05 Jun 2006 15:13:45 -0400
X-Sasl-enc: dML7MzG1USQcE/IdDfhWsCXFEkBQ0g+zyX2xkMNK/oBw 1149534825
Received: from basalt-009053041185.austin.ibm.com (pixpat.austin.ibm.com
	[192.35.232.241])
	by mail.messagingengine.com (Postfix) with ESMTP id 082A524BE
	for <grub-devel@gnu.org>; Mon,  5 Jun 2006 15:13:44 -0400 (EDT)
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200606052104.02333.okuji@enbug.org>
References: <200606052104.02333.okuji@enbug.org>
Content-Type: text/plain
Date: Mon, 05 Jun 2006 14:14:04 -0500
Message-Id: <1149534845.19111.72.camel@basalt.austin.ibm.com>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.1 (2.6.1-1.fc5.2) 
Content-Transfer-Encoding: 7bit
Subject: Re: 1-based partition numbering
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
X-List-Received-Date: Mon, 05 Jun 2006 19:13:47 -0000

On Mon, 2006-06-05 at 21:04 +0200, Yoshinori K. Okuji wrote:
> So I have changed the partition numbering to 1-based. The strategy is that we 
> use 1-based only for the string representation of a device, while keeping 
> 0-based internally. I think this is more intuitive for hacking. I assume that 
> I have modified all relevant parts, but I might have missed some parts. If 
> you find anything not working well, let me know.

If I understand correctly, that means a user will specify "(hd,1)" to
mean "the first partition on device 'hd'", where they used to specify
"(hd,0)"?

I'm very happy to see that; I agree with the decision. However, I was a
bit surprised as well. I haven't been following grub-devel that closely
recently, but I didn't see any proposal about it. Did I miss it?

-Hollis



