Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C1yDC-0002gA-QX
	for mharc-grub-devel@gnu.org; Mon, 30 Aug 2004 22:17:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C1yDB-0002fv-0D
	for grub-devel@gnu.org; Mon, 30 Aug 2004 22:17:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C1yD9-0002fj-Ar
	for grub-devel@gnu.org; Mon, 30 Aug 2004 22:17:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C1yD9-0002fg-8F
	for grub-devel@gnu.org; Mon, 30 Aug 2004 22:17:27 -0400
Received: from [207.217.120.254] (helo=invasion.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C1y8H-0006hI-EG
	for grub-devel@gnu.org; Mon, 30 Aug 2004 22:12:25 -0400
Received: from user-0vvde38.cable.mindspring.com ([63.246.184.104]
	helo=[192.168.0.6])
	by invasion.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1C1y8G-0000LA-PF; Mon, 30 Aug 2004 19:12:24 -0700
In-Reply-To: <87llfwwqgc.fsf@marco.marco-g.com>
References: <842B9E25-FA16-11D8-A0F6-000A95A0560C@penguinppc.org>
	<87llfwwqgc.fsf@marco.marco-g.com>
Mime-Version: 1.0 (Apple Message framework v619)
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <2B66FF58-FAF3-11D8-89E9-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 30 Aug 2004 21:12:11 -0500
To: Marco Gerards <metgerards@student.han.nl>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79864f876eb8caddbc1c60ccff5673c491350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.104
Cc: grub-devel@gnu.org
Subject: Re: patch for PPC Old World Macintosh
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
X-List-Received-Date: Tue, 31 Aug 2004 02:17:29 -0000

On Aug 30, 2004, at 11:17 AM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
> Did you had the chance to test your code on a new world mac?  If not,
> I will do so.

I haven't, no.

> I see that you are claiming all memory available.  This is really nice
> but we need to consider two things when doing this.
>
> 1) It all needs to be freed.  Currently I did not free the claimed
>    memory (shame on me).

Could this can be done by walking the grub_mm_regions allocated via 
grub_mm_init_region() and freeing them one by one? I guess we only want 
to release the memory just before launching a kernel, so even if the 
memory is still "in use" by GRUB code it should be safe to give it up.

> 2) The linux loader claims some memory and want it to be mapped on the
>    address on which the kernel was linked.  If all memory is claimed
>    already this will not work.

Hmm. I think the i386 loader doesn't worry about such things, but 
rather loads the kernel in a fixed region?

One easy possibility is this: don't reserve all memory at all. Instead 
reserve a fixed amount that we know we need, and if a kernel wants to 
be loaded there then fail. Since the kernel load address doesn't change 
often we can probably find a spot that's both big enough for GRUB and 
doesn't conflict.

What is the advantage of giving more memory to grub_mm_init_region() 
anyways? If it's not very important (e.g. a small performance 
improvement when loading a file from a filesystem) then I think we can 
agree that avoiding conflict with the kernel is more important...

-Hollis



