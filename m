Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oy7gw-0004ZV-IW
	for mharc-grub-devel@gnu.org; Tue, 21 Sep 2010 14:35:46 -0400
Received: from [140.186.70.92] (port=45039 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oy7gp-0004Rz-S5
	for grub-devel@gnu.org; Tue, 21 Sep 2010 14:35:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oy7gm-0003jI-CA
	for grub-devel@gnu.org; Tue, 21 Sep 2010 14:35:39 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:51008)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oy7gl-0003ig-Mg
	for grub-devel@gnu.org; Tue, 21 Sep 2010 14:35:36 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oy7gi-0000nV-S4
	for grub-devel@gnu.org; Tue, 21 Sep 2010 18:35:33 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Oy7gh-0000UL-00; Tue, 21 Sep 2010 19:35:31 +0100
Date: Tue, 21 Sep 2010 19:35:30 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100921183525.GP21862@riva.ucam.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="r3RYAYa9cXQlbOHD"
Content-Disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH] Re-enable grub-extras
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
X-List-Received-Date: Tue, 21 Sep 2010 18:35:43 -0000


--r3RYAYa9cXQlbOHD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Here's a patch to re-enable grub-extras by allowing extra modules to
provide Autogen definitions files.  A few things to note:

  * I had to have autogen.sh create 'contrib' symlinks in the source
    tree, as Automake got hopelessly confused when I had $(GRUB_CONTRIB)
    in source file names - automatic dependency handling in particular
    broke in some thoroughly tortuous ways.  I don't think this is too
    ugly but you might like to know why I did it!

  * I added the facility for image blocks in .def files to override the
    image extension, in order to translate ntldr-img's build system
    reasonably faithfully.

  * This patch supports extra modules providing either Makefile.core.def
    (for extra target objects, built from grub-core) or
    Makefile.util.def (for extra utility programs, built from the top
    level).  I don't have any examples of the latter right now, but it
    was easy to provide both and might save somebody scratching their
    head working out how to do it later.

  * Extra modules may also provide Makefile.common with literal Automake
    input, for those cases where it's too hard to cram things into
    Autogen.

  * I know we don't normally discuss grub-extras patches here, but it
    seems difficult not to in this case.  I've attached the patches
    required for each of the five grub-extras modules I know about to
    this mail.

  * grldr.img used to have build rules but not actually be built
    automatically; it's now built automatically.  I didn't think it was
    worth the contortions to try to fix this.

2010-09-21  Colin Watson  <cjwatson@ubuntu.com>

	Re-enable grub-extras.

	* Makefile.am: Include Makefile.extras.am.
	* grub-core/Makefile.am: Likewise.
	* autogen.sh: Create symlinks to ${GRUB_CONTRIB} if necessary to
	avoid confusing Automake.  Run autogen for each extra module.
	* .bzrignore: Add Makefile.extras.am, contrib,
	grub-core/Makefile.extras.am, and grub-core/contrib.

	* gentpl.py (image): Allow definitions files to override the image
	extension.

=== modified file '.bzrignore'
--- .bzrignore	2010-09-20 13:03:47 +0000
+++ .bzrignore	2010-09-21 18:05:33 +0000
@@ -104,9 +104,13 @@ grub-core/lib/libgcrypt-grub
 **/.deps-core
 **/.dirstamp
 Makefile.util.am
+Makefile.extras.am
+contrib
 grub-core/Makefile.core.am
 grub-core/Makefile.gcry.am
 grub-core/Makefile.gcry.def
