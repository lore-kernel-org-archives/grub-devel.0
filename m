Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S97zj-0006lq-6g
	for mharc-grub-devel@gnu.org; Sun, 18 Mar 2012 00:45:27 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44557)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1S97zg-0006lE-Q7
	for grub-devel@gnu.org; Sun, 18 Mar 2012 00:45:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1S97ze-0001vY-IH
	for grub-devel@gnu.org; Sun, 18 Mar 2012 00:45:24 -0400
Received: from qmta11.westchester.pa.mail.comcast.net ([76.96.59.211]:59853)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1S97ze-0001vP-Dq
	for grub-devel@gnu.org; Sun, 18 Mar 2012 00:45:22 -0400
Received: from omta17.westchester.pa.mail.comcast.net ([76.96.62.89])
	by QMTA11.westchester.pa.mail.comcast.net with comcast
	id msjm1i0011vXlb85BslMq1; Sun, 18 Mar 2012 04:45:21 +0000
Received: from sz0019.wc.mail.comcast.net ([76.96.58.67])
	by omta17.westchester.pa.mail.comcast.net with comcast
	id mslM1i00A1T1lLC3dslMsN; Sun, 18 Mar 2012 04:45:21 +0000
Date: Sun, 18 Mar 2012 04:45:21 +0000 (UTC)
From: jlcenter@comcast.net
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <1664610342.157190.1332045921767.JavaMail.root@sz0019a.westchester.pa.mail.comcast.net>
In-Reply-To: <1043983079.155440.1332037060960.JavaMail.root@sz0019a.westchester.pa.mail.comcast.net>
Subject: Re: Build problems with trunk
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Originating-IP: [98.225.199.152]
X-Mailer: Zimbra 6.0.13_GA_2944 (ZimbraWebClient - FF3.0
	(Linux)/6.0.13_GA_2944)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.59.211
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
X-List-Received-Date: Sun, 18 Mar 2012 04:45:26 -0000

Nevermind, I trusted "apt-get build-dep grub", but I was missing something =
in my build environment.  I got it to build now.  -John


----- Original Message -----
From: jlcenter@comcast.net
To: grub-devel@gnu.org
Sent: Saturday, March 17, 2012 10:17:40 PM
Subject: Build problems with trunk

Hi,

I'm trying to build the current grub trunk & I'm getting the following erro=
r:

gcc -Os -Wall -W -Wshadow -Wold-style-definition -Wpointer-arith -Wundef -W=
extra -Waddress -Wattributes -Wcast-align -Wchar-subscripts -Wcomment -Wdep=
recated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -We=
ndif-labels -Wfloat-equal -Wformat-extra-args -Wformat-security -Wformat-y2=
k -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Winit-self -Wi=
nt-to-pointer-cast -Winvalid-pch -Wmain -Wmissing-braces -Wmissing-field-in=
itializers -Wmissing-format-attribute -Wmissing-noreturn -Wmultichar -Wnonn=
ull -Woverflow -Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn=
-type -Wsequence-point -Wshadow -Wsign-compare -Wstrict-aliasing -Wswitch -=
Wtrigraphs -Wundef -Wuninitialized -Wunknown-pragmas -Wunused -Wunused-func=
tion -Wunused-label -Wunused-parameter -Wunused-value  -Wunused-variable -W=
variadic-macros -Wvolatile-register-var -Wwrite-strings -Wnested-externs -W=
strict-prototypes -Wpointer-sign -g -Wredundant-decls -Wmissing-prototypes =
-Wmissing-declarations -falign-jumps=3D1 -falign-loops=3D1 -falign-function=
s=3D1 -mno-mmx -mno-sse -mno-sse2 -mno-3dnow -fno-dwarf2-cfi-asm -fno-async=
hronous-unwind-tables -m32 -fno-stack-protector -mno-stack-arg-probe -Werro=
r -Wno-trampolines   -m32 -Wl,--build-id=3Dnone  -o kernel.exec -m32 -Wl,--=
build-id=3Dnone   -nostdlib -Wl,-N -static-libgcc -Wl,-N -Wl,-Ttext,0x9000 =
 kern/i386/pc/kernel_exec-startup.o kern/generic/kernel_exec-rtc_get_time_m=
s.o term/i386/kernel_exec-vga_common.o kern/i386/pc/kernel_exec-init.o kern=
/i386/pc/kernel_exec-mmap.o kern/i386/kernel_exec-tsc.o term/i386/pc/kernel=
_exec-console.o kern/i386/kernel_exec-dl.o kern/i386/kernel_exec-pit.o kern=
/kernel_exec-mm.o kern/kernel_exec-time.o kern/generic/kernel_exec-millisle=
ep.o kern/kernel_exec-command.o kern/kernel_exec-corecmd.o kern/kernel_exec=
-device.o kern/kernel_exec-disk.o kern/kernel_exec-dl.o kern/kernel_exec-en=
v.o kern/kernel_exec-err.o kern/kernel_exec-file.o kern/kernel_exec-fs.o ke=
rn/kernel_exec-list.o kern/kernel_exec-main.o kern/kernel_exec-misc.o kern/=
kernel_exec-parser.o kern/kernel_exec-partition.o kern/kernel_exec-rescue_p=
arser.o kern/kernel_exec-rescue_reader.o kern/kernel_exec-term.o kernel_exe=
c-symlist.o  =20

kern/i386/pc/kernel_exec-startup.o: In function `L_cont':
/var/local/john/grub/grub-core/kern/i386/pc/startup.S:88: undefined referen=
ce to `BSS_START_SYMBOL'
/var/local/john/grub/grub-core/kern/i386/pc/startup.S:91: undefined referen=
ce to `END_SYMBOL'
collect2: ld returned 1 exit status
make[3]: *** [kernel.exec] Error 1

I not very familar with the grub build environment.  Any idea what could be=
 causing this?

Thanks.

    -John


_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

