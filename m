Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CkwQf-0003bx-6m
	for mharc-grub-devel@gnu.org; Sat, 01 Jan 2005 22:29:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CkwQb-0003br-BC
	for grub-devel@gnu.org; Sat, 01 Jan 2005 22:29:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CkwQa-0003be-Rd
	for grub-devel@gnu.org; Sat, 01 Jan 2005 22:29:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CkwQa-0003bb-P2
	for grub-devel@gnu.org; Sat, 01 Jan 2005 22:29:12 -0500
Received: from [209.86.89.68] (helo=smtpauth08.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CkwF6-00038e-EL
	for grub-devel@gnu.org; Sat, 01 Jan 2005 22:17:20 -0500
Received: from [63.246.184.147] (helo=[192.168.0.3])
	by smtpauth08.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CkwF6-0006dL-0f
	for grub-devel@gnu.org; Sat, 01 Jan 2005 22:17:20 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <94D2F302-5C36-11D9-96F9-000A95A0560C@penguinppc.org>
References: <87brceni14.fsf@marco.marco-g.com>
	<19294A70-595C-11D9-842B-000A95A0560C@penguinppc.org>
	<87acrxjqq2.fsf@marco.marco-g.com>
	<A7D4F8A0-59BC-11D9-BAFD-000A95A0560C@penguinppc.org>
	<94D2F302-5C36-11D9-96F9-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <BA7DF590-5C5E-11D9-96F9-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 1 Jan 2005 19:36:30 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79f6e97a7c467c0a98f11da826bd41511b350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.147
Subject: Re: Claim on IEEE1275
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
X-List-Received-Date: Sun, 02 Jan 2005 03:29:13 -0000

On Jan 1, 2005, at 2:49 PM, Hollis Blanchard wrote:
>
> I've tested this patch (attached to prevent line-wrapping) on the 
> briQ, but there's some other problem (not caused by the patch) that 
> hangs after "boot". I'm not going to test Old World now, as there are 
> some more fundamental problems there.

It has been pointed out to me that a simpler fix would just be to 
ignore map failures. That sounds better to me... we *are* supposed to 
use map, but the first 32 MB or so are probably already mapped anyways 
on most systems.

Likely the error occurs because "map" is meaningless in real-mode, and 
Codegen chose to return an error in this case. I was told an 
implementation in real-mode *may* provide an mmu node, so things seem 
rather open-ended in this situation.

The patch I sent earlier may get us into trouble if we want to load 
things on New World that happen to fall outside the already-mapped 
region (like large ramdisks). I think a better plan would be:
1) only call map in virtual mode
2) *and* ignore map errors. We could report them as warnings in a 
verbose mode for remote debugging.

-Hollis



