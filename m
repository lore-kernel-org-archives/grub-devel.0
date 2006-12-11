Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gtp1W-0001Fg-Fk
	for mharc-grub-devel@gnu.org; Mon, 11 Dec 2006 12:33:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gtp1V-0001Fa-Uk
	for grub-devel@gnu.org; Mon, 11 Dec 2006 12:33:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gtp1V-0001FJ-Bc
	for grub-devel@gnu.org; Mon, 11 Dec 2006 12:33:05 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gtp1V-0001F9-5o
	for grub-devel@gnu.org; Mon, 11 Dec 2006 12:33:05 -0500
Received: from [216.168.96.13] (helo=smtp.nexicom.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gtp1U-0006Wb-QI
	for grub-devel@gnu.org; Mon, 11 Dec 2006 12:33:05 -0500
Received: from gw.lockie.ca (dyn-dsl-mb-216-168-118-193.nexicom.net
	[216.168.118.193])
	by smtp.nexicom.net (8.13.6/8.13.4) with ESMTP id kBBHY77K001800
	for <grub-devel@gnu.org>; Mon, 11 Dec 2006 12:34:08 -0500
Received: from [127.0.0.1] (localhost.localdomain [127.0.0.1])
	by gw.lockie.ca (Postfix) with ESMTP id 5EC10CF420
	for <grub-devel@gnu.org>; Mon, 11 Dec 2006 12:33:03 -0500 (EST)
Message-ID: <457D964F.9070101@lockie.ca>
Date: Mon, 11 Dec 2006 12:33:03 -0500
From: James Lockie <bjlockie@lockie.ca>
User-Agent: Mail/News 1.5.0.8 (X11/20061116)
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Subject: AMD64 configure error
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
X-List-Received-Date: Mon, 11 Dec 2006 17:33:06 -0000

checking if start is defined by the compiler... no
checking if _start is defined by the compiler... no
configure: error: neither start nor _start is defined

# gcc -v
Using built-in specs.
Target: x86_64-pc-linux-gnu
Configured with: 
/var/tmp/portage/sys-devel/gcc-4.1.1-r3/work/gcc-4.1.1/configure 
--prefix=/usr --bindir=/usr/x86_64-pc-linux-gnu/gcc-bin/4.1.1 
--includedir=/usr/lib/gcc/x86_64-pc-linux-gnu/4.1.1/include 
--datadir=/usr/share/gcc-data/x86_64-pc-linux-gnu/4.1.1 
--mandir=/usr/share/gcc-data/x86_64-pc-linux-gnu/4.1.1/man 
--infodir=/usr/share/gcc-data/x86_64-pc-linux-gnu/4.1.1/info 
--with-gxx-include-dir=/usr/lib/gcc/x86_64-pc-linux-gnu/4.1.1/include/g++-v4 
--host=x86_64-pc-linux-gnu --build=x86_64-pc-linux-gnu --disable-altivec 
--enable-nls --without-included-gettext --with-system-zlib 
--disable-checking --disable-werror --disable-libunwind-exceptions 
--disable-multilib --disable-libmudflap --disable-libssp 
--disable-libgcj --enable-languages=c,c++,fortran --enable-shared 
--enable-threads=posix --enable-__cxa_atexit --enable-clocale=gnu
Thread model: posix
gcc version 4.1.1 (Gentoo 4.1.1-r3)



