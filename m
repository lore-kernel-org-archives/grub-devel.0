Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OxzkE-0005F9-Pt
	for mharc-grub-devel@gnu.org; Tue, 21 Sep 2010 06:06:38 -0400
Received: from [140.186.70.92] (port=52183 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oxzk9-0005Cj-HU
	for grub-devel@gnu.org; Tue, 21 Sep 2010 06:06:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oxzk4-0004jZ-Dz
	for grub-devel@gnu.org; Tue, 21 Sep 2010 06:06:33 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:40375)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oxzk4-0004jB-5V
	for grub-devel@gnu.org; Tue, 21 Sep 2010 06:06:28 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oxzk2-0007Pw-0m
	for grub-devel@gnu.org; Tue, 21 Sep 2010 10:06:26 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Oxzk1-00035E-00; Tue, 21 Sep 2010 11:06:25 +0100
Date: Tue, 21 Sep 2010 11:06:25 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100921100625.GM21862@riva.ucam.org>
References: <AANLkTinSRiV-4Jz34-S-jwLr6yPheo=Q==mOTLFz5eZF@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTinSRiV-4Jz34-S-jwLr6yPheo=Q==mOTLFz5eZF@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub2 bzr mainline make error
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 21 Sep 2010 10:06:36 -0000

On Tue, Sep 21, 2010 at 02:08:58PM +0530, KESHAV P.R. wrote:
> Grub2 bzr mainline rev 2830 does not compile for both x86_64-efi and
> i386-pc. Seems like some error due to gnulib. I have attached the
> output while compiling for x86_64-efi.
[...]
> make[2]: Entering directory `/home/keshav_pr/Desktop/New/Source/grub2_BZR/GRUB2_EFI_BUILD_DIR_x86_64/grub-core/gnulib'
> rm -f alloca.h-t alloca.h && \
> { echo '/* DO NOT EDIT! GENERATED AUTOMATICALLY! */'; \
>   cat ../../../grub-core/gnulib/alloca.in.h; \
> } > alloca.h-t && \
> mv -f alloca.h-t alloca.h
[...]
> make[3]: Entering directory `/home/keshav_pr/Desktop/New/Source/grub2_BZR/GRUB2_EFI_BUILD_DIR_x86_64/grub-core'
> gcc -DHAVE_CONFIG_H -I. -I../../grub-core -I..  -Wall -W -I../../include -I../include  -DGRUB_MACHINE_EFI=1 -DGRUB_MACHINE=X86_64_EFI -nostdinc -isystem /usr/lib/gcc/x86_64-unknown-linux-gnu/4.5.1/include -DGRUB_FILE=\"gnulib/regex.c\" -I. -I../../grub-core -I.. -I../.. -I../../include -I../include   -I../../grub-core/lib/posix_wrap -I../../grub-core/gnulib   -Os -Wall -W -Wshadow -Wpointer-arith -Wmissing-prototypes -Wundef -Wstrict-prototypes -g -fno-dwarf2-cfi-asm -m64 -mcmodel=large -mno-red-zone -fno-stack-protector -mno-stack-arg-probe -Werror                -fno-builtin -fno-builtin -Wno-undef -Wno-sign-compare -Wno-unused   -MT gnulib/libgnulib_a-regex.o -MD -MP -MF gnulib/.deps-core/libgnulib_a-regex.Tpo -c -o gnulib/libgnulib_a-regex.o `test -f 'gnulib/regex.c' || echo '../../grub-core/'`gnulib/regex.c
> In file included from ../../grub-core/gnulib/regex.c:59:0:
> ../../grub-core/gnulib/regex_internal.h:458:20: fatal error: alloca.h: No such file or directory

So what's going on here?  The gcc command line includes
-I../../grub-core/gnulib, which is correct given your build tree layout,
and there's no -iquote or -I- funniness going on.  The build log shows
that alloca.h was created earlier.  Could you check whether this file
still exists after that failure?

  /home/keshav_pr/Desktop/New/Source/grub2_BZR/GRUB2_EFI_BUILD_DIR_x86_64/grub-core/gnulib/alloca.h

Failing that, try repeating that gcc command in the stated directory
under strace, and see where it's looking for alloca.h.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

