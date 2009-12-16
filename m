Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NL2M0-0003MI-1o
	for mharc-grub-devel@gnu.org; Wed, 16 Dec 2009 17:28:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NL2Ly-0003KK-8R
	for grub-devel@gnu.org; Wed, 16 Dec 2009 17:28:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NL2Lt-0003E1-M0
	for grub-devel@gnu.org; Wed, 16 Dec 2009 17:28:17 -0500
Received: from [199.232.76.173] (port=38689 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NL2Lt-0003Dg-Dg
	for grub-devel@gnu.org; Wed, 16 Dec 2009 17:28:13 -0500
Received: from mail-yw0-f202.google.com ([209.85.211.202]:40061)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jordan.uggla@gmail.com>) id 1NL2Lt-0000AZ-5k
	for grub-devel@gnu.org; Wed, 16 Dec 2009 17:28:13 -0500
Received: by ywh40 with SMTP id 40so1586069ywh.26
	for <grub-devel@gnu.org>; Wed, 16 Dec 2009 14:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:content-type;
	bh=NEE7qxX5Hzz4HZ2s3ot1rKaLyx1ZbYb/4++0lDCAoVA=;
	b=MReAr2uyroxSnyNTMY4BSsmNSj6B866N6KrKLggGfaSQgeCXofQJX8j66T8NNFbBKk
	86q/KureOMUVAAGsuN/yGfJcRVOmB1GgNZvOobPhX9gi3+ny8ZkZ/rF8pOZ0LbimufCk
	LlSEC9Vq/tOnGIM0DrcRqJgC2s3wFGx/qlMuY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type;
	b=GU2iPNkJx5QGhYdPpFBMjcWAzJ4AReyfQwYPac4ADC5lQjKaIWblp/LmdFt5rKFkfG
	B5tF/bAWGaUk/rpG+7q7HlSFJyJwD7oVDNKqvOuQUpc/Y0dS+TH0fJ/Ih78sYiBifh9X
	Zr9DRgBbTu+PRVgLHky3GT3wbKObL+ND4AOtQ=
Received: by 10.150.105.7 with SMTP id d7mr2592063ybc.331.1261002491533;
	Wed, 16 Dec 2009 14:28:11 -0800 (PST)
Received: from ?192.168.1.2? (adsl-99-155-194-157.dsl.pltn13.sbcglobal.net
	[99.155.194.157])
	by mx.google.com with ESMTPS id 23sm603516yxe.18.2009.12.16.14.28.08
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 16 Dec 2009 14:28:08 -0800 (PST)
Message-ID: <4B295EF3.6050401@gmail.com>
Date: Wed, 16 Dec 2009 14:28:03 -0800
From: Jordan Uggla <jordan.uggla@gmail.com>
User-Agent: Thunderbird 2.0.0.23 (X11/20090817)
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="------------070502020308080604060405"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Problems with grub-reboot/savedefault/default=saved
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
X-List-Received-Date: Wed, 16 Dec 2009 22:28:18 -0000

This is a multi-part message in MIME format.
--------------070502020308080604060405
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

There are multiple problems with grub-reboot/savedefault/default=saved.

