Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D4BUF-0008GC-7W
	for mharc-grub-devel@gnu.org; Thu, 24 Feb 2005 00:24:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D4BPx-00074D-An
	for grub-devel@gnu.org; Thu, 24 Feb 2005 00:20:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D4BPp-00071P-EA
	for grub-devel@gnu.org; Thu, 24 Feb 2005 00:19:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D4BPk-0006sK-7B
	for grub-devel@gnu.org; Thu, 24 Feb 2005 00:19:52 -0500
Received: from [209.86.89.69] (helo=smtpauth09.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D4ArW-0002IQ-Vl
	for grub-devel@gnu.org; Wed, 23 Feb 2005 23:44:31 -0500
Received: from [63.246.184.80] (helo=[192.168.0.100])
	by smtpauth09.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1D4ArW-0006gD-MK
	for grub-devel@gnu.org; Wed, 23 Feb 2005 23:44:30 -0500
Mime-Version: 1.0 (Apple Message framework v619.2)
In-Reply-To: <873bvryvba.fsf@marco.marco-g.com>
References: <20050213165452.GA4503@miracle> <87mzu8tiid.fsf@marco.marco-g.com>
	<5c9273e9e7f6eba181c088feaedb314c@penguinppc.org>
	<87mzu7arut.fsf@marco.marco-g.com>
	<ffb5c18aeb08310b033413d1452373ae@penguinppc.org>
	<87fyzxy0gg.fsf@marco.marco-g.com>
	<6e5dae65f19717cef397b85f4b268e72@penguinppc.org>
	<873bvryvba.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <fa28ad6289475850c8455a5fd7f9c0ea@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 23 Feb 2005 22:44:31 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619.2)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec795507a07906e3cc24c7432d5db35ed897350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [patch] set prefix on PPC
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
X-List-Received-Date: Thu, 24 Feb 2005 05:24:29 -0000

On Feb 20, 2005, at 11:50 AM, Marco Gerards wrote:
>>
>> If a user installs GRUB now with this bootargs patch, then later if we
>> wish to add a debug option with "fancy parser" they will no longer be
>> able to boot, as the syntax will change.
>>
>> Now: "boot grubof hd0,6"
>> Later: "boot grubof prefix=hd0,6 debug=all"
>
> I do not like the prefix= syntax.  What I want is:
>
> Now: "boot grubof (hd0,6)"
> Later: "boot grubof (hd0,6) --debug=all"
>
>> Users trying to boot with the old syntax will fail.
>
> In my case it will still work. :)

In your case we are stuck with an inflexible syntax forever. There is a 
reason that commandline tools use named switches, and do not require 
them in any particular order.

-Hollis



