Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D0PT8-0006CV-T3
	for mharc-grub-devel@gnu.org; Sun, 13 Feb 2005 14:31:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D0PT4-0006BL-3T
	for grub-devel@gnu.org; Sun, 13 Feb 2005 14:31:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D0PP0-0004vg-7X
	for grub-devel@gnu.org; Sun, 13 Feb 2005 14:27:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D0POv-0004oI-7E
	for grub-devel@gnu.org; Sun, 13 Feb 2005 14:27:25 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D0Ouc-0001L0-Cl
	for grub-devel@gnu.org; Sun, 13 Feb 2005 13:56:06 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id DFB459455
	for <grub-devel@gnu.org>; Sun, 13 Feb 2005 19:56:05 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 05881-06 for <grub-devel@gnu.org>;
	Sun, 13 Feb 2005 19:56:03 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id BEE3E98BF
	for <grub-devel@gnu.org>; Sun, 13 Feb 2005 19:56:03 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 7BB77C048
	for <grub-devel@gnu.org>; Sun, 13 Feb 2005 19:56:03 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050207121011.GC1380@mjk.myfqdn.de> <42077EA1.5090403@list.ru>
	<200502081420.43561.okuji@enbug.org> <4208E717.9040205@list.ru>
	<87650yonaj.fsf@marco.marco-g.com> <420D2B3B.9040702@list.ru>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 13 Feb 2005 18:56:16 +0000
In-Reply-To: <420D2B3B.9040702@list.ru> (Serbinenko Vladimir's message of
	"Fri, 11 Feb 2005 23:01:31 +0100")
Message-ID: <87ekfkthkf.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Scripting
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
X-List-Received-Date: Sun, 13 Feb 2005 19:31:43 -0000

Serbinenko Vladimir <serbinenko.vova@list.ru> writes:

>>- Why does everything happen with strings?
>>
> Because environment variables are the strings and it's not really
> needed to convert them (excluding the calculating)

Personally I don't like it too much.  I prefer keeping such
information in a struct or so.  You could how it in a string, but in
that case I would not use string operations that much.

>>- Why are that many functions duplicated? (for example
>>  grub_bash_dupstr).
>>
>>
>>
> In this case I just forgot about grub_strdup. But some other functions
> have (nerly) the same names that string function but are adapted for
> scripting (ex: grub_bash_strchr)

What is the difference with grub_strchr and grub_bash_strchr?  The
names give me the impression they are similar.

One this about the `grub_bash_' prefix.  I think it is a bit confusing
because the syntax is bash like, it is not bash.  I would prefer a
grub_script_ or grub_scripting_ prefix.

>> - What is that huge table with operators?
>>
> It's used to determinate which operator to execute (see
> grub_bash_find_oper and grub_bash_eval_arith)

Ok.

>>What kind of parser is it?
>>
>>
> It's a direct parser with aritmetic subparser. Main parser is
> grub_bash_execute, arithmetic subparser is grub_bash_eval_arith.
> grub_bash_execute determinates the special cases (loops,conditions,
> functions,...) for other cases (commands,assignments, function calling)
> it calls grub_bash_split_tokens, grub_bash_expand_braces and
> grub_bash_expand_dollar
>
>>  I have never seen this in a top-down or bottom-up parser I have
>>  studied.
> I don't like to write the things reffering every time to algorithm.
> Genereally I take some ideas and I write myself, at my own.

What do you mean?

The problem is that I like proven concepts.  And when you use a
commonly known parser design many people will be able to understand
it.  To me this is REALLY important.  I wonder what other developers
think of that.

>>So can you explain what
>>  happens when executing a script?  First you load the file.  Do you
>>  parse it, make pcode of it, run it directly?
>>
> For the files I use grub_bash_exec_file. Only thing it does is
> reading a file line by line and calling grub_bash_execute

So you run it while parsing, ok.

>>  How about error
>>  handling?
>>
> For now the problem is that not all posiible syntax errors are handled
> correctly and more return checks have to be written. But first I'll write
> line counting (only grub_bash_execute, grub_bash_list_execute and
> grub_command_execute are affected)

Ok.  Error handling is often not implemented in small parsers because
it can be really hard.  Don't forget error handling is really
important.  Syntax errors should not make the parser crash, hang,
etc.  Producing the right error and handling it right so GRUB remains
in a valid state, etc is a difficult task, I think.

Thanks,
Marco



