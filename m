Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CroyF-00060Y-Mg
	for mharc-grub-devel@gnu.org; Thu, 20 Jan 2005 21:56:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CroyB-0005yY-PG
	for grub-devel@gnu.org; Thu, 20 Jan 2005 21:56:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Croy5-0005v8-ID
	for grub-devel@gnu.org; Thu, 20 Jan 2005 21:56:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Croy3-0005rx-D6
	for grub-devel@gnu.org; Thu, 20 Jan 2005 21:56:11 -0500
Received: from [209.86.89.64] (helo=smtpauth04.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CrocO-0007bl-7V
	for grub-devel@gnu.org; Thu, 20 Jan 2005 21:33:48 -0500
Received: from [63.246.184.147] (helo=[192.168.0.3])
	by smtpauth04.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CrocO-0006bY-0x
	for grub-devel@gnu.org; Thu, 20 Jan 2005 21:33:48 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <200501191106.58793.okuji@enbug.org>
References: <1D080FCA-64FE-11D9-B21C-000A95A0560C@penguinppc.org>
	<200501181636.09127.okuji@enbug.org>
	<B018C3A0-69BD-11D9-8405-000A95A0560C@penguinppc.org>
	<200501191106.58793.okuji@enbug.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <E15C7179-6B54-11D9-B730-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Thu, 20 Jan 2005 20:33:48 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7951cf09d58dce9c1c7a0cdf8964582934350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.147
Subject: Re: device syntax again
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
X-List-Received-Date: Fri, 21 Jan 2005 02:56:21 -0000

On Jan 19, 2005, at 4:06 AM, Yoshinori K. Okuji wrote:
>
> For instance, when I installed Debian GNU/Linux into my iBook, all I 
> had
> to learn was how to boot a CD-ROM from Open Firmware (pressing 'c' or
> something like that). The other dirty jobs were done by yaboot and
> ybin. So I didn't need to learn anything about the device syntax.

In my proposal, _you can still do that_.

> The reason why I know Open Firmware somehow is simply because I studied
> it intentionally when Gordon and I were thinking of porting GRUB to
> other architectures (and I played Open Firmware with SparcStation and
> PowerBook). For most people, there is no reason why they must learn
> Open Firmware.

I agree, there is no reason. But people who want to can, and will enjoy 
the benefits.

> Don't worry. I have experience with large systems, and I take it into
> account. I think using disk labels is a good answer for your question.

Glad to hear it.

Please understand: I am not requiring users to learn the device tree. I 
am asking that users who already know the device tree can use it more 
easily. You can still hold down the 'c' key and never worry about it

The 'alias' suggestion is not bad, but it is one extra annoyance. "You 
can use Open Firmware device names in GRUB, unless they contain a 
comma. If they contain a comma, you must create an alias first." I see 
that as an implementation detail that users shouldn't have to think 
about.

-Hollis



