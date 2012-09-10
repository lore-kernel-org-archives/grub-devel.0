Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TB4G5-0005Yr-9M
	for mharc-grub-devel@gnu.org; Mon, 10 Sep 2012 09:42:37 -0400
Received: from eggs.gnu.org ([208.118.235.92]:54838)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TB4Fx-0005Nd-Nb
	for grub-devel@gnu.org; Mon, 10 Sep 2012 09:42:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TB4Fr-0002uD-F0
	for grub-devel@gnu.org; Mon, 10 Sep 2012 09:42:29 -0400
Received: from e9.ny.us.ibm.com ([32.97.182.139]:42545)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TB4Fr-0002tL-AH
	for grub-devel@gnu.org; Mon, 10 Sep 2012 09:42:23 -0400
Received: from /spool/local
	by e9.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Mon, 10 Sep 2012 09:42:19 -0400
Received: from d01dlp01.pok.ibm.com (9.56.250.166)
	by e9.ny.us.ibm.com (192.168.1.109) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Mon, 10 Sep 2012 09:42:17 -0400
Received: from d01relay02.pok.ibm.com (d01relay02.pok.ibm.com [9.56.227.234])
	by d01dlp01.pok.ibm.com (Postfix) with ESMTP id B17FB38C80B3
	for <grub-devel@gnu.org>; Mon, 10 Sep 2012 09:42:08 -0400 (EDT)
Received: from d01av03.pok.ibm.com (d01av03.pok.ibm.com [9.56.224.217])
	by d01relay02.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	q8ADg8sF158138
	for <grub-devel@gnu.org>; Mon, 10 Sep 2012 09:42:08 -0400
Received: from d01av03.pok.ibm.com (loopback [127.0.0.1])
	by d01av03.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP id
	q8ADg61T012711
	for <grub-devel@gnu.org>; Mon, 10 Sep 2012 10:42:06 -0300
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d01av03.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	q8ADg31x012235
	for <grub-devel@gnu.org>; Mon, 10 Sep 2012 10:42:05 -0300
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id F2BEB16007E4; Mon, 10 Sep 2012 09:42:04 -0400 (EDT)
Received: from simoney.br.ibm.com (simoney.br.ibm.com [9.18.201.85]) by
	imap.linux.ibm.com (Horde Framework) with HTTP;
	Mon, 10 Sep 2012 09:42:04 -0400
Date: Mon, 10 Sep 2012 09:42:04 -0400
Message-ID: <20120910094204.Horde.ZAJcg5ir309QTe4s2Phg3mA@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: grub-devel@gnu.org
Subject: [PATCH] IBM client architecture (CAS) reboot
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: multipart/mixed; boundary="=_KytQh5ir309QTe4s18ew3mA"
MIME-Version: 1.0
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 12091013-7182-0000-0000-0000028D47D1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 32.97.182.139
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
X-List-Received-Date: Mon, 10 Sep 2012 13:42:35 -0000

This message is in MIME format.

--=_KytQh5ir309QTe4s18ew3mA
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
Content-Disposition: inline


Hi all,

This is an implementation of IBM client architecture (CAS) reboot for GRUB.

There are cases where the POWER firmware must reboot in order to  
support specific features requested by a kernel. The kernel calls  
ibm,client-architecture-support and it may either return or reboot  
with the new feature set. eg:

Calling ibm,client-architecture-support.../
Elapsed time since release of system processors: 70959 mins 50 secs
Welcome to GRUB!

Instead of return to the GRUB menu, it will check if the flag for CAS  
reboot is set. If so, grub will automatically boot the last booted  
kernel using the same parameters

-- 
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group


--=_KytQh5ir309QTe4s18ew3mA
Content-Type: text/x-patch; charset=us-ascii; name=ibm_cas_reboot.patch
Content-Disposition: attachment; filename=ibm_cas_reboot.patch; size=5524

=== modified file 'ChangeLog'
--- ChangeLog	2012-09-10 07:34:29 +0000
+++ ChangeLog	2012-09-10 20:35:05 +0000
@@ -1,3 +1,17 @@
+2012-09-10  Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
+
+	IBM client architecture (CAS) reboot support added.
+
+	* grub-core/kern/ieee1275/openfw.c (grub_ieee1275_cas_reboot): New
+	function.
+	(grub_ieee1275_set_boot_last_label): Likewise.
+	* include/grub/ieee1275/ieee1275.h (grub_ieee1275_cas_reboot): New
+	proto.
+	(grub_ieee1275_set_boot_last_label): Likewise.
+	* grub-core/normal/main.c (grub_normal_execute): CAS reboot check added.
+	* grub-core/script/execute.c (grub_script_execute_sourcecode): Store
+	the meny entry for CAS reboot.
+
 2012-09-10  Benoit Gschwind <gschwind>
 
 	* grub-core/loader/efi/appleloader.c (devpath_8): New var.

=== modified file 'grub-core/kern/ieee1275/openfw.c'
--- grub-core/kern/ieee1275/openfw.c	2012-06-20 21:31:59 +0000
+++ grub-core/kern/ieee1275/openfw.c	2012-09-05 21:17:35 +0000
@@ -523,3 +523,66 @@
   return NULL;
 }
 
