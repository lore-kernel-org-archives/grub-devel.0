Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C43zV-0003Hy-AN
	for mharc-grub-devel@gnu.org; Sun, 05 Sep 2004 16:52:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C43zT-0003G5-Bk
	for grub-devel@gnu.org; Sun, 05 Sep 2004 16:51:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C43zR-0003F6-NI
	for grub-devel@gnu.org; Sun, 05 Sep 2004 16:51:59 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C43zR-0003F3-KT
	for grub-devel@gnu.org; Sun, 05 Sep 2004 16:51:57 -0400
Received: from [207.217.120.133] (helo=asmtp-a063f31.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C43tn-0007Jk-PM
	for grub-devel@gnu.org; Sun, 05 Sep 2004 16:46:08 -0400
Received: from user-0vvde38.cable.mindspring.com ([63.246.184.104]
	helo=[192.168.0.6])
	by asmtp-a063f31.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1C43tn-0007Gk-B6
	for grub-devel@gnu.org; Sun, 05 Sep 2004 13:46:07 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87n004wiv7.fsf@marco.marco-g.com>
References: <5E93E1B4-FBD5-11D8-806D-000A95A0560C@penguinppc.org>
	<87acwafjfc.fsf@marco.marco-g.com>
	<A329F3C8-FD5F-11D8-9CDE-000A95A0560C@penguinppc.org>
	<87k6v9xdu4.fsf@marco.marco-g.com>
	<A1A36924-FF74-11D8-A573-000A95A0560C@penguinppc.org>
	<87n004wiv7.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <932A11CA-FF7C-11D8-A573-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 5 Sep 2004 15:45:51 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79eb10b896bfa1e9f6cf5558e61ebe5767350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.104
Subject: Re: Open Firmware: claiming and mapping memory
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
X-List-Received-Date: Sun, 05 Sep 2004 20:51:59 -0000

On Sep 5, 2004, at 3:39 PM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> Ah. The trouble may be that there are two "claim" words. One is
>> generic, and one is a method of of the MMU package. I suspect the
>> MMU's claim will both reserve and map the region requested. I'll try
>> this out later, or maybe tomorrow...
>
> Perhaps I mixed up those two.  But because the current code works for
> me, that means claim does map the memory.

But does the current code work for you when you comment out the BAT 
initialization?

(I was just speculating about two similar but different claim commands 
before; I need to look into it more.)

-Hollis



