Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GuT3F-0002ne-Cp
	for mharc-grub-devel@gnu.org; Wed, 13 Dec 2006 07:17:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GuT3E-0002nZ-02
	for grub-devel@gnu.org; Wed, 13 Dec 2006 07:17:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GuT3C-0002n9-Nl
	for grub-devel@gnu.org; Wed, 13 Dec 2006 07:17:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GuT3C-0002n5-Jd
	for grub-devel@gnu.org; Wed, 13 Dec 2006 07:17:30 -0500
Received: from [194.109.24.31] (helo=smtp-vbr11.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GuT3C-00005G-Do
	for grub-devel@gnu.org; Wed, 13 Dec 2006 07:17:30 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr11.xs4all.nl (8.13.8/8.13.8) with ESMTP id kBDCHQIo058038
	for <grub-devel@gnu.org>; Wed, 13 Dec 2006 13:17:27 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1163545104.12931.49.camel@basalt>
	<200611250525.00823.okuji@enbug.org> <877ixa2rwd.fsf@xs4all.nl>
	<200612021827.31945.okuji@enbug.org> <873b7v2ycl.fsf@xs4all.nl>
	<1165345752.11779.44.camel@basalt>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 13 Dec 2006 13:28:38 +0100
In-Reply-To: <1165345752.11779.44.camel@basalt> (Hollis Blanchard's message of
	"Tue, 05 Dec 2006 13:09:11 -0600")
Message-ID: <878xhc0ykp.fsf@xs4all.nl>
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
X-List-Received-Date: Wed, 13 Dec 2006 12:17:32 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> On Mon, 2006-12-04 at 21:35 +0100, Marco Gerards wrote:
>> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
>> 
>> > On Saturday 02 December 2006 17:18, Marco Gerards wrote:
>> >> What is the problem with typing?  I do not think this is really
>> >> complex?
>> >
>> > Weird. It was _you_ who pointed out that specifying tags would be
>> annoying on 
>> > the IRC...
>> 
>> I am all for something that is simple.  Initially it looked like
>> Hollis' proposal was more complex, but IIRC he mentioned he wanted to
>> work on making this easier to use.  Isn't this what he did?  Or did I
>> misunderstand something?  If someone (Hollis in this case) thinks I am
>> wrong and comes with a good argumentation, I am always willing to
>> change my opinion.
>
> I already illustrated how easy it is:
>         MB_HEADER()
>         MB_START_TAGS()
>         MB_LOADADDR(0x1234)
>         MB_ENTRYADDR(0x1234)
>         MB_END_TAGS()
>
> Please explain if you think this it too difficult.

You are missing my point, I said I agree with you.  Or am I
misunderstanding you?

--
Marco



