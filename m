Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7QfY-00032k-6p
	for mharc-grub-devel@gnu.org; Tue, 14 Sep 2004 23:41:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7QfV-00032O-NO
	for grub-devel@gnu.org; Tue, 14 Sep 2004 23:41:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7QfU-000323-17
	for grub-devel@gnu.org; Tue, 14 Sep 2004 23:41:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7QfT-000320-Uq
	for grub-devel@gnu.org; Tue, 14 Sep 2004 23:41:15 -0400
Received: from [207.217.120.131] (helo=asmtp-a063f29.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7QZe-000863-8t
	for grub-devel@gnu.org; Tue, 14 Sep 2004 23:35:14 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by asmtp-a063f29.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1C7QZd-0007OJ-Kx
	for grub-devel@gnu.org; Tue, 14 Sep 2004 20:35:13 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87y8jcq2z1.fsf@marco.marco-g.com>
References: <0DAD4FE3-05EC-11D9-8F77-000A95A0560C@penguinppc.org>
	<87y8jcq2z1.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <413DB568-06C8-11D9-9FA6-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 14 Sep 2004 22:35:14 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7964cefb3b7e38c89d3406b0594cdb4051350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: [ppc patch] fix grub_ofconsole_cls on Old World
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
X-List-Received-Date: Wed, 15 Sep 2004 03:41:18 -0000

On Sep 14, 2004, at 10:34 AM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> 	(grub_ofconsole_cls): instead of ^L, use an ANSI escape sequence and
>> 	grub_gotoxy(0,0) manually.
>
> What I did is correct according to IEEE 1275, IIRC.

Remember that there is no guarantee any particular IEEE1275 
implementation has followed all of the IEEE1275 spec. *Particularly* on 
Old World Macintosh.

> I assume you are
> using a terminal emulator that connects to your mac using a serial
> line.  So in this case we are fixing GRUB to behave like what your
> terminal emulator expects, instead of the ANSI subset used by IEEE
> 1275.  Am I correct?

Hrm, it seems you are correct.

When I enter ^L in a bash shell and log the output, I see that it has 
really emitted "^[[H^[[J". When I print ^L from GRUB, I see that it has 
really emitted ^L.

'screen' is the only convenient terminal emulator for me, and when it 
receives ^L it apparently doesn't do anything (it does correctly 
interpret the ANSI sequence above). However, when I use minicom, the 
screen clears correctly with ^L. I'm willing to bet that minicom also 
correctly interprets the ANSI sequence.

> It would be better to have something like a simple termcap database in
> GRUB.  It could be very simple, I think.
[snip]
> Is this idea I have crazy and is there another way to do this?

You're scaring me. :) It would be nice to allow screen to work, but at 
the cost of implementing termcap in a bootloader? I think it could be 
put on the "known bugs" list and addressed later.

Isn't it worth it to require ANSI support for now, which increases the 
number of working terminal emulators? We already depend on ANSI for 
moving the cursor at least. If you do end up implementing a termcap 
(which I do think is extreme), all ANSI dependencies could be fixed at 
once.

-Hollis



