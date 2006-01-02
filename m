Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EtVvb-0003hN-Bi
	for mharc-grub-devel@gnu.org; Mon, 02 Jan 2006 15:05:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EtVvZ-0003gW-E7
	for grub-devel@gnu.org; Mon, 02 Jan 2006 15:05:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EtVvV-0003fO-V0
	for grub-devel@gnu.org; Mon, 02 Jan 2006 15:05:07 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EtVvV-0003fK-B3
	for grub-devel@gnu.org; Mon, 02 Jan 2006 15:05:05 -0500
Received: from [209.86.89.65] (helo=elasmtp-kukur.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EtVwb-0000aw-LK
	for grub-devel@gnu.org; Mon, 02 Jan 2006 15:06:13 -0500
Received: from [63.246.184.80] (helo=[192.168.0.100])
	by elasmtp-kukur.atl.sa.earthlink.net with asmtp (Exim 4.34)
	id 1EtVts-0001Nb-UV
	for grub-devel@gnu.org; Mon, 02 Jan 2006 15:03:25 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <87bqyu5xf4.fsf@xs4all.nl>
References: <247878a1a3ba32e60a89ff5f7a9272ab@penguinppc.org>
	<87slst871q.fsf@xs4all.nl>
	<a564c1d26ef2b0298483ba6952786faf@penguinppc.org>
	<87mzie5zc0.fsf@xs4all.nl>
	<2a1f26550bcf5fa3c91fa4f9342b8267@penguinppc.org>
	<87bqyu5xf4.fsf@xs4all.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <3db920de53672a5a46ebe46ecbec9b37@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 2 Jan 2006 14:03:26 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7954d08a68201bb7cd4508b5440ba9e5f0350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [patch] memory commands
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
X-List-Received-Date: Mon, 02 Jan 2006 20:05:10 -0000

On Jan 2, 2006, at 11:53 AM, Marco Gerards wrote:

> How about trap?  I didn't understand that part.  In that case you
> write the trap instruction to that address?  Shouldn't you flush the
> instruction cache in that case?

Yes, and I do.

> Have you considered adding a feature so instead of an address a symbol
> name can be used? :-)

So far I haven't wanted a feature like that, but in the future it could 
be added.

-Hollis



