Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C436G-0005o1-Tu
	for mharc-grub-devel@gnu.org; Sun, 05 Sep 2004 15:54:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C436F-0005nw-Hm
	for grub-devel@gnu.org; Sun, 05 Sep 2004 15:54:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C436D-0005ni-PF
	for grub-devel@gnu.org; Sun, 05 Sep 2004 15:54:55 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C436D-0005nf-JX
	for grub-devel@gnu.org; Sun, 05 Sep 2004 15:54:53 -0400
Received: from [207.217.120.149] (helo=asmtp-a063f33.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C430q-0007bV-9d
	for grub-devel@gnu.org; Sun, 05 Sep 2004 15:49:22 -0400
Received: from user-0vvde38.cable.mindspring.com ([63.246.184.104]
	helo=[192.168.0.6])
	by asmtp-a063f33.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1C430o-0007cC-Rx
	for grub-devel@gnu.org; Sun, 05 Sep 2004 12:49:18 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87k6v9xdu4.fsf@marco.marco-g.com>
References: <5E93E1B4-FBD5-11D8-806D-000A95A0560C@penguinppc.org>
	<87acwafjfc.fsf@marco.marco-g.com>
	<A329F3C8-FD5F-11D8-9CDE-000A95A0560C@penguinppc.org>
	<87k6v9xdu4.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <A1A36924-FF74-11D8-A573-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 5 Sep 2004 14:49:00 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79c81d78e257bf802135641362757e4eb1350badd9bab72f9c350badd9bab72f9c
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
X-List-Received-Date: Sun, 05 Sep 2004 19:54:55 -0000

On Sep 5, 2004, at 4:30 AM, Marco Gerards wrote:
>
>> FYI, the linux loader didn't need any modifications other than adding
>> a "map" call-method in addition to the current "claim".
>
> Perhaps it would be better to change claim so it checks for a buggy
> claim.  What do you think about that?

What do you mean by "buggy claim"? There are two operations
you must perform before using memory: claim, which notifies other 
potential users (e.g OF or the Linux kernel) that those physical 
addresses are in use; and map, which allows us to actually touch those 
addresses we claimed.

IEEE1275 Appendix A's description of "claim" states this explicitly: 
"Claim does not automatically create an address translation for the 
allocated resource. See 3.6.5". The reason that confuses me is that 
3.6.5's description of claim says the first argument is a "virtual" 
address...

Ah. The trouble may be that there are two "claim" words. One is 
generic, and one is a method of of the MMU package. I suspect the MMU's 
claim will both reserve and map the region requested. I'll try this out 
later, or maybe tomorrow...

-Hollis



