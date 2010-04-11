Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O15FS-0006mC-5L
	for mharc-grub-devel@gnu.org; Sun, 11 Apr 2010 18:03:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O15FP-0006m4-Tz
	for grub-devel@gnu.org; Sun, 11 Apr 2010 18:03:20 -0400
Received: from [140.186.70.92] (port=57642 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O15FO-0006lw-37
	for grub-devel@gnu.org; Sun, 11 Apr 2010 18:03:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <szymon@janc.net.pl>) id 1O15FL-0003Ka-Ex
	for grub-devel@gnu.org; Sun, 11 Apr 2010 18:03:17 -0400
Received: from stallman.rootnode.net ([89.248.165.10]:45423)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <szymon@janc.net.pl>) id 1O15FL-0003K8-4h
	for grub-devel@gnu.org; Sun, 11 Apr 2010 18:03:15 -0400
Received: from athlon.localnet (chello089077013017.chello.pl [89.77.13.17])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by stallman.rootnode.net (Exchange) with ESMTP id 3B7F8C268
	for <grub-devel@gnu.org>; Mon, 12 Apr 2010 00:03:13 +0200 (CEST)
From: Szymon Janc <szymon@janc.net.pl>
To: grub-devel@gnu.org
Date: Mon, 12 Apr 2010 00:03:42 +0200
User-Agent: KMail/1.13.2 (Linux/2.6.32-4-686; KDE/4.4.2; i686; ; )
MIME-Version: 1.0
Content-Type: Multipart/Mixed;
  boundary="Boundary-00=_+ckwLdyrpPaNw5L"
Message-Id: <201004120003.42265.szymon@janc.net.pl>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Compressed modules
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
X-List-Received-Date: Sun, 11 Apr 2010 22:03:20 -0000

--Boundary-00=_+ckwLdyrpPaNw5L
Content-Type: Text/Plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hello,

Attached patch adds support for compressing modules (and locales) with gzip or 
xz. /boot/grub size is reduced ~45-55%.

I haven't done any real performance tests but here is short summary from 
virtualbox (no gfxmenu and no unicode font) - time measured start after  
grub_machine_init() and stop after menu_init() :
no compression:  ~980 ms
gzip: ~890 ms
xz: ~950 ms

I must say that results are far better then I've expected. It should be even 
more interesting with other compressors - like LZO which is designed for 
decompression speed and produces file ~10% larger compared to gzip --best

Please keep in mind that compressed fonts are special use case (random access, 
use of bufio) which would require further evaluation and implemenation (pseudo 
random access is possible in gzip/xz, but not implemented yet in xzio, didn't 
check gzio status) for not being extremely suboptimal. I'll try to adress this 
issue in future after some thinking through.

Patch depends on transparent io and xz compression support. (to boot with xz 
compression also 07a_xzio_fix.diff is required)

Please test and comment.

-- 
Szymon K. Janc
szymon@janc.net.pl // GG: 1383435

--Boundary-00=_+ckwLdyrpPaNw5L
Content-Type: text/x-patch;
  charset="UTF-8";
  name="08_compessed_modules.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename="08_compessed_modules.diff"

=== modified file 'util/grub-install.in'
--- util/grub-install.in	2010-04-03 18:52:06 +0000
+++ util/grub-install.in	2010-04-10 20:36:33 +0000
@@ -71,6 +71,7 @@
   -h, --help              print this message and exit
   -v, --version           print the version information and exit
   --modules=MODULES       pre-load specified modules MODULES
+  --compress=COMPRESSOR   compress data with COMPRESSOR (gzip or xz)
   --root-directory=DIR    install GRUB images under the directory DIR
                           instead of the root directory
   --grub-setup=FILE       use FILE as grub-setup
@@ -116,6 +117,12 @@
 	exit 0 ;;
     --modules=*)
 	modules=`echo "$option" | sed 's/--modules=//'` ;;
+	  --compress=*)
+	  compress=`echo "$option" | sed 's/--compress=//'`
+  if [ "$compress" != "xz" ] && [ "$compress" != "gzip" ] ; then
+    echo "Unknown compressor "$compress". Supported: gzip, xz."
+    exit 1
+  fi ;; 
     --font=*)
 	font=`echo "$option" | sed 's/--font=//'` ;;
     --root-directory=*)
@@ -244,13 +251,69 @@
     exit 1
 fi
 
