Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jRCgF-000252-Bb
	for mharc-grub-devel@gnu.org; Wed, 22 Apr 2020 06:32:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58016)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jRCgC-00020W-PG
 for grub-devel@gnu.org; Wed, 22 Apr 2020 06:32:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jRCgB-0002aQ-BB
 for grub-devel@gnu.org; Wed, 22 Apr 2020 06:32:31 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:54655)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jRCgA-0001rZ-Tj
 for grub-devel@gnu.org; Wed, 22 Apr 2020 06:32:30 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48500 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1950312AbgDVKKf (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 22 Apr 2020 12:10:35 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 22 Apr 2020 12:10:31 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Hans Ulrich Niedermann <hun@n-dimensional.de>
Cc: grub-devel@gnu.org
Subject: Re: 119 grub commands not documented in grub.texi
Message-ID: <20200422101031.axc2drbjtuuwupks@tomti.i.net-space.pl>
References: <20200418125312.2c32c52c@infty.fritz.box>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200418125312.2c32c52c@infty.fritz.box>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/22 06:32:24
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 22 Apr 2020 10:32:33 -0000

Hi Hans,

On Sat, Apr 18, 2020 at 12:53:12PM +0200, Hans Ulrich Niedermann wrote:
> Hi,
>
> I have noticed that there are two commands documented in grub.texi
> which appear not to occur anywhere within the grub source code:
> 'pxe_unload' and 'uppermem'.
>
>     @node pxe_unload
>     @subsection pxe_unload
>
>     @deffn Command pxe_unload
>     Unload the PXE environment (@pxref{Network}).
>
>     This command is only available on PC BIOS systems.
>     @end deffn
>
> However, judging from the source code ("git grep pxe_unload"),
> pxe_unload is not available at all, so the documentation is wrong when
> it claims that the command were available on PC BIOS systems.
>
> Should 'pxe_unload' be removed from grub.texi, or does it need a notice
> that there are plans to implement it?

If it is not implemented please drop it.

> Regarding 'uppermem', there is only
>
>     @node uppermem
>     @subsection uppermem
>
>     This command is not yet implemented for GRUB 2, although it is planned.
>
> This may be a valid state for the "uppermem" command.

Probably it is a remnant from ancient times. Please drop it too.

> So far for those two commands.
>
> Then, a bit more surprisingly, there appear to be 119 (yes, more than
> 100) grub commands which are registered within the grub source code but
> are not documented within grub.texi.
>
>   * When do I count a command as documented in grub.texi?
>     Every @node/@subsection in a "@section * commands" of
>     "@chapter Commands".
>
>   * What do I count as a command registered within grub source?
>     Whatever string appears as the first argument in a call to any of
>     the following functions:
>
>       * grub_register_command
>       * grub_register_command_p1
>       * grub_register_extcmd

At first sight it makes sense...

> Some of these undocumented commands look like they could be relatively
> easily be grouped into a @section and described there (e.g. the 'break',
> 'continue', 'exit', 'return' commands for a group of shell like
> commands, maybe together with '[').

OK...

> I am absolutely certain that I will not find the time to write useful
> documentation for a significant portion of these undocumented commands
> within the grub 2.06 release timeframe (i.e. until June 2020), or even
> just determine which ones I think actually need to or should be
> documented publically.

Sure thing! This can be long term effort if you want to do that.

> So if someone wants their favourite commands documented for 2.06, they
> will need to write that documentation themselves. I will just try to
> add tentative documentation for @command{module2} and
> @command{multiboot2} so that booting of a multiboot2 kernel will at
> least be mentioned in grub.texi at all.

Works for me...

> If you want me to, I can submit a patch for the check-commands.py

I cannot find check-commands.py, anyway...

> script to autogenerate a list of undocumented commands which should be
> documented which can then be auto-included in grub.texi and appear in
> the generated 'grub.info'. This would give a reader of the grub manual
> at least the knowledge that those command actually exist, and could be
> coupled with a call for help documenting those commands right inside
> grub.texi itself.

That would be perfect. Especially if it appears in 2.06 release.

Thank you for doing this work!

Daniel

