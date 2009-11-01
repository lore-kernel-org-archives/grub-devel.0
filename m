Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4eDp-0004Yk-HH
	for mharc-grub-devel@gnu.org; Sun, 01 Nov 2009 12:28:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4eDo-0004Xr-9z
	for grub-devel@gnu.org; Sun, 01 Nov 2009 12:28:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4eDj-0004Vl-U4
	for grub-devel@gnu.org; Sun, 01 Nov 2009 12:28:08 -0500
Received: from [199.232.76.173] (port=55620 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4eDj-0004Vi-Ov
	for grub-devel@gnu.org; Sun, 01 Nov 2009 12:28:03 -0500
Received: from mail-pw0-f47.google.com ([209.85.160.47]:60862)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1N4eDj-0008UT-7G
	for grub-devel@gnu.org; Sun, 01 Nov 2009 12:28:03 -0500
Received: by pwj10 with SMTP id 10so1526717pwj.26
	for <grub-devel@gnu.org>; Sun, 01 Nov 2009 09:28:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=Ue/dzYvhhyPLIEqgN4P+30q8RIjJeJPjbwwMtOq0zdY=;
	b=MpS2i2xh+3TRA8xagAazG8+MiTcxLcBBwhq2hzpnXsgBaoCXvW47DEwReHIr87IVjB
	dfHWf3yekAzqCPAXykehjq25E2Jt1H7Sn/nXxE40P43c8amcg7ucTi08kXPGqWQc2NLa
	CwZqc0XgbEfrjThawHrEPx7lh+MaxAS6Z65KA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=RwHVVnXcJjtcDUZZAZDniVAfZ1djAS1uBLQLuKO46g2aqN9Oe6ovkT3Y6T8FidzOGU
	bP86KUhKT4X5GDA9DP9CZ/9Jz8lOz0HrQGRJkZxZ5pAnPSsg1YBP5grGTVgYgrIXagU1
	BoTlkifyqF9OC9O9vf2+T0i4XfSKcemdB6Hp4=
MIME-Version: 1.0
Received: by 10.142.67.6 with SMTP id p6mr427506wfa.20.1257096481726; Sun, 01 
	Nov 2009 09:28:01 -0800 (PST)
Date: Sun, 1 Nov 2009 22:58:01 +0530
Message-ID: <d019d53c0911010928o2f1628e9v2f3168198491e1ae@mail.gmail.com>
From: BVK <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: bzr trunk failed to build from separate build directory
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
X-List-Received-Date: Sun, 01 Nov 2009 17:28:08 -0000

hi

Bazaar branch,  http://bzr.savannah.gnu.org/r/grub/trunk/grub doesn't
seem to build from separate build directory? When I tried building it
from trunk, it goes fine.

gcc -Iboot/i386/pc -I../trunk/boot/i386/pc -isystem=../trunk/include
-I. -I./include -Wall -W -DASM_FILE=1  -nostdinc -fno-builtin -m32 -MD
-c -o boot_img-boot_i386_pc_boot.o ../trunk/boot/i386/pc/boot.S
../trunk/boot/i386/pc/boot.S:20:25: error: grub/symbol.h: No such file
or directory
../trunk/boot/i386/pc/boot.S:21:23: error: grub/boot.h: No such file
or directory
make: *** [boot_img-boot_i386_pc_boot.o] Error 1

Am I doing it wrong?  Can anybody confirm this?



-- 
bvk-chaitanya


