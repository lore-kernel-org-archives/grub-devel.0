Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7lw0-00019J-SJ
	for mharc-grub-devel@gnu.org; Wed, 15 Sep 2004 22:23:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7lvz-00018Y-4K
	for grub-devel@gnu.org; Wed, 15 Sep 2004 22:23:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7lvy-00017m-2s
	for grub-devel@gnu.org; Wed, 15 Sep 2004 22:23:42 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7lvx-00017f-Ut
	for grub-devel@gnu.org; Wed, 15 Sep 2004 22:23:42 -0400
Received: from [207.217.120.149] (helo=asmtp-a063f33.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7lqG-0004fI-Or
	for grub-devel@gnu.org; Wed, 15 Sep 2004 22:17:48 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by asmtp-a063f33.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1C7b5x-0000DU-UM
	for grub-devel@gnu.org; Wed, 15 Sep 2004 07:49:18 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <20040915143713.GA15563@openbios.org>
References: <29337B5F-05EB-11D9-8F77-000A95A0560C@penguinppc.org>
	<873c1kri3q.fsf@marco.marco-g.com>
	<1095182110.16722.8.camel@localhost>
	<200409151138.19050.okuji@enbug.org>
	<7AD23C34-0722-11D9-9BF3-000A95A0560C@penguinppc.org>
	<20040915143713.GA15563@openbios.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <5F0519DA-0726-11D9-9BF3-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 15 Sep 2004 09:48:56 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7989d5404a5eb294c1d83b6a99f24829d4350badd9bab72f9c350badd9bab72f9c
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
X-List-Received-Date: Thu, 16 Sep 2004 02:23:43 -0000

On Sep 15, 2004, at 9:37 AM, Stefan Reinauer wrote:

> * Hollis Blanchard <hollis@penguinppc.org> [040915 16:21]:
>> Sure. However Marco pointed out that this should live in commands/ ,
>> and also should be a module... so I will resubmit later. I guess there
>> should be a commands/powerpc/ieee1275 directory though, to allow
>> multiple commands to implement "suspend" for different archs without
>> conflicting?
>
> what about a generic commands/ieee1275 directory? These commands should
> be the same on all openfirmware based platforms, ie sparc, arm, ...

Yup, agreed. Should it turn out later that any ieee1275 arch needs 
special treatment, a commands/<arch>/ieee1275 dir can be created, and 
let the Makefiles sort out which one to use...

-Hollis



