Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KaVgV-0001tv-Ve
	for mharc-grub-devel@gnu.org; Tue, 02 Sep 2008 09:12:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KaVgU-0001sd-5O
	for grub-devel@gnu.org; Tue, 02 Sep 2008 09:12:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KaVgS-0001rU-0X
	for grub-devel@gnu.org; Tue, 02 Sep 2008 09:12:37 -0400
Received: from [199.232.76.173] (port=36070 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KaVgR-0001rR-RF
	for grub-devel@gnu.org; Tue, 02 Sep 2008 09:12:35 -0400
Received: from moutng.kundenserver.de ([212.227.126.183]:59822)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KaVgR-0002nq-Lr
	for grub-devel@gnu.org; Tue, 02 Sep 2008 09:12:36 -0400
Received: from [85.180.13.152] (e180013152.adsl.alicedsl.de [85.180.13.152])
	by mrelayeu.kundenserver.de (node=mrelayeu5) with ESMTP (Nemesis)
	id 0ML25U-1KaVgQ1k4K-0006OI; Tue, 02 Sep 2008 15:12:34 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1220268256.4181.14.camel@fz.local>
References: <1219943377.4598.56.camel@fz.local>
	<20080830120153.GG16775@thorin> <1220099792.21696.9.camel@fz.local>
	<20080830124245.GJ16775@thorin>  <1220268256.4181.14.camel@fz.local>
Content-Type: text/plain
Date: Tue, 02 Sep 2008 15:12:33 +0200
Message-Id: <1220361153.6359.9.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/l8meLvphW4d7s+d3BfipBcGbUIBOImtpbXA/
	TQIhX3fjoTkn3YobQ1kNJFTJ1S5BC7V9c+xjkcXmYbTV1OQ7w4
	WgfH0FJgA4wLal2LIHboBClb1Yu9wKU
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [PATCH] new static const char[] channel (was: modname)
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
X-List-Received-Date: Tue, 02 Sep 2008 13:12:38 -0000

Am Montag, den 01.09.2008, 13:24 +0200 schrieb Felix Zielcke:


> -rw-r--r-- 1 root root 25171 31. Aug 19:39 core.img

> -rw-r--r-- 1 root root 25153  1. Sep 13:19 core.img

Uhm this was a comparison of apple and oranges and it seems even without
my patch
As Robert did the upload to debian experimental I had choosen to update
my grub2 with that one, but he's not that bleeding edge like me (whole
system Debian sid + experimental)

current upstream SVN without my patch
-rw-r--r-- 1 root root 25153  2. Sep 15:02 /boot/grub/core.img
and with it
-rw-r--r-- 1 root root 25220  2. Sep 15:10 /boot/grub/core.img

So it seems it's getting 67 bytes bigger in my case :(

$ gcc -v
Using built-in specs.
Target: x86_64-linux-gnu
Configured with: ../src/configure -v --with-pkgversion='Debian 4.3.1-9' --with-bugurl=file:///usr/share/doc/gcc-4.3/README.Bugs --enable-languages=c,c++,fortran,objc,obj-c++ --prefix=/usr --enable-shared --with-system-zlib --libexecdir=/usr/lib --without-included-gettext --enable-threads=posix --enable-nls --with-gxx-include-dir=/usr/include/c++/4.3 --program-suffix=-4.3 --enable-clocale=gnu --enable-libstdcxx-debug --enable-objc-gc --enable-mpfr --enable-cld --enable-checking=release --build=x86_64-linux-gnu --host=x86_64-linux-gnu --target=x86_64-linux-gnu
Thread model: posix
gcc version 4.3.1 (Debian 4.3.1-9) 

-- 
Felix Zielcke



