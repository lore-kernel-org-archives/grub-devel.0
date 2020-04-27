Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jT1ob-0007N1-Qk
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2020 07:20:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52846)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jT1oa-0007Mu-6j
 for grub-devel@gnu.org; Mon, 27 Apr 2020 07:20:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jT1oY-00051K-SC
 for grub-devel@gnu.org; Mon, 27 Apr 2020 07:20:43 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38659)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jT1oY-0004zH-Fj
 for grub-devel@gnu.org; Mon, 27 Apr 2020 07:20:42 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37382 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S999162AbgD0LUj (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 27 Apr 2020 13:20:39 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 27 Apr 2020 13:20:35 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Hans Ulrich Niedermann <hun@n-dimensional.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/5] gitignore: Group patterns with and without slash
Message-ID: <20200427112035.6tezpaezkq5w65ta@tomti.i.net-space.pl>
References: <20200423224351.413371-1-hun@n-dimensional.de>
 <20200423224351.413371-2-hun@n-dimensional.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200423224351.413371-2-hun@n-dimensional.de>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/27 07:01:20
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
X-List-Received-Date: Mon, 27 Apr 2020 11:20:44 -0000

On Fri, Apr 24, 2020 at 12:43:47AM +0200, Hans Ulrich Niedermann wrote:
> Group the .gitignore patterns into two groups:
>
>   * Patterns including a slash, i.e. matching only relative to the
>     .gitignore file's directory.
>
>   * Pattern not including a slash, i.e. matching files anywhere in
>     the .gitignore file's directory and all of its subdirectories.

I would reverse order of these sentences to make them in line with the
order in .gitignore file.

> Signed-off-by: Hans Ulrich Niedermann <hun@n-dimensional.de>
> ---
>  .gitignore | 81 ++++++++++++++++++++++++++++--------------------------
>  1 file changed, 42 insertions(+), 39 deletions(-)
>
> diff --git a/.gitignore b/.gitignore
> index 819cd185d..87280ba24 100644
> --- a/.gitignore
> +++ b/.gitignore
> @@ -1,3 +1,4 @@
> +# Ignore patterns in this directory and all subdirectories
>  *~
>  00_header
>  10_*
> @@ -30,9 +31,6 @@ config.sub
>  configure
>  core_compress_test
>  DISTLIST
> -docs/*.info
> -docs/stamp-vti
> -docs/version.texi
>  ehci_test
>  example_grub_script_test
>  example_scripted_test
> @@ -45,25 +43,18 @@ gensymlist.sh
>  gentrigtables
>  gentrigtables.exe
>  gettext_strings_test
> -/gnulib
>  grub-bin2h
> -/grub-bios-setup
> -/grub-bios-setup.exe
>  grub_cmd_date
>  grub_cmd_echo
>  grub_cmd_regexp
>  grub_cmd_set_date
>  grub_cmd_sleep
> -/grub-editenv
> -/grub-editenv.exe
>  grub-emu
>  grub-emu-lite
>  grub-emu.exe
>  grub-emu-lite.exe
>  grub_emu_init.c
>  grub_emu_init.h
> -/grub-file
> -/grub-file.exe
>  grub-fstest
>  grub-fstest.exe
>  grub_fstest_init.c
> @@ -72,21 +63,10 @@ grub_func_test
>  grub-install
>  grub-install.exe
>  grub-kbdcomp
> -/grub-macbless
> -/grub-macbless.exe
>  grub-macho2img
> -/grub-menulst2cfg
> -/grub-menulst2cfg.exe
> -/grub-mk*
>  grub-mount
> -/grub-ofpathname
> -/grub-ofpathname.exe
> -grub-core/build-grub-pe2elf.exe
> -/grub-probe
> -/grub-probe.exe
>  grub_probe_init.c
>  grub_probe_init.h
> -/grub-reboot
>  grub_script_blanklines
>  grub_script_blockarg
>  grub_script_break
> @@ -128,26 +108,20 @@ grub-shell
>  grub-shell-tester
>  grub-sparc64-setup
>  grub-sparc64-setup.exe
> -/grub-syslinux2cfg
> -/grub-syslinux2cfg.exe
>  gzcompress_test
>  hddboot_test
>  help_test
>  *.img
>  *.image
>  *.image.exe
> -include/grub/cpu
> -include/grub/machine
>  INSTALL.grub
>  install-sh
> -lib/libgcrypt-grub
>  libgrub_a_init.c
>  *.log
>  *.lst
>  lzocompress_test
>  *.marker
>  Makefile
> -/m4
>  *.mod
>  mod-*.c
>  missing
> @@ -159,14 +133,6 @@ partmap_test
>  pata_test
>  *.pf2
>  *.pp
> -po/*.mo
> -po/grub.pot
> -po/Makefile.in.in
> -po/Makevars
> -po/Makevars.template
> -po/POTFILES
> -po/Rules-quot
> -po/stamp-po
>  printf_test
>  priority_queue_unit_test
>  pseries_test
> @@ -190,13 +156,53 @@ compile
>  depcomp
>  mdate-sh
>  texinfo.tex
> -grub-core/lib/libgcrypt-grub
>  .deps
>  .deps-util
>  .deps-core
>  .dirstamp
>  Makefile.util.am
>  contrib
> +widthspec.bin
> +widthspec.h
> +Makefile.utilgcry.def
> +
> +# Ignore patterns relative to this .gitignore file's directory
> +docs/*.info
> +docs/stamp-vti
> +docs/version.texi

You are doing more in this patch than you said in the commit message.
Please do not do that. Just one logical change per patch please. I would
like to see only currently existing entries prefixed with "/" added here
by this patch. One of subsequent patches should move relevant entries
from above and add here with "/" prefix.

> +/gnulib
> +/grub-bios-setup
> +/grub-bios-setup.exe
> +/grub-editenv
> +/grub-editenv.exe
> +/grub-file
> +/grub-file.exe
> +/grub-macbless
> +/grub-macbless.exe
> +/grub-menulst2cfg
> +/grub-menulst2cfg.exe
> +/grub-mk*
> +/grub-ofpathname
> +/grub-ofpathname.exe
> +grub-core/build-grub-pe2elf.exe

Ditto...

> +/grub-probe
> +/grub-probe.exe
> +/grub-reboot
> +/grub-syslinux2cfg
> +/grub-syslinux2cfg.exe
> +include/grub/cpu
> +include/grub/machine
> +lib/libgcrypt-grub

Ditto and below...

Daniel

