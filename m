Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CAF80-0001uA-5k
	for mharc-grub-devel@gnu.org; Wed, 22 Sep 2004 17:58:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CAF7x-0001te-V0
	for grub-devel@gnu.org; Wed, 22 Sep 2004 17:58:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CAF7x-0001tL-CC
	for grub-devel@gnu.org; Wed, 22 Sep 2004 17:58:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CAF7x-0001tI-86
	for grub-devel@gnu.org; Wed, 22 Sep 2004 17:58:17 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CAF1Z-0004C1-Sz
	for grub-devel@gnu.org; Wed, 22 Sep 2004 17:51:42 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 6EE9B84B1
	for <grub-devel@gnu.org>; Wed, 22 Sep 2004 23:51:41 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 08504-05 for <grub-devel@gnu.org>;
	Wed, 22 Sep 2004 23:51:39 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 3D9F384A9
	for <grub-devel@gnu.org>; Wed, 22 Sep 2004 23:51:39 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id E332AC046
	for <grub-devel@gnu.org>; Wed, 22 Sep 2004 23:51:38 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: grub-devel@gnu.org
References: <20040922210450.GA14377@artax.karlin.mff.cuni.cz>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 22 Sep 2004 21:51:45 +0000
In-Reply-To: <20040922210450.GA14377@artax.karlin.mff.cuni.cz> (Tomas
	Ebenlendr's message of "Wed, 22 Sep 2004 23:04:50 +0200")
Message-ID: <87llf2m0pa.fsf@marco.marco-g.com>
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
X-List-Received-Date: Wed, 22 Sep 2004 21:58:18 -0000

Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz> writes:

> I want to do better my autocmd patch. Now it reads file autocmd.lst in
> root directory. (this can be changed via variable 'autocmd'). I have
> following questions:
>     - Do we want to have special file like autocmd.lst? Or
>       to 'probe' all modules: read a module, and read from some special
>       elf section supported commands? Or both? (Or other way to decide
>       which module to load?)

I think a autocmd.lst file is not that nice.  In that case you would
have to add every module manually to it.

Here are some comments.  I did not read the patch in detail so I
missed a lot I wanted to ask you about, I guess.

Did you make sure commands that did not get autoloaded won't we
automatically removed?  Or doesn't that ever happen?

>     - Do we want to have automatic module loading hardcoded? Or should
>       there be a generic interface, so some other module will drive
>       automatic module loading?

I don't understand what you mean.

> 	  Or from *.c (by preprocessing and greping, such as symbols
> 	  are from *.h)
> 	  Or else way?

Perhaps by grepping for register_command or so?  But as I said IMHO
autocmd.lst is not the right thing to do.

> I can implement any solution. Just feel free and say your opinion about
> this. (And other things that you like/dislike on the patch.)

Cool!

> Here is current version: (warning patch may be not aplicable, see date of
> files, to know version of grub).

Ok.

> +static grub_autocmd_list_t * grub_autocmd_list = 0;

Can you remove the space for grub_autocmd_list?

> +  char *cmdname = 0, *modulename = 0, *pos, *end;

Can you split this up?

> +	  /* Not goto failed. Preserve old setting here.  */

After 'failed.' two spaces.  We use spacing as used in the USE (AFAIK).

> +grub_autocmd_set (struct grub_env_var * env)

The space before env.

> +  char * prefix = grub_env_get("prefix");

char *prefix = grub_env_get ("prefix");

> +
> +  p = grub_strchr (env->value, '/');

Is this to look up filenames / devices?  In that case see the patch I
applied today and the discussion about slashes in device names.   In
that case you should do the same to make sure it works on all machines.

> +    return grub_autocmd_read(env->value, grub_autocmd_count < 0);

Missing space.

> +  char * fname;

char *fname;

> +  grub_register_variable_hook("autocmd", 0, grub_autocmd_set);

> +    grub_env_set("autocmd",fname);

Missing space.

> +  grub_register_variable_hook("autocmd", 0, 0);

...

> +  grub_autocmd_read(0, 0);

...

Thanks,
Marco



