Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GXJia-0005yj-Q4
	for mharc-grub-devel@gnu.org; Tue, 10 Oct 2006 11:40:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GXJiY-0005xe-JX
	for grub-devel@gnu.org; Tue, 10 Oct 2006 11:40:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GXJiV-0005uf-Px
	for grub-devel@gnu.org; Tue, 10 Oct 2006 11:40:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GXJiV-0005u7-7e
	for grub-devel@gnu.org; Tue, 10 Oct 2006 11:40:27 -0400
Received: from [66.111.4.25] (helo=out1.smtp.messagingengine.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GXJqJ-0007Xs-2P
	for grub-devel@gnu.org; Tue, 10 Oct 2006 11:48:31 -0400
Received: from db2.internal (db2.internal [10.202.2.12])
	by frontend1.messagingengine.com (Postfix) with ESMTP id A104CDB26FB;
	Tue, 10 Oct 2006 11:40:25 -0400 (EDT)
Received: from heartbeat2.messagingengine.com ([10.202.2.161])
	by db2.internal (MEProxy); Tue, 10 Oct 2006 11:40:28 -0400
X-Sasl-enc: BzrqJXmAev//jzwSZTvIorEX1kO600ZkrHTOKk1gOcGf 1160494826
Received: from basalt.austin.ibm.com (bi01p1.co.us.ibm.com [32.97.110.142])
	by mail.messagingengine.com (Postfix) with ESMTP id 88A534448;
	Tue, 10 Oct 2006 11:40:26 -0400 (EDT)
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <8764es1bib.fsf@xs4all.nl>
References: <Pine.LNX.4.64.0610100839080.598@boston.corp.fedex.com>
	<Pine.LNX.4.64.0610100901460.598@boston.corp.fedex.com>
	<1160447238.29722.4.camel@diesel>
	<Pine.LNX.4.64.0610101104160.598@boston.corp.fedex.com>
	<1160454731.32244.6.camel@diesel> <87ejtg1x3n.fsf@xs4all.nl>
	<Pine.LNX.4.64.0610101554340.28116@boston.corp.fedex.com>
	<8764es1bib.fsf@xs4all.nl>
Content-Type: text/plain
Date: Tue, 10 Oct 2006 10:40:21 -0500
Message-Id: <1160494821.1123.17.camel@basalt.austin.ibm.com>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.3 (2.6.3-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Cc: Jeff Chua <jchua@fedex.com>
Subject: Re: how to increase commandline size (patch + changelog)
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
X-List-Received-Date: Tue, 10 Oct 2006 15:40:30 -0000

On Tue, 2006-10-10 at 16:38 +0200, Marco Gerards wrote:
> 
> - Add some run-time argument to the loader to override the command
>   line length.  But I do not like this either because it allows
>   breaking the Linux boot protocol. 

What exactly happens if we give the kernel a longer cmdline than it
supports? Does it just truncate, or fail to boot?

Why not allow users to pass as much as they want, and just warn them if
it's >255?

-Hollis



