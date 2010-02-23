Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Njl7h-0003mQ-Hs
	for mharc-grub-devel@gnu.org; Mon, 22 Feb 2010 22:07:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Njl7g-0003mE-Dq
	for grub-devel@gnu.org; Mon, 22 Feb 2010 22:07:44 -0500
Received: from [140.186.70.92] (port=42660 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Njl7a-0003m6-S6
	for grub-devel@gnu.org; Mon, 22 Feb 2010 22:07:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1Njl7W-0006vx-7j
	for grub-devel@gnu.org; Mon, 22 Feb 2010 22:07:38 -0500
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:47640)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1Njl7W-0006vp-0M
	for grub-devel@gnu.org; Mon, 22 Feb 2010 22:07:34 -0500
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	o1N37WRm022238
	for <grub-devel@gnu.org>; Mon, 22 Feb 2010 19:07:32 -0800 (PST)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KY900800XO9EK00@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Mon,
	22 Feb 2010 19:07:32 -0800 (PST)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KY9001RYY0JBC30@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Mon, 22 Feb 2010 19:07:32 -0800 (PST)
Date: Mon, 22 Feb 2010 19:06:27 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <d04e16b71002221540p5664441auc4b1deb61839ecfd@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.1002221856060.1590@oretfbsg.Jrfg.Fha.PBZ>
References: <d04e16b71002221540p5664441auc4b1deb61839ecfd@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: Warning messages
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 23 Feb 2010 03:07:44 -0000

Hi,

  Are these no-prototype warnings normal/expected?


gcc-4.3.2 -Itests/lib -I../tests/lib -nostdinc -isystem /usr/lib/gcc/i386-pc-solaris2.11/4.3.2/include -I../include -I. -I./include -Wall -W  -Os -DGRUB_MACHINE_PCBIOS=1 -Wall -W -Wshadow -Wpointer-arith -Wmissing-prototypes          -Wundef -Wstrict-prototypes -g -falign-jumps=1 -falign-loops=1 -falign-functions=1 -mno-mmx -mno-sse -mno-sse2 -mno-3dnow -fno-common -m32 -fno-stack-protector -mno-stack-arg-probe -Werror -fno-builtin -mrtd -mregparm=3-m32 -MD -c -o functional_test_mod-tests_lib_functional_test.o ../tests/lib/functional_test.c
../lib/libgcrypt-grub/cipher/camellia.c:447: warning: no previous prototype for 'camellia_setup128'
../lib/libgcrypt-grub/cipher/camellia.c:658: warning: no previous prototype for 'camellia_setup256'
gcc-4.3.2 -Itests/lib -I../tests/lib -nostdinc -isystem /usr/lib/gcc/i386-pc-solaris2.11/4.3.2/include -I../include -I. -I./include -Wall -W  -Os -DGRUB_MACHINE_PCBIOS=1 -Wall -W -Wshadow -Wpointer-arith -Wmissing-prototypes                -Wundef -Wstrict-prototypes -g -falign-jumps=1 -falign-loops=1 -falign-functions=1 -mno-mmx -mno-sse -mno-sse2 -mno-3dnow -fno-common -m32 -fno-stack-protector -mno-stack-arg-probe -Werror -fno-builtin -mrtd -mregparm=3 -m32 -MD -c -o functional_test_mod-tests_lib_test.o ../tests/lib/test.c
../lib/libgcrypt-grub/cipher/camellia.c:944: warning: no previous prototype for 'camellia_setup192'
../lib/libgcrypt-grub/cipher/camellia.c: In function 'camellia_setup192':
../lib/libgcrypt-grub/cipher/camellia.c:949: warning: implicit declaration of function 'memcpy'
../lib/libgcrypt-grub/cipher/camellia.c: At top level:
../lib/libgcrypt-grub/cipher/camellia.c:966: warning: no previous prototype for 'camellia_encrypt128'
../lib/libgcrypt-grub/cipher/camellia.c:1056: warning: no previous prototype for 'camellia_decrypt128'
../lib/libgcrypt-grub/cipher/camellia.c:1149: warning: no previous prototype for 'camellia_encrypt256'
../lib/libgcrypt-grub/cipher/camellia.c:1263: warning: no previous prototype for 'camellia_decrypt256'


  --S


