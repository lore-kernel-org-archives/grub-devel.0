Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jRL3z-0001GG-6L
	for mharc-grub-devel@gnu.org; Wed, 22 Apr 2020 15:29:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45180)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <hun@n-dimensional.de>) id 1jRL3u-0001E3-UU
 for grub-devel@gnu.org; Wed, 22 Apr 2020 15:29:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <hun@n-dimensional.de>) id 1jRL3s-0003gt-V7
 for grub-devel@gnu.org; Wed, 22 Apr 2020 15:29:34 -0400
Received: from mailout03.mx.bawue.net ([193.7.176.64]:47517)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hun@n-dimensional.de>)
 id 1jRL3q-0003Mb-PD
 for grub-devel@gnu.org; Wed, 22 Apr 2020 15:29:32 -0400
Received: from infty.fritz.box (p5B0825D9.dip0.t-ipconnect.de [91.8.37.217])
 (Authenticated sender: pdim@bawue.de)
 by smtp.bawue.net (Postfix) with ESMTPSA id C3A24205BD
 for <grub-devel@gnu.org>; Wed, 22 Apr 2020 21:29:14 +0200 (CEST)
Date: Wed, 22 Apr 2020 21:29:13 +0200
From: Hans Ulrich Niedermann <hun@n-dimensional.de>
To: grub-devel@gnu.org
Subject: Re: 119 grub commands not documented in grub.texi
Message-ID: <20200422212913.67453657@infty.fritz.box>
In-Reply-To: <20200422101031.axc2drbjtuuwupks@tomti.i.net-space.pl>
References: <20200418125312.2c32c52c@infty.fritz.box>
 <20200422101031.axc2drbjtuuwupks@tomti.i.net-space.pl>
X-Mailer: Claws Mail 3.17.5 (GTK+ 2.24.32; x86_64-redhat-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanner: SAV Dynamic Interface 2.6.0, Engine: 3.77.1, SAV: 5.74
 (8B47E652) on relay01.mx.bawue.net using milter-sssp 0.1.0
X-Virus-Scan: Found to be clean.
Received-SPF: pass client-ip=193.7.176.64; envelope-from=hun@n-dimensional.de;
 helo=mailout03.mx.bawue.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/22 15:29:18
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Received-From: 193.7.176.64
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
X-List-Received-Date: Wed, 22 Apr 2020 19:29:37 -0000

On Wed, 22 Apr 2020 12:10:31 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Sat, Apr 18, 2020 at 12:53:12PM +0200, Hans Ulrich Niedermann
> wrote:
> > I have noticed that there are two commands documented in grub.texi
> > which appear not to occur anywhere within the grub source code:
> > 'pxe_unload' and 'uppermem'.
> >
> >     @node pxe_unload
> >     @subsection pxe_unload
> >
> >     @deffn Command pxe_unload
> >     Unload the PXE environment (@pxref{Network}).
> >
> >     This command is only available on PC BIOS systems.
> >     @end deffn
> >
> > However, judging from the source code ("git grep pxe_unload"),
> > pxe_unload is not available at all, so the documentation is wrong
> > when it claims that the command were available on PC BIOS systems.
> >
> > Should 'pxe_unload' be removed from grub.texi, or does it need a
> > notice that there are plans to implement it?  
> 
> If it is not implemented please drop it.

I could not find any traces in the current source tree: The string
pxe_unload only appears in ChangeLog-2015 and docs/grub.texi:

$ git grep pxe_unload
ChangeLog-2015: * include/grub/i386/pc/pxe.h (grub_pxe_unload): Removed.
ChangeLog-2015: (pxe_unload): New section.
ChangeLog-2015: (grub_cmd_pxe_unload): New function.
docs/grub.texi:* pxe_unload::                  Unload the PXE environment
docs/grub.texi:@node pxe_unload
docs/grub.texi:@subsection pxe_unload
docs/grub.texi:@deffn Command pxe_unload
$

Looks like 671a78acb0648d3d73c95ab0f021f907499aacc0 from 2011-07-05
removed the code. The removal of the 'pxe_unload' documentation will be
in my patch set.

> > Regarding 'uppermem', there is only
> >
> >     @node uppermem
> >     @subsection uppermem
> >
> >     This command is not yet implemented for GRUB 2, although it is
> > planned.
> >
> > This may be a valid state for the "uppermem" command.  
> 
> Probably it is a remnant from ancient times. Please drop it too.

I have found the (non-existing) 'uppermem' command mentioned in the
'GNU/Linux' node (info grub -n 'GNU/Linux') as well:

| @strong{Caution:} If you use an initrd and specify the @samp{mem=}
| option to the kernel to let it use less than actual memory size, you
| will also have to specify the same memory size to GRUB. To let GRUB
| know the size, run the command @command{uppermem} @emph{before}
| loading the kernel. @xref{uppermem}, for more information.

Maybe someone with some familiarity with the code which implements the
"linux" and "initrd" commands and how Linux kernels and Linux
initrds are loaded could shed some light on the current status of
the 'mem=' Linux kernel parameter and the non-existing 'uppermem' grub
command.

Might this be the reason why 'uppermem' has been planned for Grub2 in
the past?

> > If you want me to, I can submit a patch for the check-commands.py  
> 
> I cannot find check-commands.py, anyway...
> 
> > script to autogenerate a list of undocumented commands which should
> > be documented which can then be auto-included in grub.texi and
> > appear in the generated 'grub.info'. This would give a reader of
> > the grub manual at least the knowledge that those command actually
> > exist, and could be coupled with a call for help documenting those
> > commands right inside grub.texi itself.  
> 
> That would be perfect. Especially if it appears in 2.06 release.

That patch is on its way.

Uli

