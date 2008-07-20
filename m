Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKfRs-0006ev-IT
	for mharc-grub-devel@gnu.org; Sun, 20 Jul 2008 16:24:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKfRr-0006bj-0C
	for grub-devel@gnu.org; Sun, 20 Jul 2008 16:24:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKfRp-0006XV-7h
	for grub-devel@gnu.org; Sun, 20 Jul 2008 16:24:02 -0400
Received: from [199.232.76.173] (port=57012 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKfRp-0006XE-2m
	for grub-devel@gnu.org; Sun, 20 Jul 2008 16:24:01 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:35579)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KKfRo-0006PE-Nz
	for grub-devel@gnu.org; Sun, 20 Jul 2008 16:24:01 -0400
Received: by ti-out-0910.google.com with SMTP id u5so589719tia.10
	for <grub-devel@gnu.org>; Sun, 20 Jul 2008 13:23:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=E+uQiGJuC4ed1bUPk9/W5671FV0WNIEXNSRTXmiJ6YU=;
	b=EDEPlKdkuNa5Ehh1oQIw3VLGI041FuW9cGEHfel4uGiJRgYpf7i/QDBy/GTQvCT6QV
	XAVLqYs5azPx1RMissLfflM6wxigIBwwdMxLvPGQsnIx9TlyamGiiLQVEMWUbR6n+/pp
	G2w1RD8JvymVIcoLWcraZ3dAJvstwBsEMZJSM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=khVuMjQNAflb2mDh53BuhZqGgNjsvtDLHKGLq/ZhDD/4jUqfwdLFay85EX2eCYjycy
	ocQV794FTnrkdzY/m8nP4zzL8d1JC60v/7p6D4E+KuySlT7jlYcmYQLQ/rn6ADegnmIe
	l38ZjTgsmEdKGteXucN0ETY/Y/Yu69NPPsmH4=
Received: by 10.110.7.18 with SMTP id 18mr2832682tig.32.1216585437875;
	Sun, 20 Jul 2008 13:23:57 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 20 Jul 2008 13:23:57 -0700 (PDT)
Message-ID: <ca0f59980807201323m72cd2765x8df9542a214da37c@mail.gmail.com>
Date: Mon, 21 Jul 2008 04:23:57 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <873am4ias5.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807061729s1c0c0ea4se8558e1cac7f8ed6@mail.gmail.com>
	<873am4ias5.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Idea: elimination of the normal mode (revised version)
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
X-List-Received-Date: Sun, 20 Jul 2008 20:24:03 -0000

On Mon, Jul 21, 2008 at 4:02 AM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Hi,
>
> Bean <bean123ch@gmail.com> writes:
>
>> First of all, we can still keep rescue and normal command. But instead
>> of depending on normal.mod, normal command depends on module arg,
>> which is an option parser. Also, these two type of commands are of the
>> same command set. In fact, module arg is implemented as a pre parser,
>> which goes through the list of arguments and extract the options. In
>> the case of rescue command, the pre parser field is null, which means
>> it wants to parse options itself.
>
> pre parser?

Maybe not the best word, the idea is that normal command is just like
rescue command, except that it goes through an extra parser that
convert options to grub_arg_list.

>
>> Then, I think of a new structure to represent all configurable
>> handlers of grub. Different types of handler have different fields,
>> but they all share a command header:
>
> What is a handler and what are its responsibilities?

Actually, handler is a genetic term. For terminal, there is grub_term.
For video, there is grub_video_adapter. They're similar in operation.
For example, there can have multiple objects, but only one is active,
they all have basic field like init, fini, next, name. They can be
handled by the same function. I also extend this concept to other
objects, like script engine, console and menu interface.

>
>> struct grub_handler
>> {
>>   .next,
>>   .name,
>>   .init,
>>   .fini
>> };
>>
>> Same type of handlers are linked together. We first define an enum to
>> list all types. For example:
>>
>> enum {
>>   GRUB_HANDLER_INPUT,
>>   GRUB_HANDLER_OUTPUT,
>>   GRUB_HANDLER_CONSOLE,
>>   GRUB_HANDLER_MENU,
>>   GRUB_HANDLER_SCRIPT,
>>   GRUB_HANDLER_NUM
>> };
>>
>> Then, we define an array to point to the head of handler linked list:
>> grub_handler[GRUB_HANDLER_NUM];
>>
>> Head is the default selection. When we insert a new handler module, it
>> would automatically become the new default, although we can switch
>> back to old handler using a command.
>>
>> Here are more details about different handlers:
>>
>> input:
>> This is the input component of terminal:
>>
>> struct grub_handler_input
>> {
>>   .next,
>>   .name,
>>   .init,
>>   .fini,
>>   .checkkey,
>>   .getkey
>>   .flags,
>> };
>>
>> output:
>> This is the output component of terminal:
>>
>> struct grub_handler_output
>> {
>>   .next,
>>   .name,
>>   .init,
>>   .fini,
>>   .putchar,
>>   .getcharwidth,
>>   .getxy,
>>   .gotoxy,
>>   .cls,
>>   .setcolorstate,
>>   .setcursor,
>>   .flags,
>> };
>
> Sometimes the input and output are tightly coupled.  How do you want
> to handle this?

Some module can export both input and output handler, like serial. But
some only export input (like atkeyboard), or output (gfxterm).

>
>> console interface:
>> It represent the grub console, users type commands and execute them
>> line by line.
>>
>> struct grub_handler_console
>> {
>>   .next,
>>   .name,
>>   .init,
>>   .fini,
>>   .run
>> };
>>
>> menu interface:
>> It represent the menu, users select a menu item and execute it.
>>
>> struct grub_handler_menu
>> {
>>   .next,
>>   .name,
>>   .init,
>>   .fini,
>>   .run
>> };
>>
>> script engine:
>> It's responsible for parsing config file to get the menu list, and
>> execution of commands.
>>
>> struct grub_handler_script
>> {
>>   .next,
>>   .name,
>>   .init,
>>   .fini,
>>   .readconfig
>>   .getmenu
>>   .execute
>> };
>
> What I had in mind was a twofold.  I wrote a parser part that actually
> parses the script and code to manage the AST and to execute it.  It
> would be easy to extend the current design with other languages.
> Although I think we should not add more than one to SVN, otherwise it
> will become bloated.

Right, but actually, there are already two script engine existing. One
is the normal bash-like parser, another is the command line scanner in
the rescue mode.

>
>> The handlers are independent of each other. When they need something,
>> they called specific function of the default handler. For example, to
>> read a key from the console, we can use
>> grub_handler[GRUB_HANDLER_INPUT]->getkey. Also, to get the list of
>> items to be displayed on screen, the menu handler can call
>> grub_handler[GRUB_HANDLER_SCRIPT]->getmenu.
>
> How does this differ from what we have now?  You can register all
> kinds of objects and deregister them.

Yes, handler is just objects, but they share common fields, so that we
can handle them together, other than writing different code for
different object.


-- 
Bean


