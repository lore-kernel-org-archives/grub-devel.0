Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CjhXo-00043f-PS
	for mharc-grub-devel@gnu.org; Wed, 29 Dec 2004 12:23:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CjhXe-00040i-MA
	for grub-devel@gnu.org; Wed, 29 Dec 2004 12:23:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CjhXc-0003yc-DD
	for grub-devel@gnu.org; Wed, 29 Dec 2004 12:23:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CjhXc-0003yL-2N
	for grub-devel@gnu.org; Wed, 29 Dec 2004 12:23:20 -0500
Received: from [209.86.89.65] (helo=smtpauth05.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CjhLx-0001bS-DA
	for grub-devel@gnu.org; Wed, 29 Dec 2004 12:11:17 -0500
Received: from [24.61.140.138] (helo=[192.168.1.101])
	by smtpauth05.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CjhLx-0000Rj-0r
	for grub-devel@gnu.org; Wed, 29 Dec 2004 12:11:17 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87acrxjqq2.fsf@marco.marco-g.com>
References: <87brceni14.fsf@marco.marco-g.com>
	<19294A70-595C-11D9-842B-000A95A0560C@penguinppc.org>
	<87acrxjqq2.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <A7D4F8A0-59BC-11D9-BAFD-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 29 Dec 2004 11:11:18 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79e0fa5cfcaa19a742a38bfdcf59717836350badd9bab72f9c350badd9bab72f9c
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
X-List-Received-Date: Wed, 29 Dec 2004 17:23:23 -0000

On Dec 29, 2004, at 5:20 AM, Marco Gerards wrote:
>>> Hollis, is the map call really required?  We can better go back to
>>> using grub_ieee1275_claim if it is not.  If it is required, do you
>>> have an idea of how to detect this?
>>
>> It is certainly required: how would you like it if you claimed some
>> memory to write to but it was never mapped?
>
> I assume it is mapped by claim.

If claim also called map, we would not have needed to add an explicit 
map call. See also the IEEE1275 description of "claim":
	Claim does not automatically create an address translation for the 
allocated resource.
	See 3.6.5.

> Anyway, yaboot does not use map and neither does linux, as it seems.

Linux does not because it terminates OF and takes over the MMU itself.

As for yaboot, it does not run on Old World Macintosh, and described in 
the thread starting at 
http://lists.gnu.org/archive/html/grub-devel/2004-09/msg00014.html, I 
needed to use map on Old World. If it is *only* needed on Old World, 
then we could add another flag to grub_ieee1275_flags.

>> There is a "real-mode?" configuration variable, but I think that just
>> specifies OF's translation mode, independent of the client's mode (see
>> the IEEE1275 PowerPC and CHRP bindings). Knowing the value of that
>> variable might be interesting but I wouldn't recommend changing it, as
>> Apple firmware in particular is known to die a horrible death by
>> mucking with one of those settings (I'm pretty sure it's 
>> "real-mode?").
>
> On my powerbook it is set to false, while it is set to true on the
> pegasos.  So what do you suggest?  Using map when it is set to false?

You said that both the PowerBook and the Pegasos work without the map 
call, so if the briQ works too then I think we should use the approach 
described above.

-Hollis



