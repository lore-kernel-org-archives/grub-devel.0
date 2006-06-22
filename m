Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FtHlb-0005bK-Il
	for mharc-grub-devel@gnu.org; Thu, 22 Jun 2006 01:30:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FtHla-0005ZF-Ge
	for grub-devel@gnu.org; Thu, 22 Jun 2006 01:30:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FtHlY-0005Xw-Gq
	for grub-devel@gnu.org; Thu, 22 Jun 2006 01:30:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FtHlY-0005Xo-82
	for grub-devel@gnu.org; Thu, 22 Jun 2006 01:30:08 -0400
Received: from [80.91.229.2] (helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1FtHwS-0002Rv-6F
	for grub-devel@gnu.org; Thu, 22 Jun 2006 01:41:24 -0400
Received: from root by ciao.gmane.org with local (Exim 4.43)
	id 1FtHlS-0007Cs-Bh
	for grub-devel@gnu.org; Thu, 22 Jun 2006 07:30:02 +0200
Received: from c-71-230-228-18.hsd1.nj.comcast.net ([71.230.228.18])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 22 Jun 2006 07:30:02 +0200
Received: from n.chandler by c-71-230-228-18.hsd1.nj.comcast.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 22 Jun 2006 07:30:02 +0200
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Neville Chandler <n.chandler@acm.org>
Date: Thu, 22 Jun 2006 05:22:09 +0000 (UTC)
Message-ID: <loom.20060622T071717-904@post.gmane.org>
References: <437e81e00604021306y4f0703ffj945ae09f95fb15cd@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@sea.gmane.org
X-Gmane-NNTP-Posting-Host: main.gmane.org
User-Agent: Loom/3.14 (http://gmane.org/)
X-Loom-IP: 71.230.228.18 (Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.7.13) Gecko/20060427 Debian/1.7.13-0ubuntu5.10)
Sender: news <news@sea.gmane.org>
Subject: Re: still configure troubles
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
X-List-Received-Date: Thu, 22 Jun 2006 05:30:10 -0000


The LZO library is installed, yet GRUB fails to configure.

$ rpm -qa | grep lzo
lzo-2.02-12
lzo-1.08-107

: ~/src/grub-1.94
$ ./configure
checking build system type... i686-pc-linux-gnu
checking host system type... i686-pc-linux-gnu
checking target system type... i686-pc-linux-gnu
checking for cmp... cmp
checking for bison... bison
checking for a BSD-compatible install... /usr/bin/install -c
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking for ruby... no
checking for gcc... gcc
checking for C compiler default output file name... a.out
checking whether the C compiler works... yes
checking whether we are cross compiling... no
checking for suffix of executables...
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ANSI C... none needed
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... 64
checking for _LARGE_FILES value needed for large files... no
checking whether byte ordering is bigendian... no
checking how to run the C preprocessor... gcc -E
checking for egrep... grep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for void *... yes
checking size of void *... 4
checking for long... yes
checking size of long... 4
checking for __lzo_init_v2 in -llzo2... no
checking for __lzo_init_v2 in -llzo... no
checking for __lzo_init2 in -llzo... no
configure: error: LZO library version 1.02 or later is required