+# Set compressor and decompressor module
+if [ "$compress" = "gzip" ]; then
+  compressor=`whereis -b gzip|cut -c 7-`
+  
+  if [ "$compressor" = "" ] ; then
+    echo "Specified gzip compression but gzip binary not found."
+    exit 1
+  fi
+  
+  compressor_opt=" --best"
+  compressor_opt_bzj=""
+  decmod="gzio"
+elif [ "$compress" = "xz" ]; then
+  compressor=`whereis -b xz|cut -c 5-`
+  
+  if [ "$compressor" = "" ] ; then
+    echo "Specified xz compression but xz binary not found."
+    exit 1
+  fi
+  
+  compressor_opt=" --lzma2=dict=64KiB --check=crc32"
+  decmod="xzio"
+  
+  if [ "$target_cpu" = "i386" ] || [ "$target_cpu" = "x86_64" ] ; then
+    compressor_opt_bzj=" --x86=start=0"
+  elif [ "$target_cpu" = "powerpc" ] ; then
+    compressor_opt_bzj=" --powerpc=start=0"
+  elif [ "$target_cpu" = "sparc64" ] ; then
+    compressor_opt_bzj=" --sparc=start=0"
+  fi
+  
+fi
+
+# Check compressor dependencies.
+find_dep()
+{
+  tmp=`grep ^$1: ${pkglibdir}/moddep.lst|sed s/"$1:"//`
+  if [ "$tmp" = "" ] ; then return ; fi
+  decmod="$decmod $tmp"
+  for i in $tmp ;do find_dep $i ; done
+}
+
+if [ "$decmod" != "" ] ; then
+  find_dep $decmod
+  decmod=`echo $decmod|tr " " "\n"|sort|uniq|tr "\n" " "`
+fi
+
 # Copy the GRUB images to the GRUB directory.
 for file in ${grubdir}/*.mod ${grubdir}/*.lst ${grubdir}/*.img ${grubdir}/efiemu??.o; do
     if test -f $file && [ "`basename $file`" != menu.lst ]; then
 	rm -f $file || exit 1
     fi
 done
-for file in ${pkglibdir}/*.mod ${pkglibdir}/*.lst; do
+for file in ${pkglibdir}/*.mod; do
+  temp=`basename $file .mod`
+  temp=`echo $decmod | tr " " "\n" | grep "^$temp$"`
+  if [ "$compressor" = "" ] || [ "$temp" != "" ] ; then
+    cp -f $file ${grubdir} || exit 1
+  else
+    $compressor $compressor_opt_bcj $compressor_opt $file -c > ${grubdir}/`basename $file` || exit 1
+  fi
+done
+for file in ${pkglibdir}/*.lst; do
     cp -f $file ${grubdir} || exit 1
 done
 if [ "${target_cpu}-${platform}" = "i386-pc" ] || [ "${target_cpu}-${platform}" = "sparc64-ieee1275" ] ; then
@@ -265,7 +328,11 @@
 mkdir -p ${grubdir}/locale/
 for dir in ${localedir}/*; do
     if test -f "$dir/LC_MESSAGES/grub.mo"; then
+      if [ "$compressor" = "" ] ; then
         cp -f "$dir/LC_MESSAGES/grub.mo" "${grubdir}/locale/${dir##*/}.mo"
+      else
+        $compressor $compressor_opt $dir/LC_MESSAGES/grub.mo -c > ${grubdir}/locale/${dir##*/}.mo
+      fi
     fi
 done
 
@@ -299,6 +366,7 @@
 modules="$modules $disk_module"
 modules="$modules $fs_module $partmap_module $devabstraction_module"
 
+
 relative_grubdir=`make_system_path_relative_to_its_root ${grubdir}` || exit 1
 if [ "x${relative_grubdir}" = "x" ] ; then
     relative_grubdir=/
@@ -307,6 +375,17 @@
 prefix_drive=
 config_opt=
 
+# Remove embed config file.
+rm -f ${grubdir}/load.cfg
+
+if [ "$compress" = "gzip" ]; then
+  config_opt="-c ${grubdir}/load.cfg "
+  echo "insmod gzio" >> ${grubdir}/load.cfg
+elif [ "$compress" = "xz" ]; then
+  config_opt="-c ${grubdir}/load.cfg "
+  echo "insmod xzio" >> ${grubdir}/load.cfg
+fi
+
 if [ "x${devabstraction_module}" = "x" ] ; then
     if [ x"${install_device}" != x ]; then
       if echo "${install_device}" | grep -qx "(.*)" ; then
@@ -327,7 +406,7 @@
           echo "UUID needed with ata mod, but the filesystem containing ${grubdir} does not support UUIDs." 1>&2
           exit 1
         fi
-        echo "search.fs_uuid ${uuid} root " > ${grubdir}/load.cfg
+        echo "search.fs_uuid ${uuid} root " >> ${grubdir}/load.cfg
 	echo 'set prefix=($root)'"${relative_grubdir}" >> ${grubdir}/load.cfg
 	config_opt="-c ${grubdir}/load.cfg "
         modules="$modules search_fs_uuid"
@@ -337,7 +416,7 @@
           echo "You attempted a cross-disk install, but the filesystem containing ${grubdir} does not support UUIDs." 1>&2
           exit 1
         fi
-        echo "search.fs_uuid ${uuid} root " > ${grubdir}/load.cfg
+        echo "search.fs_uuid ${uuid} root " >> ${grubdir}/load.cfg
 	echo 'set prefix=($root)'"${relative_grubdir}" >> ${grubdir}/load.cfg
 	config_opt="-c ${grubdir}/load.cfg "
         modules="$modules search_fs_uuid"


--Boundary-00=_+ckwLdyrpPaNw5L--


