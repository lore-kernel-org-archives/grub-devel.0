Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHKXa-0004r4-Br
	for mharc-grub-devel@gnu.org; Tue, 22 Jan 2008 09:55:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHKXX-0004mJ-LZ
	for grub-devel@gnu.org; Tue, 22 Jan 2008 09:55:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHKXW-0004kP-Dj
	for grub-devel@gnu.org; Tue, 22 Jan 2008 09:55:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHKXW-0004k9-5s
	for grub-devel@gnu.org; Tue, 22 Jan 2008 09:55:50 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JHKXV-00066p-Q1
	for grub-devel@gnu.org; Tue, 22 Jan 2008 09:55:50 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 22 Jan 2008 09:55:43 -0500
Received: from pool-96-227-20-21.phlapa.east.verizon.net
	(pool-96-227-20-21.phlapa.east.verizon.net [96.227.20.21]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Tue, 22 Jan 2008
	09:55:43 -0500
Message-ID: <20080122095543.tou1iwfz5woc08c4@webmail.spamcop.net>
Date: Tue, 22 Jan 2008 09:55:43 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <20080121165209.GA2557@thorin> <1200937626.4686.17.camel@dv>
	<20080121210641.GC15119@thorin> <1200967864.32578.52.camel@dv>
	<20080122140251.GB11484@thorin>
In-Reply-To: <20080122140251.GB11484@thorin>
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="=_7osino6jh7z"
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: [PATCH] memdisk + grub-mkrescue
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
X-List-Received-Date: Tue, 22 Jan 2008 14:55:52 -0000

This message is in MIME format.

--=_7osino6jh7z
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Quoting Robert Millan <rmh@aybabtu.com>:

> On Mon, Jan 21, 2008 at 09:11:04PM -0500, Pavel Roskin wrote:
>>
>> I wish I could use it on PowerPC to work around the "claim failed"
>> problem, but I'll still need to link "memdisk" and "cpio" with
>> grub-mkimage.
>
> I don't understand.  How would this work around the problem?

It would work around the problem if appending modules to kernel.elf =20
with grub-mkimage could be completely avoided.

>> I have a patch for PowerPC, but I think I'll hold it until your patch is
>> committed.  I could change my patch to be more in-sync with i386, in
>> particular use /boot/grub as the blessed directory.
>
> Cool!  Could you send it to the list?  I'd like to see if it'll work on
> i386-elf targets.

OK, attached.  Sorry, this mailer would break the patch otherwise.

> Ah.  Could be, yes.  The mechanism is basicaly that GRUB checks for an *.l=
st
> file (I forgot which) which teaches it which dependencies each module has.
>
> In core.img build time I don't know, but it's probably the same.

That explains why biosdisk is not loaded by itself.  No module depends =20
on it (which is correct).

--=20
Regards,
Pavel Roskin


--=_7osino6jh7z
Content-Type: text/x-patch;
	charset=UTF-8;
	name="05-ppc-mkrescue.patch"
Content-Disposition: attachment;
	filename="05-ppc-mkrescue.patch"
Content-Transfer-Encoding: quoted-printable

Create mkrescue for PowerPC

From: Pavel Roskin <proski@gnu.org>


---

 DISTLIST                               |    1=20
 conf/powerpc-ieee1275.mk               |   10 +++
 conf/powerpc-ieee1275.rmk              |    4 +
 util/powerpc/ieee1275/grub-mkrescue.in |  115 +++++++++++++++++++++++++++++=
+++
 4 files changed, 130 insertions(+), 0 deletions(-)
 create mode 100644 util/powerpc/ieee1275/grub-mkrescue.in


diff --git a/DISTLIST b/DISTLIST
index c2766b4..bf164b6 100644
--- a/DISTLIST
+++ b/DISTLIST
@@ -326,6 +326,7 @@ util/i386/pc/misc.c
 util/i386/pc/grub-mkrescue.in
 util/ieee1275/get_disk_name.c
 util/powerpc/ieee1275/grub-install.in
+util/powerpc/ieee1275/grub-mkrescue.in
 util/powerpc/ieee1275/misc.c
 video/bitmap.c
 video/video.c
diff --git a/conf/powerpc-ieee1275.mk b/conf/powerpc-ieee1275.mk
index 1dc4b3f..efe912e 100644
--- a/conf/powerpc-ieee1275.mk
+++ b/conf/powerpc-ieee1275.mk
@@ -663,6 +663,7 @@ kernel_elf_LDFLAGS =3D $(COMMON_LDFLAGS) -static-libgcc =
-lgcc \
=20
 # Scripts.
 sbin_SCRIPTS =3D grub-install
+bin_SCRIPTS =3D grub-mkrescue
=20
 # For grub-install.
 grub_install_SOURCES =3D util/powerpc/ieee1275/grub-install.in
@@ -673,6 +674,15 @@ grub-install: util/powerpc/ieee1275/grub-install.in con=
fig.status
 =09chmod +x $@
=20
=20
+# For grub-mkrescue.
+grub_mkrescue_SOURCES =3D util/powerpc/ieee1275/grub-mkrescue.in
+CLEANFILES +=3D grub-mkrescue
+
+grub-mkrescue: util/powerpc/ieee1275/grub-mkrescue.in config.status
+=09./config.status --file=3Dgrub-mkrescue:util/powerpc/ieee1275/grub-mkresc=
ue.in
+=09chmod +x $@
+
+
 # Modules.
 pkglib_MODULES =3D halt.mod \
 =09_linux.mod \
diff --git a/conf/powerpc-ieee1275.rmk b/conf/powerpc-ieee1275.rmk
index d26bcb5..e05565d 100644
--- a/conf/powerpc-ieee1275.rmk
+++ b/conf/powerpc-ieee1275.rmk
@@ -97,10 +97,14 @@ kernel_elf_LDFLAGS =3D $(COMMON_LDFLAGS) -static-libgcc =
-lgcc \
=20
 # Scripts.
 sbin_SCRIPTS =3D grub-install
+bin_SCRIPTS =3D grub-mkrescue
=20
 # For grub-install.
 grub_install_SOURCES =3D util/powerpc/ieee1275/grub-install.in
=20
+# For grub-mkrescue.
+grub_mkrescue_SOURCES =3D util/powerpc/ieee1275/grub-mkrescue.in
+
 # Modules.
 pkglib_MODULES =3D halt.mod \
 =09_linux.mod \
diff --git a/util/powerpc/ieee1275/grub-mkrescue.in b/util/powerpc/ieee1275/=
grub-mkrescue.in
new file mode 100644
index 0000000..3b33d16
--- /dev/null
+++ b/util/powerpc/ieee1275/grub-mkrescue.in
@@ -0,0 +1,115 @@
+#! /bin/sh -e
+
+# Make GRUB rescue image
+# Copyright (C) 1999,2000,2001,2002,2003,2004,2005,2006,2007  Free Software=
 Foundation, Inc.
+#
+# GRUB is free software: you can redistribute it and/or modify
+# it under the terms of the GNU General Public License as published by
+# the Free Software Foundation, either version 3 of the License, or
+# (at your option) any later version.
+#
+# GRUB is distributed in the hope that it will be useful,
+# but WITHOUT ANY WARRANTY; without even the implied warranty of
+# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+# GNU General Public License for more details.
+#
+# You should have received a copy of the GNU General Public License
+# along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+
+# Initialize some variables.
+transform=3D"@program_transform_name@"
+
+prefix=3D@prefix@
+exec_prefix=3D@exec_prefix@
+bindir=3D@bindir@
+libdir=3D@libdir@
+PACKAGE_NAME=3D@PACKAGE_NAME@
+PACKAGE_TARNAME=3D@PACKAGE_TARNAME@
+PACKAGE_VERSION=3D@PACKAGE_VERSION@
+target_cpu=3D@target_cpu@
+platform=3D@platform@
+pkglibdir=3D${libdir}/`echo ${PACKAGE_TARNAME}/${target_cpu}-${platform} | =
sed ${transform}`
+
+grub_mkimage=3D${bindir}/`echo grub-mkimage | sed ${transform}`
+
+# Usage: usage
+# Print the usage.
+usage () {
+    cat <<EOF
+Usage: grub-mkrescue [OPTION] output_image
+Make GRUB rescue image.
+
+  -h, --help              print this message and exit
+  -v, --version           print the version information and exit
+  --modules=3DMODULES       pre-load specified modules MODULES
+  --pkglibdir=3DDIR         use images from directory DIR
+                          default: ${pkglibdir}
+  --grub-mkimage=3DFILE     use FILE as grub-mkimage
+
+grub-mkimage generates a bootable rescue CD image.
+
+Report bugs to <grub-devel@gnu.org>.
+EOF
+}
+
+input_dir=3D${pkglibdir}
+grub_mkimage=3Dgrub-mkimage
+
+# Check the arguments.
+for option in "$@"; do
+    case "$option" in
+    -h | --help)
+=09usage
+=09exit 0 ;;
+    -v | --version)
+=09echo "grub-install (GNU GRUB ${PACKAGE_VERSION})"
+=09exit 0 ;;
+    --modules=3D*)
+=09modules=3D`echo "$option" | sed 's/--modules=3D//'` ;;
+    --pkglibdir=3D*)
+=09input_dir=3D`echo "$option" | sed 's/--pkglibdir=3D//'` ;;
+    --grub-mkimage=3D*)
+=09grub_mkimage=3D`echo "$option" | sed 's/--grub-mkimage=3D//'` ;;
+    -*)
+=09echo "Unrecognized option \`$option'" 1>&2
+=09usage
+=09exit 1
+=09;;
+    *)
+=09if test "x$output_image" !=3D x; then
+=09    echo "Unrecognized option \`$option'" 1>&2
+=09    usage
+=09    exit 1
+=09fi
+=09output_image=3D"${option}" ;;
+    esac
+done
+
+if test "x$output_image" =3D x; then
+  usage
+  exit 1
+fi
+
+if [ "x${modules}" =3D "x" ] ; then
+  modules=3D`cd ${input_dir}/ && ls *.mod`
+fi
+
+map_file=3D`mktemp`
+cat >${map_file} <<EOF
+# EXTN          XLate   CREATOR   TYPE     Comment
+grub.img        Raw     'UNIX'    'tbxi'   "bootstrap"
+EOF
+
+iso_dir=3D`mktemp -d`
+boot_dir=3D${iso_dir}/boot/grub
+mkdir ${iso_dir}/boot
+mkdir ${boot_dir}
+core_img=3D${boot_dir}/grub.img
+${grub_mkimage} -d ${input_dir}/ -o ${core_img} ${modules}
+genisoimage -hfs -part -no-desktop -r -J -o ${output_image} \
+ -map ${map_file} -hfs-bless ${boot_dir} ${iso_dir}
+
+rm -rf ${iso_dir}
+rm -f ${map_file}
+
+exit 0

--=_7osino6jh7z--


