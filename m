Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N0fgT-00059i-Bk
	for mharc-grub-devel@gnu.org; Wed, 21 Oct 2009 14:13:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N0fgR-00057v-1N
	for grub-devel@gnu.org; Wed, 21 Oct 2009 14:13:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N0fgM-00052t-UQ
	for grub-devel@gnu.org; Wed, 21 Oct 2009 14:13:14 -0400
Received: from [199.232.76.173] (port=43797 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N0fgM-00052n-BZ
	for grub-devel@gnu.org; Wed, 21 Oct 2009 14:13:10 -0400
Received: from solo.fdn.fr ([80.67.169.19]:59015)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <samuel.thibault@labri.fr>) id 1N0fgL-0005bu-UN
	for grub-devel@gnu.org; Wed, 21 Oct 2009 14:13:10 -0400
Received: from const.ipv6 (reverse-89.fdn.fr [80.67.176.89])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by solo.fdn.fr (Postfix) with ESMTP id 9674712EF46
	for <grub-devel@gnu.org>; Wed, 21 Oct 2009 20:13:06 +0200 (CEST)
Received: from samy by const.ipv6 with local (Exim 4.69)
	(envelope-from <samuel.thibault@labri.fr>) id 1N0fgE-0001FD-CU
	for grub-devel@gnu.org; Wed, 21 Oct 2009 20:13:02 +0200
Date: Wed, 21 Oct 2009 20:13:02 +0200
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: grub-devel@gnu.org
Message-ID: <20091021181301.GA4419@const.famille.thibault.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
User-Agent: Mutt/1.5.12-2006-07-14
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH,HURD] Fix GNU/Hurd boot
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
X-List-Received-Date: Wed, 21 Oct 2009 18:13:15 -0000

Hello,

The patch compensates the behavior change in the module command: it
repeats the module name since GNU Mach expects it in the command line.

Samuel

Index: docs/grub.cfg
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- docs/grub.cfg	(r=E9vision 2643)
+++ docs/grub.cfg	(copie de travail)
@@ -15,13 +15,13 @@
 menuentry "GNU (aka GNU/Hurd)" {
 	set root=3D(hd0,1)
 	multiboot /boot/gnumach.gz root=3Ddevice:hd0s1
-	module /hurd/ext2fs.static --readonly \
+	module /hurd/ext2fs.static ext2fs --readonly \
 			--multiboot-command-line=3D'${kernel-command-line}' \
 			--host-priv-port=3D'${host-port}' \
 			--device-master-port=3D'${device-port}' \
 			--exec-server-task=3D'${exec-task}' -T typed '${root}' \
 			'$(task-create)' '$(task-resume)'
-	module /lib/ld.so.1 /hurd/exec '$(exec-task=3Dtask-create)'
+	module /lib/ld.so.1 exec /hurd/exec '$(exec-task=3Dtask-create)'
 }
=20
 # For booting GNU/Linux
Index: util/grub.d/10_hurd.in
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- util/grub.d/10_hurd.in	(r=E9vision 2643)
+++ util/grub.d/10_hurd.in	(copie de travail)
@@ -74,12 +74,12 @@
 prepare_grub_to_access_device ${GRUB_DEVICE} | sed -e "s/^/\t/"
 cat << EOF
 	multiboot ${kernel} root=3Ddevice:${GRUB_DEVICE}
-	module /hurd/${hurd_fs}.static --readonly \\
+	module /hurd/${hurd_fs}.static ${hurd_fs} --readonly \\
 			--multiboot-command-line=3D'\${kernel-command-line}' \\
 			--host-priv-port=3D'\${host-port}' \\
 			--device-master-port=3D'\${device-port}' \\
 			--exec-server-task=3D'\${exec-task}' -T typed '\${root}' \\
 			'\$(task-create)' '\$(task-resume)'
-	module /lib/ld.so.1 /hurd/exec '\$(exec-task=3Dtask-create)'
+	module /lib/ld.so.1 exec /hurd/exec '\$(exec-task=3Dtask-create)'
 }
 EOF


