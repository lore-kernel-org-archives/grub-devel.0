Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7akY-0002Fz-7t
	for mharc-grub-devel@gnu.org; Wed, 15 Sep 2004 10:27:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7akW-0002F3-7M
	for grub-devel@gnu.org; Wed, 15 Sep 2004 10:27:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7akV-0002Dy-AH
	for grub-devel@gnu.org; Wed, 15 Sep 2004 10:27:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7akV-0002Do-64
	for grub-devel@gnu.org; Wed, 15 Sep 2004 10:27:07 -0400
Received: from [207.217.120.149] (helo=asmtp-a063f33.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7aeg-0005WA-8B
	for grub-devel@gnu.org; Wed, 15 Sep 2004 10:21:06 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by asmtp-a063f33.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1C7aef-0000XA-LC
	for grub-devel@gnu.org; Wed, 15 Sep 2004 07:21:05 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <200409151138.19050.okuji@enbug.org>
References: <29337B5F-05EB-11D9-8F77-000A95A0560C@penguinppc.org>
	<873c1kri3q.fsf@marco.marco-g.com>
	<1095182110.16722.8.camel@localhost>
	<200409151138.19050.okuji@enbug.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <7AD23C34-0722-11D9-9BF3-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 15 Sep 2004 09:21:05 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec796be26576f246edde21b5472a476dd84b350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: [ppc patch] add "enter" command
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
X-List-Received-Date: Wed, 15 Sep 2004 14:27:08 -0000

On Sep 15, 2004, at 4:38 AM, Yoshinori K. Okuji wrote:

> On Tuesday 14 September 2004 19:15, Hollis Blanchard wrote:
>> Ah, when I saw "suspend" I thought you meant sleep. That might
>> confuse other users too...
>
> But "suspend" is compatible with Bash. "exit" is also acceptable, but 
> it
> sounds like you may not go back to GRUB. Please choose "suspend" or
> "exit". I like Bash-like naming.

Sure. However Marco pointed out that this should live in commands/ , 
and also should be a module... so I will resubmit later. I guess there 
should be a commands/powerpc/ieee1275 directory though, to allow 
multiple commands to implement "suspend" for different archs without 
conflicting?

For that matter why isn't "linux" in the commands directory?

-Hollis



