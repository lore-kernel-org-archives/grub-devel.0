Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l7eVT-0003UZ-1d
	for mharc-grub-devel@gnu.org; Thu, 04 Feb 2021 08:17:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:39640)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1l7eVK-0003Rt-Ev
 for grub-devel@gnu.org; Thu, 04 Feb 2021 08:17:05 -0500
Received: from mout.gmx.net ([212.227.15.18]:54009)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1l7eV8-0005dq-NY
 for grub-devel@gnu.org; Thu, 04 Feb 2021 08:17:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1612444603;
 bh=Olu2xSa0CUj1Fk8VBztMOCSwySUboO29DYD+M0EnD4g=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:In-Reply-To:References;
 b=G3wYXTMDlinn6yw/ves/4c3C9Xj11zkNmIZ1zdPJuWCZV54SMv0tv5QHygX9j2f+r
 WacDOqerYDtiJg+D2JrE12U/Oersvs1wmenTTfouUBjwl44KJ0LwNB6EeCVS0w0h9N
 lRembHtJALyPfOPVSAZQke11VEoM6jW734DxMhTk=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from localhost.localdomain ([62.143.246.89]) by mail.gmx.net
 (mrgmx004 [212.227.17.184]) with ESMTPSA (Nemesis) id
 1MmDEg-1lpTcw3G64-00iAI7; Thu, 04 Feb 2021 14:16:42 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Leif Lindholm <leif@nuviainc.com>, Grant Likely <grant.likely@arm.com>,
 grub-devel@gnu.org, Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: [PATCH 2/2] 10_linux: support loading device trees
Date: Thu,  4 Feb 2021 14:15:58 +0100
Message-Id: <20210204131558.1048-3-xypron.glpk@gmx.de>
X-Mailer: git-send-email 2.30.0
In-Reply-To: <20210204131558.1048-1-xypron.glpk@gmx.de>
References: <20210204131558.1048-1-xypron.glpk@gmx.de>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:E34WnL/0esnPFchigND5Fpyz0iwMEDrHCWOftzchWMaaPWTlliD
 Fir6yuxM5X91H0+AFkqvkgLYt+s3QXjpN6KO1PpnpSukw2g2DZIqbiPH127s/HnNO+BqBtO
 +PUS0YhNi3RI2622qjCniqcJglPIKX22An022KXoqylYe5YVd4smeryeUoVtQyJNdoQ3xb9
 DEV7DQS4UAbc/6E0fiehg==
X-UI-Out-Filterresults: notjunk:1;V03:K0:RrqwCOoaOpI=:On/oS6duzLnzlcnK5pif3u
 kLlCYUpCE7NnDzUTsN/7VytvGydzQtodPhjMoNNhCrQCTfNqNF4esIpwtIv/YaraKJYocMCMi
 MZszkk0xu+LELJ6cBKtF6/OGtzDwl9a4O+sV89a5jV7/oz8AaGipaOoFwdX500tKZb0QOukQw
 mrq2WZ3giKWnf5t+y/GvLVGEVDO6W8/xzxwx3aiRNaj00htj1J415inlMrN0wvEXSDYZS4BxM
 esCr9bgGghuasSPL3AaR45b9Id3PlfzrAuEM/Dy+gZKctjHRFzO9yqtnUeq3TZrU0zqzRnLeK
 Vt7hiYy6Yj0qc+OG47H7l5duI9w4h9DV8mvrkhbftDDaos4bRWSvYr7hgm8fCLwRDN6dfvf3p
 tpM2WyP/tyvdUjZjc02KA9XWt+YhEVlZLRmLpM0q0GagMz4A2bQ/GF+ySArBtt82LOkx+WH5R
 fSpnEDIsuggwqNTvKoZzXd0UhG05TpmjEdH4EwZEZPKYiq0PdNr3Pf8BDPbzz2a0r2TcxGvnC
 RATPk2pVE/0nbmmsacigXb0vGQsY3kUKtjFHOQKNDFqppBCNbQlZsEyuf32gKcqvcqckRH47k
 hXXy4HNW8Dmvn1t/os0TqW93G1bRqMeT7t//tLJ0OXpuaVvF1vp34BEeQp00u46i669GbCCHO
 QeJfRudmY/kodqiRpkU/RarQhH98FqufKS5vlyD5HQEdSbh6U72YFl8U5qpCmTFOuZMEOyJaH
 fBXBRzaESJjvYEPRpM5VClgYXkT2nWfE6aDx5iGAKDOk/vKvb93pceWB2kw9pRuB2qmFgYDjm
 X2RrC3s6M0LHe1/eCno0sGbDFaHU6mgD+S8NLUhfNK62+X1Gs9FxxX77cnb2prDYBlcDeLe0f
 R2qLDHuadQpyU735t96w==
