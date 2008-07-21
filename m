Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKsXE-0002uv-Fi
	for mharc-grub-devel@gnu.org; Mon, 21 Jul 2008 06:22:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKsXB-0002s5-2f
	for grub-devel@gnu.org; Mon, 21 Jul 2008 06:22:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKsX8-0002qe-GL
	for grub-devel@gnu.org; Mon, 21 Jul 2008 06:22:24 -0400
Received: from [199.232.76.173] (port=47387 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKsX6-0002qJ-Tr
	for grub-devel@gnu.org; Mon, 21 Jul 2008 06:22:21 -0400
Received: from mailout02.t-online.de ([194.25.134.17]:54189)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1KKsX6-000578-1H
	for grub-devel@gnu.org; Mon, 21 Jul 2008 06:22:20 -0400
Received: from fwd31.aul.t-online.de by mailout02.sul.t-online.de with smtp 
	id 1KKsX3-0007Mo-00; Mon, 21 Jul 2008 12:22:17 +0200
Received: from localhost
	(TvlbYcZBYhdcs4j7VRsdSQGV0CwIjKeR8vZSjyCeDp1TtyFkUQWAH+engFV6bCXQ-J@[172.20.101.250])
	by fwd31.aul.t-online.de
	with esmtp id 1KKsWI-0oazw00; Mon, 21 Jul 2008 12:21:30 +0200
MIME-Version: 1.0
In-Reply-To: <ca0f59980807210002v479176bcm363e11aa52454f56@mail.gmail.com>
References: <4883A568.10709@t-online.de>
	<ca0f59980807210002v479176bcm363e11aa52454f56@mail.gmail.com>
Date: Mon, 21 Jul 2008 12:21:30 +0200
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-2-9
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1KKsWI-0oazw00@fwd31.aul.t-online.de>
X-ID: TvlbYcZBYhdcs4j7VRsdSQGV0CwIjKeR8vZSjyCeDp1TtyFkUQWAH+engFV6bCXQ-J@t-dialin.net
X-TOI-MSGID: dd715491-e26c-4c2d-aa70-8ffd0269651a
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Kernel fixes for Cygwin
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
X-List-Received-Date: Mon, 21 Jul 2008 10:22:25 -0000

Bean wrote:
> On Mon, Jul 21, 2008 at 4:51 AM, Christian Franke
> <...> wrote:
> > This adds Cygwin support to kernel sources. It handles the issues
> > introduced by PE->ELF conversion and adds support for
> > HAVE_ASM_USCORE.
> > 
> > Christian
> > 
> > 2007-07-20      Christian Franke  <franke@computer.org>
> > 
> > * include/grub/dl.h: Remove .previous, gas supports this only for
> > ELF format.
> > 
> > * include/grub/symbol.h [__CYGWIN__] (#define FUNCTION/VARIABLE):
> > Remove .type, gas supports this only for ELF format.
> > 
> > * kern/dl.c (grub_dl_resolve_symbols): Add check for grub_mod_init
> > and grub_mod_fini for symbols without a type. Handle HAVE_ASM_USCORE
> > case for these symbols.
> > (grub_dl_resolve_dependencies): Add check for trailing nullbytes in
> > symbol table. This fixes an infinite loop if table is zero filled.
> > 
> > * kern/i386/dl.c [__CYGWIN__] (fix_pc_rel_relocation): New function
> > to fix bad PC relative relocation produced by objcopy.
> > [__CYGWIN__] (grub_arch_dl_relocate_symbols): Add fix of PC relative
> > relocation.
> > (grub_arch_dl_relocate_symbols): Abort on unknown relocation type.
> > 
> 
> Hi,
> 
> I'm not fond of fixing elf relocation bug in dl.c. ...
> 

Hi,

I agree that kern/i386/dl.c:fix_pc_rel_relocation() is an ugly hack and
shall be removed when a better solution is available.


> ... First of all, this
> is an objcopy bug, it may be changed in the future, ...
> 

My patch for objcopy was rejected upstream. According to binutils
mailing list, this is not an objcopy bug, but a BFD design limitation:
http://sourceware.org/ml/binutils/2007-10/msg00306.html

So I don't expect a fix before time_t wraps around ...


> ... also, it makes
> modules compiled by cygwin not compatible with those compiled by elf
> gcc.
> 

The fix_pc_rel_relocation() works also with correct ELF files, because
the (-4) fix is only applied if necessary.

Supporting Modules compiled with ELF gcc would also require to handle
the different syntax of C-Symbols (HAVE_ASM_USCORE or NOT).

Actually my first version of supported this by aliasing symbols
with/without underscore in kern/dl.c. It was tested with modules
compiled with Linux gcc loaded by kernel.img compiled with Cygwin gcc
and vice versa and all this *worked*.

But according to a comment from Robert, this is possibly useless or not
desired, see:
http://lists.gnu.org/archive/html/grub-devel/2007-11/msg00152.html

So I removed this (non?-)feature for now. Would be easy to re-add later.

Christian





