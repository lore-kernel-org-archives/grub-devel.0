Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CAT1Q-00034K-Mq
	for mharc-grub-devel@gnu.org; Thu, 23 Sep 2004 08:48:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CAT1P-00034B-1t
	for grub-devel@gnu.org; Thu, 23 Sep 2004 08:48:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CAT1O-00033r-5i
	for grub-devel@gnu.org; Thu, 23 Sep 2004 08:48:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CAT1O-00033o-1f
	for grub-devel@gnu.org; Thu, 23 Sep 2004 08:48:26 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CASvA-0007E6-Th
	for grub-devel@gnu.org; Thu, 23 Sep 2004 08:42:01 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id B8DEA89A3
	for <grub-devel@gnu.org>; Thu, 23 Sep 2004 14:41:59 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 09591-06 for <grub-devel@gnu.org>;
	Thu, 23 Sep 2004 14:41:56 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id A0F8F8996
	for <grub-devel@gnu.org>; Thu, 23 Sep 2004 14:41:56 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 4C7CEC045
	for <grub-devel@gnu.org>; Thu, 23 Sep 2004 14:41:56 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040922210450.GA14377@artax.karlin.mff.cuni.cz>
	<87llf2m0pa.fsf@marco.marco-g.com>
	<20040922225346.GA24851@artax.karlin.mff.cuni.cz>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 23 Sep 2004 12:42:02 +0000
In-Reply-To: <20040922225346.GA24851@artax.karlin.mff.cuni.cz> (Tomas
	Ebenlendr's message of "Thu, 23 Sep 2004 00:53:46 +0200")
Message-ID: <87sm99dun9.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: automagic module loading - normal commands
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
X-List-Received-Date: Thu, 23 Sep 2004 12:48:27 -0000

Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz> writes:

> no autocmd.lst:
> I can then write same information in module directly, as there is
> written the module name and its dependencies. So I will not run
> initialization of unwanted (and possibly harmfull) module. All
> not-loaded modules will then be read and seeked for that information. If
> specified command will be found, module gets loaded.

IMHO that is the best way to do this as well.  In an addition to this
you could have a look at the module that has the same name as the
command first.

Please don't forget that there are commands for normal mode and rescue
mode.  And a module can register multiple commands.

> commands that not get autoload (and aren't registered):
> It is misconfiguration of grub, when such command will be tried
> frequently. So I think, we can probe such commands forever. (This allows
> to copy module while grub is running, e.g. on network filesystem to
> proper directory and then try the command once more.)

What do you mean?  You just load all modules once and if none of those
have the command display an error.

>> >     - Do we want to have automatic module loading hardcoded? Or should
>> >       there be a generic interface, so some other module will drive
>> >       automatic module loading?
>> 
>> I don't understand what you mean.
> If somebody wants to implement different way of guessing module from
> command name, he should hack normal.mod in first case, and create his
> own module in second. The second case is probably useless, but I'm not
> sure.

I don't like hardcoding that much.  IMHO it should be possible to
throw another module in the directory and it just has to be loaded in
any case.

BTW, how do you deal with conflicts?  Or isn't that something that
should be considered to prevent complexity.

>> > 	  Or from *.c (by preprocessing and greping, such as symbols
>> > 	  are from *.h)
>> > 	  Or else way?
>> 
>> Perhaps by grepping for register_command or so?  But as I said IMHO
>> autocmd.lst is not the right thing to do.
> Specific section in elf header will probably need the same input. As I
> said, I don't want to initialize module, because it can be harmful, or
> time-consuming, so I need to dig (or read from *.rmk) the information
> about commands, that current module provides.

Ok.

>
>> > +
>> > +  p = grub_strchr (env->value, '/');
>> 
>> Is this to look up filenames / devices?  In that case see the patch I
>> applied today and the discussion about slashes in device names.   In
>> that case you should do the same to make sure it works on all machines.
>> 
>
> No, if there is no slash, the file is considered to live in directory
> in variable 'prefix'. I think this could be changed to have './foo/baz'
> notation for this in general. (for every file lookup, not only for this
> case.)
> If there will be no autocmd.lst, there will be no such lookup. (I
> probably change meaning of autocmd variable, so user can turn on and off
> automagic module loading.)

I don't think you should assume "./" is valid in any case.  But what I
mean is that something like this is valid:

(/foo/bar)/baz

So a device with slashes should be valid.  That is something that we
should care of in general.  But that is not just for this patch...

> Sory for GCS-errors. As you see, this patch i wrote in june. I re-post
> it here because discusion about this died, and I had no time.

No problem.

Thanks,
Marco



