Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CJIuX-000305-Mk
	for mharc-grub-devel@gnu.org; Sun, 17 Oct 2004 17:49:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CJIuV-0002zp-B1
	for grub-devel@gnu.org; Sun, 17 Oct 2004 17:49:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CJIuU-0002zO-GC
	for grub-devel@gnu.org; Sun, 17 Oct 2004 17:49:50 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CJIuU-0002zL-Dh
	for grub-devel@gnu.org; Sun, 17 Oct 2004 17:49:50 -0400
Received: from [207.217.120.254] (helo=invasion.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CJIms-0005WI-8X
	for grub-devel@gnu.org; Sun, 17 Oct 2004 17:41:58 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by invasion.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1CJImq-0006gt-M5
	for grub-devel@gnu.org; Sun, 17 Oct 2004 14:41:56 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <200410172230.34551.okuji@enbug.org>
References: <20041016004802.GA13232@miracle> <87mzynj9ak.fsf@marco.marco-g.com>
	<28ED5A02-1F85-11D9-8A15-000A95A0560C@penguinppc.org>
	<200410172230.34551.okuji@enbug.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <5BD7DB0A-2085-11D9-8A15-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 17 Oct 2004 16:41:52 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7905d0edd980d1e1ffdf8ac4821088a09f350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: [ppc patch] ASFLAGS and CFLAGS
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
X-List-Received-Date: Sun, 17 Oct 2004 21:49:51 -0000

On Oct 17, 2004, at 3:30 PM, Yoshinori K. Okuji wrote:

> On Saturday 16 October 2004 17:07, Hollis Blanchard wrote:
>> - COMMON_ASFLAGS contains C-specific flags (-nostdinc -fno-builtin)
>
> -fno-builtin is meaningless, but -nostdinc is not. Note that we use cpp
> for assembly preprocessing.

Do you use "#include <file-living-in-/usr/include>" in an assembly file?

-Hollis



