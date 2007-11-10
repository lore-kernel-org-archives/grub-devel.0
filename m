Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IquE5-0005a8-4G
	for mharc-grub-devel@gnu.org; Sat, 10 Nov 2007 12:34:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IquE3-0005ZU-Mg
	for grub-devel@gnu.org; Sat, 10 Nov 2007 12:34:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IquE2-0005Yy-8g
	for grub-devel@gnu.org; Sat, 10 Nov 2007 12:34:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IquE2-0005Ye-0e
	for grub-devel@gnu.org; Sat, 10 Nov 2007 12:34:30 -0500
Received: from smtp-vbr4.xs4all.nl ([194.109.24.24])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1IquE0-0000gn-1L
	for grub-devel@gnu.org; Sat, 10 Nov 2007 12:34:29 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr4.xs4all.nl (8.13.8/8.13.8) with ESMTP id lAAHYPZ7046974
	for <grub-devel@gnu.org>; Sat, 10 Nov 2007 18:34:26 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980707311310k402a851ew9e5aac020a473ee3@mail.gmail.com>
	<871welan0k.fsf@xs4all.nl>
	<ca0f59980708021110u23c89db6n82078ddd9aa9a972@mail.gmail.com>
	<87bqdp942j.fsf@xs4all.nl>
	<ca0f59980708021152m2a4d212dpb84ecdc8c9f94731@mail.gmail.com>
	<873az18z2n.fsf@xs4all.nl>
	<ca0f59980708021906m6260e390m9c060c136b052e8f@mail.gmail.com>
	<87tzrh6o7z.fsf@xs4all.nl>
	<ca0f59980708030136hafbb0b8r27922dc932b8ad23@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sat, 10 Nov 2007 18:35:00 +0100
In-Reply-To: <ca0f59980708030136hafbb0b8r27922dc932b8ad23@mail.gmail.com>
	(bean123ch@gmail.com's message of "Fri, 3 Aug 2007 16:36:39 +0800")
Message-ID: <87bqa2dmwr.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: NTFS file system driver (update 4)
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
X-List-Received-Date: Sat, 10 Nov 2007 17:34:31 -0000

Bean <bean123ch@gmail.com> writes:

> On 8/3/07, Marco Gerards <mgerards@xs4all.nl> wrote:
>> Bean <bean123ch@gmail.com> writes:
>>
>> > On 8/3/07, Marco Gerards <mgerards@xs4all.nl> wrote:
>> >> Bean <bean123ch@gmail.com> writes:
>> >>
>> >> >> If you make these two changes and send in the patch, I'll commit the
>> >> >> patch.
>> >> >>
>> >> >
>> >> > Ok, this is the new patch.
>> >>
>> >> Committed.
>> >>
>> >
>> > Thanks, but i don't see fs/ntfs.c in the cvs, do you forget to add it ?
>>
>> Yes, I forgot it, but now it is really committed.
>>
>> > As ntfs driver is done, i start to work on the scripting support. Does
>> > the parser in the previous test program ok ?
>>
>> To be honest, I just didn't find the time yet :(.
>>
>> Actually, I hoped you could first update the other patch regarding
>> scripting.  There was one part of the patch I didn't like.  If you can
>> take that out, at least the other parts can be committed without much
>> of a problem.
>
> Which part ? Do you mean the new lexer code in grub_script_yylex2 ?

Yes.

>> About that other parser file?  Personally I don't like it if you would
>> start from working from scratch on the parser.  The way ASTs and stuff
>> are build now is just fine, although not perfect.  However, if you
>> improve the current parsing rules that would be great.  I do not have
>> much time today, so if I will not have the time today, I'll try to
>> look after this weekend.
>>
>
> Yes, we can just use the parsing rules, AST and related stuff will
> remain the same.
>
> But I think the lexer code need to be changed, the current lexer will
> break the following token:
>
> "aa$BB"
>
> into aa and $BB, but in fact, it should act as one.

I will look into this problem soon.  At the time I just ignored it to
speed up the implementation, sorry for that.

Do you object if the other part is applied?  I would appreciate it if
you had the time to make a new patch...

--
Marco