1: grub-reboot doesn't restore the default after rebooting, making it 
effectively equivalent to grub-set-default. This is because the 
savedefault functionality currently saves the entry you boot from as the 
new default even when grub-reboot is used. Because of problem #2 there is 
no way ( outside manually editing the grub.cfg ) to use grub-reboot without 
savedefault functionality also enabled ( and thus no configuration where grub-reboot isn't broken ). I've added a patch for this to 
the bug report @ http://savannah.gnu.org/bugs/?28161 and as the first patch 
attached to this email.

2: Setting GRUB_DEFAULT=saved in /etc/default/grub also enables savedefault 
functionality. There are many people who would want to use grub-reboot and 
grub-set-default without savedefault. The second patch adds a separate 
variable, GRUB_SAVEDEFAULT, for enabling savedefault.

3: Savedefault functionality currently adds two lines ( one setting a 
variable, the other saving it ) to every menu entry and with my patch for 
fixing grub-reboot, an if statement as well. This clutters the menu entries 
and makes it hard to write and maintain custom menu entries with 
savedefault. The third patch moves this to a function "savedefault" defined 
in 00_header so entries just have to have "savedefault", like in grub 
legacy. And if the implementation of savedefault needs to change, custom 
menu entries will still work unmodified.

4: Even with the first grub-reboot fix the default is still not restored 
when grubenv is not writable ( /boot on lvm for example ). Since 
grub-reboot can't work without a writable grubenv it's at least safer to 
boot into the "real" default instead of the "temporary" default. The 
fourth patch sets default=$prev_saved_default if save_env fails. 
Grub-reboot ( the utility ) should also complain when grubenv isn't 
writable by grub. What is the best way to determine that grubenv likely is 
or isn't writable by grub?

5: Since grub2 uses menu entry titles for savedefault instead of numbers, 
the default kernel booted won't be changed when the user installs a new 
kernel. Using titles instead of numbers is good, but an unfortunate 
consequence that users may not realize ( and was not true with savedefault 
in grub-legacy ) is that if users set GRUB_SAVEDEFAULT=true they will never 
actually boot any updated kernels unless they select them manually at the 
grub menu. This could lead to not getting security updates for the kernel, 
and with major upgrades could cause serious problems when the old kernel 
doesn't work with newer userland components like Xorg. I can't think of a 
good way to solve this problem.

-- 
Jordan Uggla ( Jordan_U on irc.freenode.net )

--------------070502020308080604060405
Content-Type: text/x-patch;
 name="fix1.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="fix1.patch"

=== modified file 'util/grub-mkconfig_lib.in'
--- old/util/grub-mkconfig_lib.in	2009-12-09 21:03:26 +0000
+++ new/util/grub-mkconfig_lib.in	2009-12-16 20:12:30 +0000
@@ -97,8 +97,10 @@
 save_default_entry ()
 {
   if [ "x${GRUB_DEFAULT}" = "xsaved" ] ; then
-    echo 'saved_entry=${chosen}'
-    echo 'save_env saved_entry'
+    echo 'if [ ${boot_once} != true ]; then'
+    echo '	saved_entry=${chosen}'
+    echo '	save_env saved_entry'
+    echo 'fi'
   fi
 }
 

=== modified file 'util/grub.d/00_header.in'
--- old/util/grub.d/00_header.in	2009-11-24 00:22:41 +0000
+++ new/util/grub.d/00_header.in	2009-12-16 20:12:30 +0000
@@ -46,6 +46,7 @@
   save_env saved_entry
   prev_saved_entry=
   save_env prev_saved_entry
+  boot_once=true
 fi
 EOF
 


--------------070502020308080604060405
Content-Type: text/x-patch;
 name="fix2.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="fix2.patch"

=== modified file 'util/grub-mkconfig.in'
--- old/util/grub-mkconfig.in	2009-12-12 00:43:32 +0000
+++ new/util/grub-mkconfig.in	2009-12-16 20:22:36 +0000
@@ -220,7 +220,8 @@
   GRUB_DISABLE_LINUX_UUID \
   GRUB_DISABLE_LINUX_RECOVERY \
   GRUB_GFXMODE \
-  GRUB_DISABLE_OS_PROBER
+  GRUB_DISABLE_OS_PROBER \
+  GRUB_SAVEDEFAULT
 
 if test "x${grub_cfg}" != "x"; then
   rm -f ${grub_cfg}.new

=== modified file 'util/grub-mkconfig_lib.in'
--- old/util/grub-mkconfig_lib.in	2009-12-16 20:12:30 +0000
+++ new/util/grub-mkconfig_lib.in	2009-12-16 20:22:36 +0000
@@ -96,7 +96,7 @@
 
 save_default_entry ()
 {
-  if [ "x${GRUB_DEFAULT}" = "xsaved" ] ; then
+  if [ "x${GRUB_SAVEDEFAULT}" = "xtrue" ] ; then
     echo 'if [ ${boot_once} != true ]; then'
     echo '	saved_entry=${chosen}'
     echo '	save_env saved_entry'


--------------070502020308080604060405
Content-Type: text/x-patch;
 name="fix3.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="fix3.patch"

=== modified file 'util/grub-mkconfig_lib.in'
--- old/util/grub-mkconfig_lib.in	2009-12-16 20:22:36 +0000
+++ new/util/grub-mkconfig_lib.in	2009-12-16 20:25:37 +0000
@@ -97,10 +97,7 @@
 save_default_entry ()
 {
   if [ "x${GRUB_SAVEDEFAULT}" = "xtrue" ] ; then
-    echo 'if [ ${boot_once} != true ]; then'
-    echo '	saved_entry=${chosen}'
-    echo '	save_env saved_entry'
-    echo 'fi'
+    echo 'savedefault'
   fi
 }
 

=== modified file 'util/grub.d/00_header.in'
--- old/util/grub.d/00_header.in	2009-12-16 20:12:30 +0000
+++ new/util/grub.d/00_header.in	2009-12-16 20:25:37 +0000
@@ -48,6 +48,14 @@
   save_env prev_saved_entry
   boot_once=true
 fi
+
+function savedefault {
+  if [ \${boot_once} != true ]; then
+    saved_entry=\${chosen}
+    save_env saved_entry
+  fi
+}
+
 EOF
 
 case ${GRUB_TERMINAL_INPUT}:${GRUB_TERMINAL_OUTPUT} in


--------------070502020308080604060405
Content-Type: text/x-patch;
 name="fix4.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="fix4.patch"

=== modified file 'util/grub.d/00_header.in'
--- old/util/grub.d/00_header.in	2009-12-16 20:25:37 +0000
+++ new/util/grub.d/00_header.in	2009-12-16 20:41:14 +0000
@@ -43,10 +43,13 @@
 set default=${GRUB_DEFAULT}
 if [ \${prev_saved_entry} ]; then
   saved_entry=\${prev_saved_entry}
-  save_env saved_entry
-  prev_saved_entry=
-  save_env prev_saved_entry
-  boot_once=true
+  if save_env saved_entry; then
+    prev_saved_entry=
+    save_env prev_saved_entry
+    boot_once=true
+  else
+    default=\${prev_saved_entry}
+  fi
 fi
 
 function savedefault {


--------------070502020308080604060405--


