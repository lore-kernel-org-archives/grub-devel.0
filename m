Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CAZ5L-00035X-82
	for mharc-grub-devel@gnu.org; Thu, 23 Sep 2004 15:16:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CAZ5I-00034a-CS
	for grub-devel@gnu.org; Thu, 23 Sep 2004 15:16:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CAZ5F-00033k-1A
	for grub-devel@gnu.org; Thu, 23 Sep 2004 15:16:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CAZ5E-00033h-Uj
	for grub-devel@gnu.org; Thu, 23 Sep 2004 15:16:48 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CAYyf-00020W-51
	for grub-devel@gnu.org; Thu, 23 Sep 2004 15:10:01 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 8AA2F4041; Thu, 23 Sep 2004 21:09:59 +0200 (CEST)
Date: Thu, 23 Sep 2004 21:09:59 +0200
From: Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040923190959.GB17400@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040922210450.GA14377@artax.karlin.mff.cuni.cz>
	<87llf2m0pa.fsf@marco.marco-g.com>
	<20040922225346.GA24851@artax.karlin.mff.cuni.cz>
	<87sm99dun9.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87sm99dun9.fsf@marco.marco-g.com>
User-Agent: Mutt/1.5.6i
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
X-List-Received-Date: Thu, 23 Sep 2004 19:16:53 -0000

> Please don't forget that there are commands for normal mode and rescue
> mode.  And a module can register multiple commands.
> 

There will be no autoloading support for rescue mode commands. Rescue
mode should be totally under control of user, and not loading harmful
module can be important.

> > commands that not get autoload (and aren't registered):
> > It is misconfiguration of grub, when such command will be tried
> > frequently. So I think, we can probe such commands forever. (This allows
> > to copy module while grub is running, e.g. on network filesystem to
> > proper directory and then try the command once more.)
> 
> What do you mean?  You just load all modules once and if none of those
> have the command display an error.

Yes but I will not cache the error. So next time the command is
requested, I again read all modules and display error, that command was
not found.

> >> >     - Do we want to have automatic module loading hardcoded? Or should
> >> >       there be a generic interface, so some other module will drive
> >> >       automatic module loading?
> >> 
> >> I don't understand what you mean.
> > If somebody wants to implement different way of guessing module from
> > command name, he should hack normal.mod in first case, and create his
> > own module in second. The second case is probably useless, but I'm not
> > sure.
> 
> I don't like hardcoding that much.  IMHO it should be possible to
> throw another module in the directory and it just has to be loaded in
> any case.
> 
Yes, but I'm talking about autocmd patch. If there should be
autocmd.mod, or the automagic module loading should be hardcoded in
normal.mod (such that user has option only to turn it off), as it is
done in my patch.

> BTW, how do you deal with conflicts?  Or isn't that something that
> should be considered to prevent complexity.
> 
Hmm, I think, that there shouldn't be 2 commands of same name. Otherwise
user must load the correct module first. The second module will be
probably unusable then (because there will be no way to run the
conflicting command).

> >> > +
> >> > +  p = grub_strchr (env->value, '/');
> >> 
> >> Is this to look up filenames / devices?  In that case see the patch I
> >> applied today and the discussion about slashes in device names.   In
> >> that case you should do the same to make sure it works on all machines.
> >> 
> >
> > No, if there is no slash, the file is considered to live in directory
> > in variable 'prefix'. I think this could be changed to have './foo/baz'
> > notation for this in general. (for every file lookup, not only for this
> > case.)
> > If there will be no autocmd.lst, there will be no such lookup. (I
> > probably change meaning of autocmd variable, so user can turn on and off
> > automagic module loading.)
> 
> I don't think you should assume "./" is valid in any case.  But what I
> mean is that something like this is valid:
> 
> (/foo/bar)/baz
> 
> So a device with slashes should be valid.  That is something that we
> should care of in general.  But that is not just for this patch...
>

But here I know the path is 'absolute' if it contains slash somwhere, no
matter if it is in device name, or path. If there is no slash at all, It
is considered here as if $prefix/the_file_name was entered.
I only suggested that there may be shortcut for ${prefix}/relative_path
in form ./relative_path, but maybe it is only nonsencial overloading of
variable prefix.

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.72914725005