Received-SPF: pass client-ip=212.227.15.18; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 04 Feb 2021 13:17:06 -0000

If in /etc/default/grub GRUB_LOAD_DEVICE_TREE=3Dtrue, the boot directory
is scanned for files dtb-${version} and dtb. If such a file exists,
a devicetree command is added per Linux menu entry.

Signed-off-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
=2D--
 docs/grub.texi          |  6 ++++++
 util/grub-mkconfig.in   |  1 +
 util/grub.d/10_linux.in | 23 +++++++++++++++++++++++
 3 files changed, 30 insertions(+)

diff --git a/docs/grub.texi b/docs/grub.texi
index eeac9b2ce..64cf95e6f 100644
=2D-- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -1560,6 +1560,12 @@ This option may be set to a list of GRUB module nam=
es separated by spaces.
 Each module will be loaded as early as possible, at the start of
 @file{grub.cfg}.

+@item GRUB_LOAD_DEVICE_TREE
+If this option is set to @samp{true}, a devicetree command will be added
+to the Linux menu entries in @file{grub.cfg}. Device-trees require fix-up=
s
+by the firmware. You should use this option only if your firmware support=
s
+the EFI Device Tree Fixup Protocol.
+
 @end table

 The following options are still accepted for compatibility with existing
diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
index d3e879b8e..3d7fd54f3 100644
=2D-- a/util/grub-mkconfig.in
+++ b/util/grub-mkconfig.in
@@ -230,6 +230,7 @@ export GRUB_DEFAULT \
   GRUB_CMDLINE_GNUMACH \
   GRUB_EARLY_INITRD_LINUX_CUSTOM \
   GRUB_EARLY_INITRD_LINUX_STOCK \
+  GRUB_LOAD_DEVICETREE \
   GRUB_TERMINAL_INPUT \
   GRUB_TERMINAL_OUTPUT \
   GRUB_SERIAL_COMMAND \
diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
index e8b01c0d0..15bc26ba8 100644
=2D-- a/util/grub.d/10_linux.in
+++ b/util/grub.d/10_linux.in
@@ -143,6 +143,15 @@ linux_entry ()
 	echo	'$(echo "$message" | grub_quote)'
 	linux	${rel_dirname}/${basename} root=3D${linux_root_device_thisversion}=
 ro ${args}
 EOF
+  if [ "x${GRUB_LOAD_DEVICETREE}" =3D "xtrue" ]; then
+    if test -n "${dtb}" ; then
+      message=3D"$(gettext_printf "Loading device tree ...")"
+      sed "s/^/$submenu_indentation/" << EOF
+	echo	'$(echo "$message" | grub_quote)'
+	devicetree	${rel_dirname}/${dtb}
+EOF
+    fi
+  fi
   if test -n "${initrd}" ; then
     # TRANSLATORS: ramdisk isn't identifier. Should be translated.
     message=3D"$(gettext_printf "Loading initial ramdisk ...")"
@@ -244,6 +253,20 @@ while [ "x$list" !=3D "x" ] ; do
     fi
   done

+  if [ "x${GRUB_LOAD_DEVICETREE}" =3D "xtrue" ]; then
+    dtb=3D
+    for i in "dtb-${version}" "dtb" ; do
+      if test -e "${dirname}/${i}" ; then
+        dtb=3D"${i}"
+        break
+      fi
+    done
+
+    if test -n "${dtb}" ; then
+      gettext_printf "Found dtb: %s\n" "${dirname}/${dtb}" >&2
+    fi
+  fi
+
   initramfs=3D
   if test -n "${config}" ; then
       initramfs=3D`grep CONFIG_INITRAMFS_SOURCE=3D "${config}" | cut -f2 =
-d=3D | tr -d \"`
=2D-
2.30.0


