Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oou5U-0002ZI-Td
	for mharc-grub-devel@gnu.org; Fri, 27 Aug 2010 04:15:00 -0400
Received: from [140.186.70.92] (port=41397 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oou5N-0002WX-Dn
	for grub-devel@gnu.org; Fri, 27 Aug 2010 04:14:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lode_leroy@hotmail.com>) id 1Oou5I-0003wK-E2
	for grub-devel@gnu.org; Fri, 27 Aug 2010 04:14:53 -0400
Received: from col0-omc3-s10.col0.hotmail.com ([65.55.34.148]:9630)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lode_leroy@hotmail.com>) id 1Oou5I-0003w3-9F
	for grub-devel@gnu.org; Fri, 27 Aug 2010 04:14:48 -0400
Received: from COL109-W45 ([65.55.34.136]) by col0-omc3-s10.col0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.4675); 
	Fri, 27 Aug 2010 01:14:47 -0700
Message-ID: <COL109-W456D287D26E5E4D10C6B54FF860@phx.gbl>
X-Originating-IP: [81.243.66.145]
From: lode leroy <lode_leroy@hotmail.com>
To: <grub-devel@gnu.org>
Date: Fri, 27 Aug 2010 10:14:47 +0200
Importance: Normal
In-Reply-To: <COL109-W41CADC6A1A30D22711C4E5FF850@phx.gbl>
References: <COL109-W41CADC6A1A30D22711C4E5FF850@phx.gbl>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginalArrivalTime: 27 Aug 2010 08:14:47.0832 (UTC)
	FILETIME=[EA122980:01CB45BF]
X-detected-operating-system: by eggs.gnu.org: Windows 2000 SP4, XP SP1+
Subject: FW: RFC: multi-os configuration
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
X-List-Received-Date: Fri, 27 Aug 2010 08:14:58 -0000


>
> I just thought of the following solution to the problem mentioned
> here lately about OS's generating "/boot/grub/grub.cfg" from templates.
>
> Would it not be better for grub to do this instead of the OS?
>
> If the user asks the OS to *install* grub=2C the installing OS should ins=
tall
> a default grub.cfg=2C as is done now.
>
> If the user asks the OS to *register* with grub=2C the installing OS shou=
ld
> install a file "/boot/grub/grub.sub" with an entry for booting itself=2C
> on whatever it considers it's "/boot" partition.
> (a provision could be made to add a number in the .sub file to indicate
> the order of the menu entries=2C to be entered by the user.)
>
> When reading grub.cfg=2C grub would find a function call "insert_dynamic_=
menuentries()"
> it should then scan all known partitions=2C and see if a file "/boot/grub=
/grub.sub" exist=2C
> if it does=2C it sets the variable "root" to the partition name=2C and in=
cludes the file.
>
>
> This way=2C an OS should only manage it's own entry...
>
>
>
> a more elaborate example below:
>
> cat (hd0=2C0)/boot/grub/grub.cfg
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> insmod gfxterm
> background_image (hd0=2C0)/boot/grub/splash.jpg
>
> insert_dynamic_menuentries()
>
> menuentry "Boot first partition"
> {
>   set root=3D(hd0=2C1)
>   chainloader +1
> }
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
>
> cat (hd0=2C1)/boot/grub/grub.sub
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> # For booting GNU/Hurd
> menuentry "GNU (aka GNU/Hurd)" 2 {
>     multiboot /boot/gnumach.gz root=3Ddevice:hd0s1
>     module /hurd/ext2fs.static ext2fs --readonly \
>             --multiboot-command-line=3D'${kernel-command-line}' \
>             --host-priv-port=3D'${host-port}' \
>             --device-master-port=3D'${device-port}' \
>             --exec-server-task=3D'${exec-task}' -T typed '${root}' \
>             '$(task-create)' '$(task-resume)'
>     module /lib/ld.so.1 exec /hurd/exec '$(exec-task=3Dtask-create)'
> }
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
>
> cat (hd0=2C2)/boot/grub/grub.sub
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> # For booting GNU/Linux
> menuentry "GNU/Linux" 1 {
>     linux /boot/vmlinuz root=3D/dev/sda3
>     initrd /boot/initrd.img
> }
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
>
>
>
>
>
>
>
>
> equivalent grub.cfg
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> insmod gfxterm
>
> background_image (hd0=2C0)/boot/grub/splash.jpg
>
> menuentry "GNU/Linux" {
>     set root=3D(hd0=2C2)
>     linux /boot/vmlinuz root=3D/dev/sda3
>     initrd /boot/initrd.img
> }
>
> menuentry "GNU (aka GNU/Hurd)" {
>     set root=3D(hd0=2C1)
>     multiboot /boot/gnumach.gz root=3Ddevice:hd0s1
>     module /hurd/ext2fs.static ext2fs --readonly \
>             --multiboot-command-line=3D'${kernel-command-line}' \
>             --host-priv-port=3D'${host-port}' \
>             --device-master-port=3D'${device-port}' \
>             --exec-server-task=3D'${exec-task}' -T typed '${root}' \
>             '$(task-create)' '$(task-resume)'
>     module /lib/ld.so.1 exec /hurd/exec '$(exec-task=3Dtask-create)'
> }
>
> menuentry "Boot first partition"
> {
>   set root=3D(hd0=2C1)
>   chainloader +1
> }
>
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
>
>
 		 	   		  =

