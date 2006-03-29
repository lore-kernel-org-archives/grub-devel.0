Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FOPtN-0005BO-F7
	for mharc-grub-devel@gnu.org; Tue, 28 Mar 2006 20:54:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FOPtL-0005BB-R4
	for grub-devel@gnu.org; Tue, 28 Mar 2006 20:54:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FOPtH-00059M-6Y
	for grub-devel@gnu.org; Tue, 28 Mar 2006 20:54:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FOPtH-000595-0s
	for grub-devel@gnu.org; Tue, 28 Mar 2006 20:54:31 -0500
Received: from [209.86.89.67] (helo=smtpauth07.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FOPv7-0000A4-Du
	for grub-devel@gnu.org; Tue, 28 Mar 2006 20:56:25 -0500
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth07.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1FOPtB-0000VW-Oe
	for grub-devel@gnu.org; Tue, 28 Mar 2006 20:54:25 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <87fyl2600n.fsf@xs4all.nl>
References: <87mzfaucv9.fsf@hardknott.home.whinlatter.ukfsn.org>
	<78dd8feceb07f278c681b8dca5906864@penguinppc.org>
	<87fyl2600n.fsf@xs4all.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <830c4ac4258875ba352bb56a51d89a84@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 28 Mar 2006 19:54:28 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79b6e6f8124216f0546dd99847d666067c350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [patch] Distribute grub-install.in for powerpc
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
X-List-Received-Date: Wed, 29 Mar 2006 01:54:36 -0000

On Mar 28, 2006, at 9:51 AM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> On Mar 28, 2006, at 3:39 AM, Roger Leigh wrote:
>>
>>> The attached patch distributes grub-install.in for powerpc.
>>
>> Thanks for the patch! However, don't we want to distribute
>> grub-install, not grub-install.in?
>
> We distribute it for the PC already, so I think we can better do the
> same for the PPC.  So for consistency reasons we either have to
> include it, or remove the other.
>
> I think we should distribute all sourcefiles so people can reproduce
> everything.  Besides that, grub-install depends on how you configure
> GRUB.  Because of that reason we should not distribute it.

Oh, I thought we were talking about "make install". I guess we're 
talking about "make dist". Carry on...

-Hollis



