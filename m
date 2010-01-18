Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NWylY-0001UE-Of
	for mharc-grub-devel@gnu.org; Mon, 18 Jan 2010 16:04:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NWylW-0001Tf-Rl
	for grub-devel@gnu.org; Mon, 18 Jan 2010 16:04:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NWylR-0001Q3-FV
	for grub-devel@gnu.org; Mon, 18 Jan 2010 16:04:02 -0500
Received: from [199.232.76.173] (port=39613 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NWylQ-0001Pr-OR
	for grub-devel@gnu.org; Mon, 18 Jan 2010 16:03:57 -0500
Received: from mxout-08.mxes.net ([216.86.168.183]:24714)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <martin@martinorr.name>) id 1NWylP-0004ZV-VF
	for grub-devel@gnu.org; Mon, 18 Jan 2010 16:03:56 -0500
Received: from wm3.irbs.net (wm3.irbs.net [216.86.168.241])
	by smtp.mxes.net (Postfix) with ESMTP id 4AFDD509B4
	for <grub-devel@gnu.org>; Mon, 18 Jan 2010 16:03:54 -0500 (EST)
Received: from localhost (wm3.irbs.net [216.86.168.241])
	by wm3.irbs.net (Postfix) with ESMTPA id F3A632071F6
	for <grub-devel@gnu.org>; Mon, 18 Jan 2010 16:03:53 -0500 (EST)
Received: from proxy.rub.u-psud.fr (proxy.rub.u-psud.fr [194.199.165.10])
	by legacy.mxes.net (Horde MIME library) with HTTP; Mon, 18 Jan 2010
	21:03:53 +0000
Message-ID: <20100118210353.u0mrvwbf4cw8o48s@legacy.mxes.net>
Date: Mon, 18 Jan 2010 21:03:53 +0000
From: Martin Orr <martin@martinorr.name>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="=_34pzw4un70e8"
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.0.5)
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: RFC: Support Linux command line variants in grub-mkconfig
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
X-List-Received-Date: Mon, 18 Jan 2010 21:04:03 -0000

This message is in MIME format.

--=_34pzw4un70e8
Content-Type: text/plain;
	charset=UTF-8;
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

I would like to be able to choose between alternative Linux command=20
lines in my GRUB menu (specifically, I want a "selinux=3D0" option, but I=20
can imagine that people might want other things).  I could add an extra=20
script to /etc/grub.d to do this, but then I have to copy the logic in=20
10_linux to detect what kernel versions are available, and they do not=20
appear in the correct place in the menu.  It would be simpler if you=20
could specify variant command lines in /etc/default/grub and have them=20
handled automatically in 10_linux.

The attached patch allows (for example) the following configuration in=20
/etc/default/grub:
GRUB_LINUX_VARIANTS=3D"noselinux kms"

GRUB_CMDLINE_LINUX_noselinux=3D"selinux=3D0"
GRUB_LABEL_LINUX_noselinux=3D"SELinux disabled"

GRUB_CMDLINE_LINUX_kms=3D"i915.modesetting=3D1"
GRUB_LABEL_LINUX_kms=3D"KMS enabled"

This patch is only intended as a demonstration: various details of the=20
implementation still need to be sorted out, such as=20
internationalization.  Suggestions of wildly different=20
approaches/configuration interfaces are welcome.

Best wishes,

--=20
Martin Orr

--=_34pzw4un70e8
Content-Type: text/x-diff;
	charset=UTF-8;
	name="grub-linux-variants.diff"
Content-Disposition: attachment;
	filename="grub-linux-variants.diff"
Content-Transfer-Encoding: quoted-printable

=3D=3D=3D modified file 'util/grub-mkconfig.in'
--- util/grub-mkconfig.in=092009-12-12 00:43:32 +0000
+++ util/grub-mkconfig.in=092010-01-18 21:01:34 +0000
@@ -222,6 +222,11 @@
   GRUB_GFXMODE \
   GRUB_DISABLE_OS_PROBER
=20
+export GRUB_LINUX_VARIANTS
+for i in $GRUB_LINUX_VARIANTS; do
+  export GRUB_CMDLINE_LINUX_${i} GRUB_LABEL_LINUX_${i}
+done
+
 if test "x${grub_cfg}" !=3D "x"; then
   rm -f ${grub_cfg}.new
   exec > ${grub_cfg}.new

=3D=3D=3D modified file 'util/grub.d/10_linux.in'
--- util/grub.d/10_linux.in=092010-01-14 14:04:44 +0000
+++ util/grub.d/10_linux.in=092010-01-18 21:01:34 +0000
@@ -53,11 +53,15 @@
   version=3D"$2"
   recovery=3D"$3"
   args=3D"$4"
+  label=3D"$5"
   if ${recovery} ; then
     title=3D"$(gettext "%s, with Linux %s (recovery mode)")"
   else
     title=3D"$(gettext "%s, with Linux %s")"
   fi
+  if [ "x$label" !=3D "x" ]; then
+    title=3D"${title} (${label})"
+  fi
   printf "menuentry \"${title}\" {\n" "${os}" "${version}"
   save_default_entry | sed -e "s/^/\t/"
   if [ -z "${prepare_boot_cache}" ]; then
@@ -111,11 +115,17 @@
   fi
=20
   linux_entry "${OS}" "${version}" false \
-      "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}"
+      "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}" ""
   if [ "x${GRUB_DISABLE_LINUX_RECOVERY}" !=3D "xtrue" ]; then
     linux_entry "${OS}" "${version}" true \
-=09"single ${GRUB_CMDLINE_LINUX}"
+=09"single ${GRUB_CMDLINE_LINUX}" ""
   fi
+  for i in ${GRUB_LINUX_VARIANTS}; do
+    eval cmdline=3D\${GRUB_CMDLINE_LINUX_${i}}
+    eval label=3D\${GRUB_LABEL_LINUX_${i}}
+    linux_entry "${OS}" "${version}" false \
+        "${cmdline}" "${label}"
+  done
=20
   list=3D`echo $list | tr ' ' '\n' | grep -vx $linux | tr '\n' ' '`
 done


--=_34pzw4un70e8--



