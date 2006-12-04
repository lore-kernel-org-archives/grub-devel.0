Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GrKMy-0007p8-Ti
	for mharc-grub-devel@gnu.org; Mon, 04 Dec 2006 15:24:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GrKMw-0007n7-U8
	for grub-devel@gnu.org; Mon, 04 Dec 2006 15:24:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GrKMv-0007m4-7e
	for grub-devel@gnu.org; Mon, 04 Dec 2006 15:24:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GrKMu-0007m1-Sk
	for grub-devel@gnu.org; Mon, 04 Dec 2006 15:24:53 -0500
Received: from [194.109.24.36] (helo=smtp-vbr16.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GrKMu-0004m9-HG
	for grub-devel@gnu.org; Mon, 04 Dec 2006 15:24:52 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr16.xs4all.nl (8.13.8/8.13.8) with ESMTP id kB4KOnJc065965
	for <grub-devel@gnu.org>; Mon, 4 Dec 2006 21:24:49 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1163545104.12931.49.camel@basalt>
	<200611250525.00823.okuji@enbug.org> <877ixa2rwd.fsf@xs4all.nl>
	<200612021827.31945.okuji@enbug.org>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 04 Dec 2006 21:35:38 +0100
In-Reply-To: <200612021827.31945.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sat, 2 Dec 2006 18:27:31 +0100")
Message-ID: <873b7v2ycl.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: multiboot2: make multiboot header optional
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
X-List-Received-Date: Mon, 04 Dec 2006 20:24:55 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Saturday 02 December 2006 17:18, Marco Gerards wrote:
>> What is the problem with typing?  I do not think this is really
>> complex?
>
> Weird. It was _you_ who pointed out that specifying tags would be annoying on 
> the IRC...

I am all for something that is simple.  Initially it looked like
Hollis' proposal was more complex, but IIRC he mentioned he wanted to
work on making this easier to use.  Isn't this what he did?  Or did I
misunderstand something?  If someone (Hollis in this case) thinks I am
wrong and comes with a good argumentation, I am always willing to
change my opinion.

>> And this is just in the initial stage of the implementation 
>> of an operating system.  I don't think this is a problem, I think
>> something that is clear from the context, which is the case in Hollis'
>> proposal will prevent such errors.
>
> I do think it is a problem. Whether it is a small portion in OS development or 
> not does not matter. If it is problematic, it is.
>
> Reversely, I ask you a question. What is the real advantage in using tags in a 
> Multiboot header?

Actually, Hollis tried to proof we do not need a header at all.  I
personally find this an interesting option to discuss.

>>From my point of view, it is not necessarily very extensible or flexible, as 
> our experience shows that changes to the Multiboot header are rarely demanded 
> (so far, only once, IIRC).
>
>> > How to abbreviate information does not matter. When one implements an OS,
>> > she must put the definition at somewhere anyway. Even if we provide a
>> > sample implementation, not all people won't use it, because there are
>> > various assemblers and compilers. For example, if our example is for GNU
>> > as, nasm users won't use it. So the spec must be simple.
>>
>> Can't this be done with nasm?
>
> Don't take my words literaly. I just put nasm as an example. There are plenty 
> of different languages, and would you like to provide sample code for _all_ 
> languages in the world?

No, but in that other case the header can't be generated and it will
be harder.  But I think we have to optimize for the common case.

--
Marco