+grub-core/Makefile.extras.am
+grub-core/contrib
 grub-core/genmod.sh
 grub-core/gensyminfo.sh
 grub-core/*.module

=== modified file 'Makefile.am'
--- Makefile.am	2010-09-20 12:55:49 +0000
+++ Makefile.am	2010-09-21 13:18:03 +0000
@@ -19,6 +19,7 @@ CPPFLAGS_PROGRAM += $(CPPFLAGS_GNULIB)
 CCASFLAGS_PROGRAM += $(CCASFLAGS_GNULIB)
 
 include $(srcdir)/Makefile.util.am
+include $(srcdir)/Makefile.extras.am
 
 # XXX Use Automake's LEX & YACC support
 grub_script.tab.h: $(top_srcdir)/grub-core/script/parser.y

=== modified file 'autogen.sh'
--- autogen.sh	2010-08-23 08:37:29 +0000
+++ autogen.sh	2010-09-21 16:09:03 +0000
@@ -18,6 +18,37 @@ autogen -T Makefile.tpl Makefile.util.de
 autogen -T Makefile.tpl grub-core/Makefile.core.def | sed -e '/^$/{N;/^\n$/D;}' > grub-core/Makefile.core.am
 autogen -T Makefile.tpl grub-core/Makefile.gcry.def | sed -e '/^$/{N;/^\n$/D;}' > grub-core/Makefile.gcry.am
 
+# Automake doesn't like including files from a path outside the project.
+if [ "x${GRUB_CONTRIB}" != x ] && [ "x${GRUB_CONTRIB}" != xcontrib ]; then
+  rm -f contrib grub-core/contrib
+  ln -s "${GRUB_CONTRIB}" contrib
+  ln -s ../contrib grub-core/contrib
+fi
+
+> grub-core/Makefile.extras.am
+for extra in contrib/*/Makefile.core.def; do
+  if test -e "$extra"; then
+    extra_name="$(basename "$(dirname "$extra")")"
+    autogen -T Makefile.tpl "$extra" | sed -e '/^$/{N;/^\n$/D;}' > "contrib/$extra_name/Makefile.core.am"
+    if test -e "contrib/$extra_name/Makefile.common"; then
+      echo "include contrib/$extra_name/Makefile.common" >> grub-core/Makefile.extras.am
+    fi
+    echo "include contrib/$extra_name/Makefile.core.am" >> grub-core/Makefile.extras.am
+  fi
+done
+
+> Makefile.extras.am
+for extra in contrib/*/Makefile.util.def; do
+  if test -e "$extra"; then
+    extra_name="$(basename "$(dirname "$extra")")"
+    autogen -T Makefile.tpl "$extra" | sed -e '/^$/{N;/^\n$/D;}' > "contrib/$extra_name/Makefile.util.am"
+    if test -e "contrib/$extra_name/Makefile.common"; then
+      echo "include contrib/$extra_name/Makefile.common" >> Makefile.extras.am
+    fi
+    echo "include contrib/$extra_name/Makefile.util.am" >> Makefile.extras.am
+  fi
+done
+
 echo "Saving timestamps..."
 echo timestamp > stamp-h.in
 

=== modified file 'gentpl.py'
--- gentpl.py	2010-09-19 13:24:45 +0000
+++ gentpl.py	2010-09-21 17:35:56 +0000
@@ -328,9 +328,10 @@ def image(platform):
     r += gvar_add("BUILT_SOURCES", "$(nodist_" + cname() + "_SOURCES)")
     r += gvar_add("CLEANFILES", "$(nodist_" + cname() + "_SOURCES)")
 
-    r += gvar_add("platform_DATA", "[+ name +].img")
-    r += gvar_add("CLEANFILES", "[+ name +].img")
-    r += rule("[+ name +].img", "[+ name +].image$(EXEEXT)", """
+    extension = "[+ IF extension defined +][+ extension +][+ ELSE +]img[+ ENDIF +]"
+    r += gvar_add("platform_DATA", "[+ name +]." + extension)
+    r += gvar_add("CLEANFILES", "[+ name +]." + extension)
+    r += rule("[+ name +]." + extension, "[+ name +].image$(EXEEXT)", """
 if test x$(USE_APPLE_CC_FIXES) = xyes; then \
   $(MACHO2IMG) $< $@; \
 else \

=== modified file 'grub-core/Makefile.am'
--- grub-core/Makefile.am	2010-09-19 20:22:43 +0000
+++ grub-core/Makefile.am	2010-09-21 13:17:52 +0000
@@ -52,6 +52,7 @@ CLEANFILES += grub_script.yy.c grub_scri
 
 include $(srcdir)/Makefile.core.am
 include $(srcdir)/Makefile.gcry.am
+include $(srcdir)/Makefile.extras.am
 
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/cache.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/command.h

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

--r3RYAYa9cXQlbOHD
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="915resolution.patch"

=== added file '.bzrignore'
--- .bzrignore	1970-01-01 00:00:00 +0000
+++ .bzrignore	2010-09-21 17:58:53 +0000
@@ -0,0 +1,3 @@
+**/.deps-core
+**/.dirstamp
+Makefile.core.am

=== added file 'Makefile.core.def'
--- Makefile.core.def	1970-01-01 00:00:00 +0000
+++ Makefile.core.def	2010-09-21 16:09:08 +0000
@@ -0,0 +1,8 @@
+AutoGen definitions Makefile.tpl;
+
+module = {
+  name = '915resolution';
+  i386_pc = 'contrib/915resolution/915resolution.c';
+  cflags = -Wno-error;
+  enable = i386_pc;
+};

=== removed directory 'conf'
=== removed file 'conf/common.rmk'
--- conf/common.rmk	2009-11-29 21:11:48 +0000
+++ conf/common.rmk	1970-01-01 00:00:00 +0000
@@ -1,2 +0,0 @@
-# -*- makefile -*-
--include $(GRUB_CONTRIB)/915resolution/conf/$(target_cpu)-$(platform).mk

=== removed file 'conf/i386-pc.rmk'
--- conf/i386-pc.rmk	2009-10-26 20:15:26 +0000
+++ conf/i386-pc.rmk	1970-01-01 00:00:00 +0000
@@ -1,6 +0,0 @@
-# -*- makefile -*-
-
-pkglib_MODULES += 915resolution.mod
-915resolution_mod_SOURCES = $(GRUB_CONTRIB)/915resolution/915resolution.c
-915resolution_mod_CFLAGS = $(COMMON_CFLAGS) -Wno-error
-915resolution_mod_LDFLAGS = $(COMMON_LDFLAGS)


--r3RYAYa9cXQlbOHD
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="gpxe.patch"

=== modified file '.bzrignore'
--- .bzrignore	2009-12-22 00:12:41 +0000
+++ .bzrignore	2010-09-21 18:31:40 +0000
@@ -1 +1,3 @@
-conf/common.mk
+**/.deps-core
+**/.dirstamp
+Makefile.core.am

=== added file 'Makefile.common'
--- Makefile.common	1970-01-01 00:00:00 +0000
+++ Makefile.common	2010-09-21 17:44:16 +0000
@@ -0,0 +1,2 @@
+GPXE_CPPFLAGS = '-DFILE_LICENCE(x)=' -Icontrib/gpxe/src/include -Icontrib/gpxe/include_wrap
+GPXE_CFLAGS = -Wno-pointer-arith -Wno-error