+/* Check if it's a CAS reboot. If so, set the script to be executed.  */
+int
+grub_ieee1275_cas_reboot (char *script)
+{
+  grub_uint32_t ibm_ca_support_reboot;
+  grub_uint32_t ibm_fw_nbr_reboots;
+  char property_value[10];
+  grub_ssize_t actual;
+  grub_ieee1275_ihandle_t options;
+
+  if (grub_ieee1275_finddevice ("/options", &options) < 0)
+    return -1;
+
+  /* Check two properties, one is enough to get cas reboot value */
+  ibm_ca_support_reboot = 0;
+  if (grub_ieee1275_get_integer_property (grub_ieee1275_chosen,
+                                          "ibm,client-architecture-support-reboot",
+                                          &ibm_ca_support_reboot,
+                                          sizeof (ibm_ca_support_reboot),
+                                          &actual) >= 0)
+    grub_dprintf("ieee1275", "ibm,client-architecture-support-reboot: %u\n",
+                 ibm_ca_support_reboot);
+
+  ibm_fw_nbr_reboots = 0;
+  if (grub_ieee1275_get_property (options, "ibm,fw-nbr-reboots",
+                                  property_value, sizeof (property_value),
+                                  &actual) >= 0)
+    {
+      property_value[sizeof (property_value) - 1] = 0;
+      ibm_fw_nbr_reboots = (grub_uint8_t) grub_strtoul (property_value, 0, 10);
+      grub_dprintf("ieee1275", "ibm,fw-nbr-reboots: %u\n", ibm_fw_nbr_reboots);
+    }
+
+  if (ibm_ca_support_reboot || ibm_fw_nbr_reboots)
+    {
+      if (! grub_ieee1275_get_property_length (options, "boot-last-label", &actual))
+        {
+          if (actual > 1024)
+            script = grub_realloc (script, actual + 1);
+          grub_ieee1275_get_property (options, "boot-last-label", script, actual,
+                                      &actual);
+          return 0;
+        }
+    }
+
+  grub_ieee1275_set_boot_last_label ("");
+
+  return -1;
+}
+
+int grub_ieee1275_set_boot_last_label (const char *text)
+{
+  grub_ieee1275_ihandle_t options;
+  grub_ssize_t actual;
+
+  grub_dprintf("ieee1275", "set boot_last_label (size: %u)\n", grub_strlen(text));
+  if (! grub_ieee1275_finddevice ("/options", &options) &&
+      options != (grub_ieee1275_ihandle_t) -1)
+    grub_ieee1275_set_property (options, "boot-last-label", text,
+                                grub_strlen (text), &actual);
+  return 0;
+}
+

=== modified file 'grub-core/normal/main.c'
--- grub-core/normal/main.c	2012-06-28 00:06:36 +0000
+++ grub-core/normal/main.c	2012-09-05 21:17:41 +0000
@@ -32,6 +32,9 @@
 #include <grub/i18n.h>
 #include <grub/charset.h>
 #include <grub/script_sh.h>
+#ifdef GRUB_MACHINE_IEEE1275
+#include <grub/ieee1275/ieee1275.h>
+#endif
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -296,6 +299,22 @@
     {
       menu = read_config_file (config);
 
+#ifdef GRUB_MACHINE_IEEE1275
+      int boot;
+      boot = 0;
+      char *script;
+      script = grub_malloc (1024);
+      if (! grub_ieee1275_cas_reboot (script))
+        {
+          char *dummy[1] = { NULL };
+          if (! grub_script_execute_sourcecode (script, 0, dummy))
+            boot = 1;
+        }
+      grub_free (script);
+      if (boot)
+        grub_command_execute ("boot", 0, 0);
+#endif
+
       /* Ignore any error.  */
       grub_errno = GRUB_ERR_NONE;
     }

=== modified file 'grub-core/script/execute.c'
--- grub-core/script/execute.c	2012-06-21 20:02:09 +0000
+++ grub-core/script/execute.c	2012-09-05 21:13:34 +0000
@@ -27,6 +27,9 @@
 #include <grub/normal.h>
 #include <grub/extcmd.h>
 #include <grub/i18n.h>
+#ifdef GRUB_MACHINE_IEEE1275
+#include <grub/ieee1275/ieee1275.h>
+#endif
 
 /* Max digits for a char is 3 (0xFF is 255), similarly for an int it
    is sizeof (int) * 3, and one extra for a possible -ve sign.  */
@@ -820,6 +823,10 @@
   old_scope = scope;
   scope = &new_scope;
 
+#ifdef GRUB_MACHINE_IEEE1275
+  grub_ieee1275_set_boot_last_label (source);
+#endif
+
   while (source)
     {
       char *line;

=== modified file 'include/grub/ieee1275/ieee1275.h'
--- include/grub/ieee1275/ieee1275.h	2012-06-20 20:19:26 +0000
+++ include/grub/ieee1275/ieee1275.h	2012-09-01 00:32:03 +0000
@@ -208,5 +208,7 @@
 char *EXPORT_FUNC(grub_ieee1275_get_aliasdevname) (const char *path);
 char *EXPORT_FUNC(grub_ieee1275_canonicalise_devname) (const char *path);
 char *EXPORT_FUNC(grub_ieee1275_get_device_type) (const char *path);
+int EXPORT_FUNC(grub_ieee1275_cas_reboot) (char *script);
+int EXPORT_FUNC(grub_ieee1275_set_boot_last_label) (const char *text);
 
 #endif /* ! GRUB_IEEE1275_HEADER */


--=_KytQh5ir309QTe4s18ew3mA--


