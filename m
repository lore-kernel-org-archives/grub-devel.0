Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CjWll-0000il-2H
	for mharc-grub-devel@gnu.org; Wed, 29 Dec 2004 00:53:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CjWlj-0000iK-33
	for grub-devel@gnu.org; Wed, 29 Dec 2004 00:53:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CjWlh-0000hI-6G
	for grub-devel@gnu.org; Wed, 29 Dec 2004 00:53:09 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CjWlh-0000h8-2k
	for grub-devel@gnu.org; Wed, 29 Dec 2004 00:53:09 -0500
Received: from [209.86.89.67] (helo=smtpauth07.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CjWZ5-0003gO-I6
	for grub-devel@gnu.org; Wed, 29 Dec 2004 00:40:07 -0500
Received: from [24.61.140.138] (helo=[192.168.1.101])
	by smtpauth07.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CjWZ4-0000M5-CH
	for grub-devel@gnu.org; Wed, 29 Dec 2004 00:40:06 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87brceni14.fsf@marco.marco-g.com>
References: <87brceni14.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <19294A70-595C-11D9-842B-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 28 Dec 2004 23:40:07 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7992818c54b47d8782901cc1883c84cd1e350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.61.140.138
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
X-List-Received-Date: Wed, 29 Dec 2004 05:53:11 -0000

On Dec 28, 2004, at 5:02 PM, Marco Gerards wrote:
>
> Some minutes ago I have committed a patch that removes the stack
> initialization code.  This seems to work perfectly fine for both the
> PegasosII and the newworld mac.  This was required for loading linux
> on the PegasosII.  Without this change linux crashed when decompressing
> itself.  It's ok for me to restore this code when the problem is
> found.  But at the moment this seems like a fine fix.

I would still like to have some idea of the problem we're avoiding. We 
*were* using an 8KB stack (which seems like a lot). Now we use whatever 
firmware gave us. Firmware is required by spec (8.2.2 of the PowerPC 
IEEE1275 binding) to give us at least a 32KB stack, but of course we 
cannot guarantee that all implementations do this correctly. It is 
possible that Linux's gunzip code requires a stack greater than 8KB, 
and that would be good to know (and comment). Would you mind testing 
the old code with larger stack sizes and see if that matters?

I said earlier that I didn't think the old stack initialization code 
was correct, but now I think it may be ok. I have never seen use of the 
"la" mnemonic, but it might do what we want here.

> Only one problem remains for loading linux on the PegasosII.  The
> grub_claimmap call fails because the map fails.  I think this is
> because the firmware already maps the memory.

You can verify this by consulting the "translations" property of 
/chosen/mmu if I recall correctly.

> Hollis, is the map call really required?  We can better go back to
> using grub_ieee1275_claim if it is not.  If it is required, do you
> have an idea of how to detect this?

It is certainly required: how would you like it if you claimed some 
memory to write to but it was never mapped?

There is a "real-mode?" configuration variable, but I think that just 
specifies OF's translation mode, independent of the client's mode (see 
the IEEE1275 PowerPC and CHRP bindings). Knowing the value of that 
variable might be interesting but I wouldn't recommend changing it, as 
Apple firmware in particular is known to die a horrible death by 
mucking with one of those settings (I'm pretty sure it's "real-mode?").

-Hollis



