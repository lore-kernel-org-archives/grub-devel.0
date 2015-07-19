Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZGj6o-0000Ku-CP
	for mharc-grub-devel@gnu.org; Sun, 19 Jul 2015 03:34:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38832)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZGj6l-0000KQ-SL
	for grub-devel@gnu.org; Sun, 19 Jul 2015 03:34:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZGj6i-0006Ub-Lg
	for grub-devel@gnu.org; Sun, 19 Jul 2015 03:33:59 -0400
Received: from mail-la0-x22e.google.com ([2a00:1450:4010:c03::22e]:36171)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZGj6i-0006UV-CU
	for grub-devel@gnu.org; Sun, 19 Jul 2015 03:33:56 -0400
Received: by lagw2 with SMTP id w2so81099611lag.3
	for <grub-devel@gnu.org>; Sun, 19 Jul 2015 00:33:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:mime-version:content-type
	:content-transfer-encoding;
	bh=bvZKG6EVklH3OYjpmAT3fFELc+IO2T0kIWeYkslPIP0=;
	b=k5A9gTgLiUhfiuIcRxcFe6JqtSWRMbhRoOyzG4+v7mksCWmBa5ZftH6TZh1dpf8qR7
	NpZMMh3ypug1i4V4hQqYSJp9SDbubI5XMneCWK4QUAklhyqmYU1ey/8UFmpnjUsmoh4V
	ynu2yNd0x6g1z+lu1uqsKfxDjQ6CHv1Lk30lpTDGNLpx5noK7QZ74pM9GWdT0XoHR8xc
	zXpBYY6bwpoXv9MMXC0Dug/RRrT92MB44jXoue/NsfalH4lHguW7PLaELa5NpiMbm4Nl
	IW4owJqtEq3wSdt5oMAERoC+ZEwP/t7HZNLynWS8SzcU70FW0SYoJ1G8OEs6DXoodyYQ
	CCTg==
X-Received: by 10.152.37.196 with SMTP id a4mr22269722lak.59.1437291234203;
	Sun, 19 Jul 2015 00:33:54 -0700 (PDT)
Received: from opensuse.site (ppp91-76-6-204.pppoe.mtu-net.ru. [91.76.6.204])
	by smtp.gmail.com with ESMTPSA id
	ap9sm4261762lbd.21.2015.07.19.00.33.53 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 19 Jul 2015 00:33:53 -0700 (PDT)
Date: Sun, 19 Jul 2015 10:33:50 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: On MIPS clang default to different arch than GNU
Message-ID: <20150719103350.7c6096db@opensuse.site>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.28; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22e
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 19 Jul 2015 07:34:00 -0000

clang -cc1 version 3.8.0 based upon LLVM 3.8.0svn default target x86_64-unknown-linux-gnu
ignoring nonexistent directory "/include"
#include "..." search starts here:
#include <...> search starts here:
 /usr/local/include
 /home/bor/build/clang/bin/../lib/clang/3.8.0/include
 /usr/include
End of search list.
 "/usr/bin/mips-suse-linux-as" -march mips32r2 -mabi 32 -call_nonpic -EB -msoft-float -KPIC -o conftest /tmp/foo-3da0d2.s
bor@opensuse:~/src/llvm/tools/clang> file conftest 
conftest: ELF 32-bit MSB relocatable, MIPS, MIPS32 rel2 version 1 (SYSV), not stripped

While for the same file GAS creates

bor@opensuse:~/build/grub> mips-suse-linux-as -v asm-tests/mips.S 
GNU assembler version 2.24.0 (mips-suse-linux) using BFD version (GNU Binutils; openSUSE 13.2) 2.24.0.20140403-6.1
bor@opensuse:~/build/grub> file a.out 
a.out: ELF 32-bit MSB relocatable, MIPS, MIPS-I version 1 (SYSV), not stripped
bor@opensuse:~/build/grub> 

(using -integrated-as does not change it - arch is still the same).

Not sure if it matters.