=== added file 'Makefile.core.def'
--- Makefile.core.def	1970-01-01 00:00:00 +0000
+++ Makefile.core.def	2010-09-21 17:51:41 +0000
@@ -0,0 +1,431 @@
+AutoGen definitions Makefile.tpl;
+
+module = {
+  name = gpxe;
+  common = 'contrib/gpxe/wrap/wrap.c';
+  common = 'contrib/gpxe/wrap/pci.c';
+  common = 'contrib/gpxe/wrap/nic.c';
+  common = 'contrib/gpxe/src/net/80211/net80211.c';
+  common = 'contrib/gpxe/src/net/80211/rc80211.c';
+  common = 'contrib/gpxe/src/net/arp.c';
+  common = 'contrib/gpxe/src/net/dhcpopts.c';
+  common = 'contrib/gpxe/src/net/dhcppkt.c';
+  common = 'contrib/gpxe/src/net/ethernet.c';
+  common = 'contrib/gpxe/src/net/fakedhcp.c';
+  common = 'contrib/gpxe/src/net/icmp.c';
+  common = 'contrib/gpxe/src/net/iobpad.c';
+  common = 'contrib/gpxe/src/net/ipv4.c';
+  common = 'contrib/gpxe/src/net/netdevice.c';
+  common = 'contrib/gpxe/src/net/netdev_settings.c';
+  common = 'contrib/gpxe/src/net/nullnet.c';
+  common = 'contrib/gpxe/src/net/rarp.c';
+  common = 'contrib/gpxe/src/net/retry.c';
+  common = 'contrib/gpxe/src/net/tcp/http.c';
+  common = 'contrib/gpxe/src/net/tcp.c';
+  common = 'contrib/gpxe/src/net/tcpip.c';
+  common = 'contrib/gpxe/src/net/udp/dhcp.c';
+  common = 'contrib/gpxe/src/net/udp/dns.c';
+  common = 'contrib/gpxe/src/net/udp/slam.c';
+  common = 'contrib/gpxe/src/net/udp/tftp.c';
+  common = 'contrib/gpxe/src/net/udp.c';
+  common = 'contrib/gpxe/src/core/base64.c';
+  common = 'contrib/gpxe/src/core/nvo.c';
+  common = 'contrib/gpxe/src/core/uri.c';
+  common = 'contrib/gpxe/src/core/uuid.c';
+  common = 'contrib/gpxe/src/core/random.c';
+  common = 'contrib/gpxe/src/core/open.c';
+  common = 'contrib/gpxe/src/core/cwuri.c';
+  common = 'contrib/gpxe/src/core/linebuf.c';
+  common = 'contrib/gpxe/src/core/xfer.c';
+  common = 'contrib/gpxe/src/core/settings.c';
+  common = 'contrib/gpxe/src/core/iobuf.c';
+  common = 'contrib/gpxe/src/core/refcnt.c';
+  common = 'contrib/gpxe/src/core/bitmap.c';
+  common = 'contrib/gpxe/src/core/process.c';
+  common = 'contrib/gpxe/src/core/job.c';
+  common = 'contrib/gpxe/src/core/resolv.c';
+  common = 'contrib/gpxe/src/core/interface.c';
+  common = 'contrib/gpxe/src/core/basename.c';
+  common = 'contrib/gpxe/src/core/misc.c';
+  common = 'contrib/gpxe/src/hci/strerror.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_infiniband;
+  common = 'contrib/gpxe/src/net/infiniband/ib_cm.c';
+  common = 'contrib/gpxe/src/net/infiniband/ib_cmrc.c';
+  common = 'contrib/gpxe/src/net/infiniband/ib_mcast.c';
+  common = 'contrib/gpxe/src/net/infiniband/ib_mi.c';
+  common = 'contrib/gpxe/src/net/infiniband/ib_packet.c';
+  common = 'contrib/gpxe/src/net/infiniband/ib_pathrec.c';
+  common = 'contrib/gpxe/src/net/infiniband/ib_sma.c';
+  common = 'contrib/gpxe/src/net/infiniband/ib_smc.c';
+  common = 'contrib/gpxe/src/net/infiniband/ib_srp.c';
+  common = 'contrib/gpxe/src/net/infiniband.c';
+  common = 'contrib/gpxe/src/drivers/net/ipoib.c';
+  common = 'contrib/gpxe/src/drivers/block/scsi.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_3c529;
+  common = 'contrib/gpxe/src/drivers/net/3c529.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_3c595;
+  common = 'contrib/gpxe/src/drivers/net/3c595.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_3c5x9;
+  common = 'contrib/gpxe/src/drivers/net/3c5x9.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_3c90x;
+  common = 'contrib/gpxe/src/drivers/net/3c90x.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_davicom;
+  common = 'contrib/gpxe/src/drivers/net/davicom.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_depca;
+  common = 'contrib/gpxe/src/drivers/net/depca.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_dmfe;
+  common = 'contrib/gpxe/src/drivers/net/dmfe.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_eepro100;
+  common = 'contrib/gpxe/src/drivers/net/eepro100.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_eepro;
+  common = 'contrib/gpxe/src/drivers/net/eepro.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_epic100;
+  common = 'contrib/gpxe/src/drivers/net/epic100.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_ipoib;
+  common = 'contrib/gpxe/src/drivers/net/ipoib.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_legacy;
+  common = 'contrib/gpxe/src/drivers/net/legacy.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_natsemi;
+  common = 'contrib/gpxe/src/drivers/net/natsemi.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_ne2k_isa;
+  common = 'contrib/gpxe/src/drivers/net/ne2k_isa.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_ns83820;
+  common = 'contrib/gpxe/src/drivers/net/ns83820.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_ns8390;
+  common = 'contrib/gpxe/src/drivers/net/ns8390.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_pnic;
+  common = 'contrib/gpxe/src/drivers/net/pnic.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_rtl8139;
+  common = 'contrib/gpxe/src/drivers/net/rtl8139.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_sis900;
+  common = 'contrib/gpxe/src/drivers/net/sis900.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_smc9000;
+  common = 'contrib/gpxe/src/drivers/net/smc9000.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_tulip;
+  common = 'contrib/gpxe/src/drivers/net/tulip.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_w89c840;
+  common = 'contrib/gpxe/src/drivers/net/w89c840.c';
+  /* Fails to preprocess without -Os!  */
+  cppflags = '$(GPXE_CPPFLAGS) -Os';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_nvs;
+  common = 'contrib/gpxe/src/drivers/nvs/nvs.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_spi;
+  common = 'contrib/gpxe/src/drivers/nvs/spi.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_threewire;
+  common = 'contrib/gpxe/src/drivers/nvs/threewire.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_bitbash;
+  common = 'contrib/gpxe/src/drivers/bitbash/bitbash.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_i2c_bit;
+  common = 'contrib/gpxe/src/drivers/bitbash/i2c_bit.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_spi_bit;
+  common = 'contrib/gpxe/src/drivers/bitbash/spi_bit.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+#if 0
+
+/* Following ones require MII support which is GPLv2.  */
+
+module = {
+  name = gpxe_amd8111e;
+  common = 'contrib/gpxe/src/drivers/net/amd8111e.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_atl1e;
+  common = 'contrib/gpxe/src/drivers/net/atl1e.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_b44;
+  common = 'contrib/gpxe/src/drivers/net/b44.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_bnx2;
+  common = 'contrib/gpxe/src/drivers/net/bnx2.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_etherfabric;
+  common = 'contrib/gpxe/src/drivers/net/etherfabric.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_forcedeth;
+  common = 'contrib/gpxe/src/drivers/net/forcedeth.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_pcnet32;
+  common = 'contrib/gpxe/src/drivers/net/pcnet32.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_mtd80x;
+  common = 'contrib/gpxe/src/drivers/net/mtd80x.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_r8169;
+  common = 'contrib/gpxe/src/drivers/net/r8169.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_sundance;
+  common = 'contrib/gpxe/src/drivers/net/sundance.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_tlan;
+  common = 'contrib/gpxe/src/drivers/net/tlan.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+/* Following is wireless (disabled for now).  */
+
+module = {
+  name = gpxe_prism2;
+  common = 'contrib/gpxe/src/drivers/net/prism2.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_prism2_plx;
+  common = 'contrib/gpxe/src/drivers/net/prism2_plx.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_ath5k;
+  common = 'contrib/gpxe/src/drivers/net/ath5k/ath5k_attach.c';
+  common = 'contrib/gpxe/src/drivers/net/ath5k/ath5k.c';
+  common = 'contrib/gpxe/src/drivers/net/ath5k/ath5k_caps.c';
+  common = 'contrib/gpxe/src/drivers/net/ath5k/ath5k_desc.c';
+  common = 'contrib/gpxe/src/drivers/net/ath5k/ath5k_dma.c';
+  common = 'contrib/gpxe/src/drivers/net/ath5k/ath5k_eeprom.c';
+  common = 'contrib/gpxe/src/drivers/net/ath5k/ath5k_gpio.c';
+  common = 'contrib/gpxe/src/drivers/net/ath5k/ath5k_initvals.c';
+  common = 'contrib/gpxe/src/drivers/net/ath5k/ath5k_pcu.c';
+  common = 'contrib/gpxe/src/drivers/net/ath5k/ath5k_phy.c';
+  common = 'contrib/gpxe/src/drivers/net/ath5k/ath5k_qcu.c';
+  common = 'contrib/gpxe/src/drivers/net/ath5k/ath5k_reset.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+/* Following require ISA/ISAPNP.  Disable for now.  */
+
+module = {
+  name = gpxe_3c509;
+  common = 'contrib/gpxe/src/drivers/net/3c509.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = gpxe_3c515;
+  common = 'contrib/gpxe/src/drivers/net/3c515.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+/* Following uses crypto.  Disable for now.  */
+
+module = {
+  name = https;
+  common = 'contrib/gpxe/src/net/tcp/https.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = tls;
+  common = 'contrib/gpxe/src/net/tls.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = aoe;
+  common = 'contrib/gpxe/src/net/aoe.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+module = {
+  name = iscsi;
+  common = 'contrib/gpxe/src/net/tcp/iscsi.c';
+  cppflags = '$(GPXE_CPPFLAGS)';
+  cflags = '$(GPXE_CFLAGS)';
+};
+
+#endif

=== removed directory 'conf'
=== removed file 'conf/common.rmk'
--- conf/common.rmk	2009-12-30 18:10:26 +0000
+++ conf/common.rmk	1970-01-01 00:00:00 +0000
@@ -1,323 +0,0 @@
-# -*- makefile -*-
-
-GPXE_CFLAGS=$(COMMON_CFLAGS) '-DFILE_LICENCE(x)=' -I$(GRUB_CONTRIB)/gpxe/src/include -I$(GRUB_CONTRIB)/gpxe/include_wrap -Wno-pointer-arith -Wno-error
-
-# For gpxe.mod
-pkglib_MODULES += gpxe.mod
-gpxe_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/wrap/wrap.c \
-	$(GRUB_CONTRIB)/gpxe/wrap/pci.c \
-	$(GRUB_CONTRIB)/gpxe/wrap/nic.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/80211/net80211.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/80211/rc80211.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/arp.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/dhcpopts.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/dhcppkt.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/ethernet.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/fakedhcp.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/icmp.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/iobpad.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/ipv4.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/netdevice.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/netdev_settings.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/nullnet.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/rarp.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/retry.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/tcp/http.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/tcp.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/tcpip.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/udp/dhcp.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/udp/dns.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/udp/slam.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/udp/tftp.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/udp.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/base64.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/nvo.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/uri.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/uuid.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/random.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/open.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/cwuri.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/linebuf.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/xfer.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/settings.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/iobuf.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/refcnt.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/bitmap.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/process.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/job.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/resolv.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/interface.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/basename.c \
-	$(GRUB_CONTRIB)/gpxe/src/core/misc.c \
-	$(GRUB_CONTRIB)/gpxe/src/hci/strerror.c
-gpxe_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_infiniband.mod
-gpxe_infiniband_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/net/infiniband/ib_cm.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/infiniband/ib_cmrc.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/infiniband/ib_mcast.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/infiniband/ib_mi.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/infiniband/ib_packet.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/infiniband/ib_pathrec.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/infiniband/ib_sma.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/infiniband/ib_smc.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/infiniband/ib_srp.c \
-	$(GRUB_CONTRIB)/gpxe/src/net/infiniband.c \
-	$(GRUB_CONTRIB)/gpxe/src/drivers/net/ipoib.c \
-	$(GRUB_CONTRIB)/gpxe/src/drivers/block/scsi.c
-gpxe_infiniband_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_infiniband_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_3c529.mod
-gpxe_3c529_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/3c529.c
-gpxe_3c529_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_3c529_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_3c595.mod
-gpxe_3c595_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/3c595.c
-gpxe_3c595_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_3c595_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_3c5x9.mod
-gpxe_3c5x9_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/3c5x9.c
-gpxe_3c5x9_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_3c5x9_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_3c90x.mod
-gpxe_3c90x_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/3c90x.c
-gpxe_3c90x_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_3c90x_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_davicom.mod
-gpxe_davicom_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/davicom.c
-gpxe_davicom_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_davicom_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_depca.mod
-gpxe_depca_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/depca.c
-gpxe_depca_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_depca_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_dmfe.mod
-gpxe_dmfe_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/dmfe.c
-gpxe_dmfe_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_dmfe_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_eepro100.mod
-gpxe_eepro100_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/eepro100.c
-gpxe_eepro100_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_eepro100_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_eepro.mod
-gpxe_eepro_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/eepro.c
-gpxe_eepro_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_eepro_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_epic100.mod
-gpxe_epic100_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/epic100.c
-gpxe_epic100_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_epic100_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_ipoib.mod
-gpxe_ipoib_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/ipoib.c
-gpxe_ipoib_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_ipoib_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_legacy.mod
-gpxe_legacy_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/legacy.c
-gpxe_legacy_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_legacy_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_natsemi.mod
-gpxe_natsemi_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/natsemi.c
-gpxe_natsemi_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_natsemi_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_ne2k_isa.mod
-gpxe_ne2k_isa_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/ne2k_isa.c
-gpxe_ne2k_isa_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_ne2k_isa_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_ns83820.mod
-gpxe_ns83820_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/ns83820.c
-gpxe_ns83820_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_ns83820_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_ns8390.mod
-gpxe_ns8390_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/ns8390.c
-gpxe_ns8390_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_ns8390_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_pnic.mod
-gpxe_pnic_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/pnic.c
-gpxe_pnic_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_pnic_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_rtl8139.mod
-gpxe_rtl8139_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/rtl8139.c
-gpxe_rtl8139_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_rtl8139_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_sis900.mod
-gpxe_sis900_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/sis900.c
-gpxe_sis900_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_sis900_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_smc9000.mod
-gpxe_smc9000_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/smc9000.c
-gpxe_smc9000_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_smc9000_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_tulip.mod
-gpxe_tulip_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/tulip.c
-gpxe_tulip_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_tulip_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_w89c840.mod
-gpxe_w89c840_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/w89c840.c
-gpxe_w89c840_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_w89c840_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_nvs.mod
-gpxe_nvs_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/nvs/nvs.c
-gpxe_nvs_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_nvs_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_spi.mod
-gpxe_spi_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/nvs/spi.c
-gpxe_spi_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_spi_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_threewire.mod
-gpxe_threewire_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/nvs/threewire.c
-gpxe_threewire_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_threewire_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_bitbash.mod
-gpxe_bitbash_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/bitbash/bitbash.c
-gpxe_bitbash_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_bitbash_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_i2c_bit.mod
-gpxe_i2c_bit_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/bitbash/i2c_bit.c
-gpxe_i2c_bit_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_i2c_bit_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += gpxe_spi_bit.mod
-gpxe_spi_bit_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/bitbash/spi_bit.c
-gpxe_spi_bit_mod_CFLAGS = $(GPXE_CFLAGS)
-gpxe_spi_bit_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#Following ones require MII support which is GPLv2.
-
-#pkglib_MODULES += gpxe_amd8111e.mod
-#gpxe_amd8111e_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/amd8111e.c
-#gpxe_amd8111e_mod_CFLAGS = $(GPXE_CFLAGS)
-#gpxe_amd8111e_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#pkglib_MODULES += gpxe_atl1e.mod
-#gpxe_atl1e_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/atl1e.c
-#gpxe_atl1e_mod_CFLAGS = $(GPXE_CFLAGS)
-#gpxe_atl1e_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#pkglib_MODULES += gpxe_b44.mod
-#gpxe_b44_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/b44.c
-#gpxe_b44_mod_CFLAGS = $(GPXE_CFLAGS)
-#gpxe_b44_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#pkglib_MODULES += gpxe_bnx2.mod
-#gpxe_bnx2_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/bnx2.c
-#gpxe_bnx2_mod_CFLAGS = $(GPXE_CFLAGS)
-#gpxe_bnx2_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#pkglib_MODULES += gpxe_etherfabric.mod
-#gpxe_etherfabric_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/etherfabric.c
-#gpxe_etherfabric_mod_CFLAGS = $(GPXE_CFLAGS)
-#gpxe_etherfabric_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#pkglib_MODULES += gpxe_forcedeth.mod
-#gpxe_forcedeth_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/forcedeth.c
-#gpxe_forcedeth_mod_CFLAGS = $(GPXE_CFLAGS)
-#gpxe_forcedeth_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#pkglib_MODULES += gpxe_pcnet32.mod
-#gpxe_pcnet32_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/pcnet32.c
-#gpxe_pcnet32_mod_CFLAGS = $(GPXE_CFLAGS)
-#gpxe_pcnet32_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#pkglib_MODULES += gpxe_mtd80x.mod
-#gpxe_mtd80x_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/mtd80x.c
-#gpxe_mtd80x_mod_CFLAGS = $(GPXE_CFLAGS)
-#gpxe_mtd80x_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#pkglib_MODULES += gpxe_r8169.mod
-#gpxe_r8169_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/r8169.c
-#gpxe_r8169_mod_CFLAGS = $(GPXE_CFLAGS)
-#gpxe_r8169_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#pkglib_MODULES += gpxe_sundance.mod
-#gpxe_sundance_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/sundance.c
-#gpxe_sundance_mod_CFLAGS = $(GPXE_CFLAGS)
-#gpxe_sundance_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#pkglib_MODULES += gpxe_tlan.mod
-#gpxe_tlan_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/tlan.c
-#gpxe_tlan_mod_CFLAGS = $(GPXE_CFLAGS)
-#gpxe_tlan_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#Following is wireless (disabled for now)
-
-#pkglib_MODULES += gpxe_prism2.mod
-#gpxe_prism2_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/prism2.c
-#gpxe_prism2_mod_CFLAGS = $(GPXE_CFLAGS)
-#	gpxe_prism2_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#pkglib_MODULES += gpxe_prism2_pci.mod
-#gpxe_prism2_pci_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/prism2_pci.c
-#gpxe_prism2_pci_mod_CFLAGS = $(GPXE_CFLAGS)
-#gpxe_prism2_pci_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#pkglib_MODULES += gpxe_prism2_plx.mod
-#gpxe_prism2_plx_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/prism2_plx.c
-#gpxe_prism2_plx_mod_CFLAGS = $(GPXE_CFLAGS)
-#gpxe_prism2_plx_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#pkglib_MODULES += gpxe_ath5k.mod
-#gpxe_ath5k_mod_SOURCES += $(GRUB_CONTRIB)/gpxe/src/drivers/net/ath5k/ath5k_attach.c $(GRUB_CONTRIB)/gpxe/src/drivers/net/ath5k/ath5k.c $(GRUB_CONTRIB)/gpxe/src/drivers/net/ath5k/ath5k_caps.c $(GRUB_CONTRIB)/gpxe/src/drivers/net/ath5k/ath5k_desc.c $(GRUB_CONTRIB)/gpxe/src/drivers/net/ath5k/ath5k_dma.c $(GRUB_CONTRIB)/gpxe/src/drivers/net/ath5k/ath5k_eeprom.c $(GRUB_CONTRIB)/gpxe/src/drivers/net/ath5k/ath5k_gpio.c $(GRUB_CONTRIB)/gpxe/src/drivers/net/ath5k/ath5k_initvals.c $(GRUB_CONTRIB)/gpxe/src/drivers/net/ath5k/ath5k_pcu.c $(GRUB_CONTRIB)/gpxe/src/drivers/net/ath5k/ath5k_phy.c $(GRUB_CONTRIB)/gpxe/src/drivers/net/ath5k/ath5k_qcu.c $(GRUB_CONTRIB)/gpxe/src/drivers/net/ath5k/ath5k_reset.c
-#gpxe_ath5k_mod_CFLAGS = $(GPXE_CFLAGS)
-#gpxe_ath5k_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#Following requires ISA/ISAPNP. Disable for now
-
-#pkglib_MODULES += gpxe_3c509.mod
-#gpxe_3c509_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/3c509.c
-#gpxe_3c509_mod_CFLAGS = $(GPXE_CFLAGS)
-#gpxe_3c509_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#pkglib_MODULES += gpxe_3c515.mod
-#gpxe_3c515_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/drivers/net/3c515.c
-#gpxe_3c515_mod_CFLAGS = $(GPXE_CFLAGS)
-#gpxe_3c515_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#Following uses crypto. Disable for now.
-
-#pkglib_MODULES += https.mod
-#https_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/net/tcp/https.c 
-#https_mod_CFLAGS = $(GPXE_CFLAGS)
-#https_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#pkglib_MODULES += tls.mod
-#tls_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/net/tls.c 
-#tls_mod_CFLAGS = $(GPXE_CFLAGS)
-#tls_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#pkglib_MODULES += aoe.mod
-#aoe_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/net/aoe.c
-#aoe_mod_CFLAGS = $(GPXE_CFLAGS)
-#aoe_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-#pkglib_MODULES += iscsi.mod
-#iscsi_mod_SOURCES = $(GRUB_CONTRIB)/gpxe/src/net/tcp/iscsi.c
-#iscsi_mod_CFLAGS = $(GPXE_CFLAGS)
-#iscsi_mod_LDFLAGS = $(COMMON_LDFLAGS)


--r3RYAYa9cXQlbOHD
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="lua.patch"

=== added file '.bzrignore'
--- .bzrignore	1970-01-01 00:00:00 +0000
+++ .bzrignore	2010-09-21 18:01:09 +0000
@@ -0,0 +1,3 @@
+**/.deps-core
+**/.dirstamp
+Makefile.core.am

=== added file 'Makefile.core.def'
--- Makefile.core.def	1970-01-01 00:00:00 +0000
+++ Makefile.core.def	2010-09-21 15:32:27 +0000
@@ -0,0 +1,36 @@
+AutoGen definitions Makefile.tpl;
+
+module = {
+  name = lua;
+  common = 'contrib/lua/lapi.c';
+  common = 'contrib/lua/lcode.c';
+  common = 'contrib/lua/ldebug.c';
+  common = 'contrib/lua/ldo.c';
+  common = 'contrib/lua/ldump.c';
+  common = 'contrib/lua/lfunc.c';
+  common = 'contrib/lua/lgc.c';
+  common = 'contrib/lua/llex.c';
+  common = 'contrib/lua/lmem.c';
+  common = 'contrib/lua/lobject.c';
+  common = 'contrib/lua/lopcodes.c';
+  common = 'contrib/lua/lparser.c';
+  common = 'contrib/lua/lstate.c';
+  common = 'contrib/lua/lstring.c';
+  common = 'contrib/lua/ltable.c';
+  common = 'contrib/lua/ltm.c';
+  common = 'contrib/lua/lundump.c';
+  common = 'contrib/lua/lvm.c';
+  common = 'contrib/lua/lzio.c';
+  common = 'contrib/lua/lauxlib.c';
+  common = 'contrib/lua/lbaselib.c';
+  common = 'contrib/lua/linit.c';
+  common = 'contrib/lua/ltablib.c';
+  common = 'contrib/lua/lstrlib.c';
+  common = 'contrib/lua/grub_main.c';
+  common = 'contrib/lua/grub_lib.c';
+  cflags = -Wno-error;
+};
+
+/* Extra libraries for lua
+   script/lua/lmathlib.c script/lua/loslib.c script/lua/liolib.c
+   script/lua/ldblib.c script/lua/loadlib.c  */

=== removed directory 'conf'
=== removed file 'conf/common.rmk'
--- conf/common.rmk	2009-10-26 20:15:26 +0000
+++ conf/common.rmk	1970-01-01 00:00:00 +0000
@@ -1,18 +0,0 @@
-# -*- makefile -*-
-
-pkglib_MODULES += lua.mod
-lua_mod_SOURCES = $(GRUB_CONTRIB)/lua/lapi.c $(GRUB_CONTRIB)/lua/lcode.c $(GRUB_CONTRIB)/lua/ldebug.c \
-	$(GRUB_CONTRIB)/lua/ldo.c $(GRUB_CONTRIB)/lua/ldump.c $(GRUB_CONTRIB)/lua/lfunc.c \
-	$(GRUB_CONTRIB)/lua/lgc.c $(GRUB_CONTRIB)/lua/llex.c $(GRUB_CONTRIB)/lua/lmem.c \
-	$(GRUB_CONTRIB)/lua/lobject.c $(GRUB_CONTRIB)/lua/lopcodes.c $(GRUB_CONTRIB)/lua/lparser.c \
-	$(GRUB_CONTRIB)/lua/lstate.c $(GRUB_CONTRIB)/lua/lstring.c $(GRUB_CONTRIB)/lua/ltable.c \
-	$(GRUB_CONTRIB)/lua/ltm.c $(GRUB_CONTRIB)/lua/lundump.c $(GRUB_CONTRIB)/lua/lvm.c \
-	$(GRUB_CONTRIB)/lua/lzio.c $(GRUB_CONTRIB)/lua/lauxlib.c $(GRUB_CONTRIB)/lua/lbaselib.c \
-	$(GRUB_CONTRIB)/lua/linit.c $(GRUB_CONTRIB)/lua/ltablib.c $(GRUB_CONTRIB)/lua/lstrlib.c \
-	$(GRUB_CONTRIB)/lua/grub_main.c $(GRUB_CONTRIB)/lua/grub_lib.c
-lua_mod_CFLAGS = $(COMMON_CFLAGS) -Wno-error
-lua_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-# Extra libraries for lua
-# script/lua/lmathlib.c script/lua/loslib.c script/lua/liolib.c
-# script/lua/ldblib.c script/lua/loadlib.c


--r3RYAYa9cXQlbOHD
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="ntldr-img.patch"

=== added file '.bzrignore'
--- .bzrignore	1970-01-01 00:00:00 +0000
+++ .bzrignore	2010-09-21 18:01:28 +0000
@@ -0,0 +1,3 @@
+**/.deps-core
+**/.dirstamp
+Makefile.core.am

=== added file 'Makefile.common'
--- Makefile.common	1970-01-01 00:00:00 +0000
+++ Makefile.common	2010-09-21 15:32:47 +0000
@@ -0,0 +1,20 @@
+grldr.mbr: grldr.img
+	head -c 8192 $< > $@
+CLEANFILES += grldr.mbr
+
+bin2h: contrib/ntldr-img/bin2h.c
+	$(CC) $^ -o $@
+CLEANFILES += bin2h
+
+grub_mbr.h: grldr.mbr bin2h
+	./bin2h grub_mbr 8192 < $< > $@
+CLEANFILES += grub_mbr.h
+
+grubinst: contrib/ntldr-img/grubinst.c contrib/ntldr-img/utils.c grub_mbr.h
+	$(CC) -I. -Icontrib/ntldr-img -DLINUX -o $@ contrib/ntldr-img/grubinst.c contrib/ntldr-img/utils.c
+CLEANFILES += grubinst
+
+noinst_PROGRAMS += g2ldr.mbr
+g2ldr.mbr: grubinst
+	./grubinst --grub2 -o $@
+CLEANFILES += g2ldr.mbr

=== added file 'Makefile.core.def'
--- Makefile.core.def	1970-01-01 00:00:00 +0000
+++ Makefile.core.def	2010-09-21 16:44:12 +0000
@@ -0,0 +1,22 @@
+AutoGen definitions Makefile.tpl;
+
+image = {
+  name = g2hdr;
+  extension = bin;
+  i386_pc = 'contrib/ntldr-img/g2hdr.S';
+  i386_pc_ldflags = '$(TARGET_IMG_LDFLAGS)';
+  i386_pc_ldflags = '$(TARGET_IMG_BASE_LDOPT),0x0';
+  objcopyflags = '-O binary';
+  enable = i386_pc;
+};
+
+image = {
+  name = grldr;
+  i386_pc = 'contrib/ntldr-img/grldrstart.S';
+  i386_pc = 'contrib/ntldr-img/ntfsbs.S';
+  i386_pc_ccasflags = -DGRLDR_MBR;
+  i386_pc_ldflags = '$(TARGET_IMG_LDFLAGS)';
+  i386_pc_ldflags = '$(TARGET_IMG_BASE_LDOPT),0x7c00';
+  objcopyflags = '-O binary';
+  enable = i386_pc;
+};

=== removed directory 'conf'
=== removed file 'conf/common.rmk'
--- conf/common.rmk	2009-11-29 21:12:28 +0000
+++ conf/common.rmk	1970-01-01 00:00:00 +0000
@@ -1,2 +0,0 @@
-# -*- makefile -*-
--include $(GRUB_CONTRIB)/ntldr-img/conf/$(target_cpu)-$(platform).mk

=== removed file 'conf/i386-pc.rmk'
--- conf/i386-pc.rmk	2009-11-30 02:37:58 +0000
+++ conf/i386-pc.rmk	1970-01-01 00:00:00 +0000
@@ -1,37 +0,0 @@
-# -*- makefile -*-
-
-pkglib_IMAGES += g2ldr.mbr g2hdr.bin grldr.img
-
-all: g2ldr.mbr g2hdr.bin
-
-DISTCLEANFILES += g2ldr.mbr g2hdr.bin
-
-g2hdr_bin_SOURCES = $(GRUB_CONTRIB)/ntldr-img/g2hdr.S
-g2hdr_bin_ASFLAGS = $(COMMON_ASFLAGS)
-g2hdr_bin_LDFLAGS = $(COMMON_LDFLAGS) $(TARGET_IMG_LDFLAGS)0x0
-g2hdr_bin_FORMAT = binary
-
-grldr_img_SOURCES = $(GRUB_CONTRIB)/ntldr-img/grldrstart.S $(GRUB_CONTRIB)/ntldr-img/ntfsbs.S
-grldr_img_ASFLAGS = $(COMMON_ASFLAGS) -DGRLDR_MBR
-grldr_img_LDFLAGS = $(COMMON_LDFLAGS) $(TARGET_IMG_LDFLAGS)0x7c00
-grldr_img_FORMAT = binary
-
-grldr.mbr: grldr.img
-	head -c 8192 $< > $@
-DISTCLEANFILES += grldr.mbr
-
-bin2h: $(GRUB_CONTRIB)/ntldr-img/bin2h.c
-	$(CC) $^ -o $@
-DISTCLEANFILES += bin2h
-
-grub_mbr.h: grldr.mbr bin2h
-	./bin2h grub_mbr 8192 < $< > $@
-DISTCLEANFILES += grub_mbr.h
-
-grubinst: $(GRUB_CONTRIB)/ntldr-img/grubinst.c $(GRUB_CONTRIB)/ntldr-img/utils.c grub_mbr.h
-	$(CC) -I. -I$(GRUB_CONTRIB)/ntldr-img -DLINUX -o $@ $(GRUB_CONTRIB)/ntldr-img/grubinst.c $(GRUB_CONTRIB)/ntldr-img/utils.c
-DISTCLEANFILES += grubinst
-
-g2ldr.mbr: grubinst
-	./grubinst --grub2 -o $@
-DISTCLEANFILES += g2ldr.mbr


--r3RYAYa9cXQlbOHD
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="zfs.patch"

=== added file '.bzrignore'
--- .bzrignore	1970-01-01 00:00:00 +0000
+++ .bzrignore	2010-09-21 18:01:48 +0000
@@ -0,0 +1,3 @@
+**/.deps-core
+**/.dirstamp
+Makefile.core.am

=== added file 'Makefile.common'
--- Makefile.common	1970-01-01 00:00:00 +0000
+++ Makefile.common	2010-09-21 17:44:33 +0000
@@ -0,0 +1,2 @@
+ZFS_CPPFLAGS = -Icontrib/zfs/include
+ZFS_CFLAGS = -Wno-error

=== added file 'Makefile.core.def'
--- Makefile.core.def	1970-01-01 00:00:00 +0000
+++ Makefile.core.def	2010-09-21 17:44:47 +0000
@@ -0,0 +1,18 @@
+AutoGen definitions Makefile.tpl;
+
+module = {
+  name = zfs;
+  common = 'contrib/zfs/zfs.c';
+  common = 'contrib/zfs/zfs_lzjb.c';
+  common = 'contrib/zfs/zfs_sha256.c';
+  common = 'contrib/zfs/zfs_fletcher.c';
+  cppflags = '$(ZFS_CPPFLAGS)';
+  cflags = '$(ZFS_CFLAGS)';
+};
+
+module = {
+  name = zfsinfo;
+  common = 'contrib/zfs/zfsinfo.c';
+  cppflags = '$(ZFS_CPPFLAGS)';
+  cflags = '$(ZFS_CFLAGS)';
+};

=== removed directory 'conf'
=== removed file 'conf/common.rmk'
--- conf/common.rmk	2009-10-26 20:15:26 +0000
+++ conf/common.rmk	1970-01-01 00:00:00 +0000
@@ -1,13 +0,0 @@
-# -*- makefile -*-
-
-COMMON_CFLAGS += -I$(GRUB_CONTRIB)/zfs/include
-
-pkglib_MODULES += zfs.mod
-zfs_mod_SOURCES = $(GRUB_CONTRIB)/zfs/zfs.c $(GRUB_CONTRIB)/zfs/zfs_lzjb.c $(GRUB_CONTRIB)/zfs/zfs_sha256.c $(GRUB_CONTRIB)/zfs/zfs_fletcher.c
-zfs_mod_CFLAGS = $(COMMON_CFLAGS) -Wno-error
-zfs_mod_LDFLAGS = $(COMMON_LDFLAGS)
-
-pkglib_MODULES += zfsinfo.mod
-zfsinfo_mod_SOURCES = $(GRUB_CONTRIB)/zfs/zfsinfo.c
-zfsinfo_mod_CFLAGS = $(COMMON_CFLAGS) -Wno-error
-zfsinfo_mod_LDFLAGS = $(COMMON_LDFLAGS)


--r3RYAYa9cXQlbOHD--

