Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SZRAs-0002xl-TZ
	for mharc-grub-devel@gnu.org; Tue, 29 May 2012 14:29:42 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55335)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@linux.vnet.ibm.com>) id 1SZRAp-0002xa-My
	for grub-devel@gnu.org; Tue, 29 May 2012 14:29:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@linux.vnet.ibm.com>) id 1SZRAn-0004Hw-Sx
	for grub-devel@gnu.org; Tue, 29 May 2012 14:29:39 -0400
Received: from e37.co.us.ibm.com ([32.97.110.158]:45124)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@linux.vnet.ibm.com>) id 1SZRAn-00047B-M9
	for grub-devel@gnu.org; Tue, 29 May 2012 14:29:37 -0400
Received: from /spool/local
	by e37.co.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@linux.vnet.ibm.com>;
	Tue, 29 May 2012 12:28:56 -0600
Received: from d01dlp03.pok.ibm.com (9.56.224.17)
	by e37.co.us.ibm.com (192.168.1.137) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Tue, 29 May 2012 12:28:09 -0600
Received: from d01relay06.pok.ibm.com (d01relay06.pok.ibm.com [9.56.227.116])
	by d01dlp03.pok.ibm.com (Postfix) with ESMTP id 2AAF2C9005E
	for <grub-devel@gnu.org>; Tue, 29 May 2012 14:28:05 -0400 (EDT)
Received: from d01av04.pok.ibm.com (d01av04.pok.ibm.com [9.56.224.64])
	by d01relay06.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	q4TIS8Gk25166066
	for <grub-devel@gnu.org>; Tue, 29 May 2012 14:28:08 -0400
Received: from d01av04.pok.ibm.com (loopback [127.0.0.1])
	by d01av04.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP id
	q4TIS8BU023672
	for <grub-devel@gnu.org>; Tue, 29 May 2012 14:28:08 -0400
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d01av04.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	q4TIS8Ec023648
	for <grub-devel@gnu.org>; Tue, 29 May 2012 14:28:08 -0400
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id 9BD151600062; Tue, 29 May 2012 14:28:07 -0400 (EDT)
Received: from beren.br.ibm.com (beren.br.ibm.com [9.18.235.57]) by
	imap.linux.ibm.com (Horde Framework) with HTTP;
	Tue, 29 May 2012 14:28:07 -0400
Date: Tue, 29 May 2012 14:28:07 -0400
Message-ID: <20120529142807.Horde.OEb8Spir309PxRU3g5GgjYA@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo <pfsmorigo@linux.vnet.ibm.com>
To: grub-devel@gnu.org
Subject: [PATCH] Skip boot-device set for powerpc-ieee1275
User-Agent: Internet Messaging Program (IMP) H4 (5.0.10)
Content-Type: multipart/mixed; boundary="=_Kg1XpJir309PxRU3g25gjYA"
MIME-Version: 1.0
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 12052918-7408-0000-0000-00000568EA7B
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 32.97.110.158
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
X-List-Received-Date: Tue, 29 May 2012 18:29:41 -0000

This message is in MIME format.

--=_Kg1XpJir309PxRU3g25gjYA
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
Content-Disposition: inline

This patch is to skip the boot-device set for powerpc-ieee1275.  
Changing it could be problematic in some cases.
The choice of the boot device can be done by the SMS menu of the firmware.

-- 
Paulo Flabiano Smorigo
Linux Technology Center Brazil Software Engineer
IBM Systems & Technology Group
pfsmorigo@br.ibm.com / pfsmorigo@linux.vnet.ibm.com
irc: pfsmorigo

--=_Kg1XpJir309PxRU3g25gjYA
Content-Type: text/x-patch; charset=us-ascii;
 name=skip_boot-device_set_for_powerpc-ieee1275.patch
Content-Disposition: attachment;
 filename=skip_boot-device_set_for_powerpc-ieee1275.patch; size=1323

=== modified file 'util/grub-install.in'
--- util/grub-install.in	2012-05-11 19:07:39 +0000
+++ util/grub-install.in	2012-05-29 18:22:55 +0000
@@ -799,14 +799,16 @@
 	    }
 	fi
 
-	"$nvsetenv" boot-device "$boot_device" || {
-	    # TRANSLATORS: The %s will be replaced by an external program name.
-	    gettext_printf "\`%s' failed.\n" "$nvsetenv" 1>&2
-	    gettext "You will have to set \`boot-device' variable manually.  At the IEEE1275 prompt, type:" 1>&2
-	    echo 1>&2
-	    echo "  setenv boot-device $boot_device" 1>&2
-	    exit 1
-	}
+        if [ "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = "i386-ieee1275" ]; then
+    	    "$nvsetenv" boot-device "$boot_device" || {
+	        # TRANSLATORS: The %s will be replaced by an external program name.
+                gettext_printf "\`%s' failed.\n" "$nvsetenv" 1>&2
+                gettext "You will have to set \`boot-device' variable manually.  At the IEEE1275 prompt, type:" 1>&2
+                echo 1>&2
+                echo "  setenv boot-device $boot_device" 1>&2
+                exit 1
+            }
+        fi
     fi
 elif [ x"${grub_modinfo_target_cpu}-${grub_modinfo_platform}" = xmips-arc ]; then
     dvhtool -d "${install_device}" --unix-to-vh "{grubdir}/${grub_modinfo_target_cpu}-$grub_modinfo_platform/core.${imgext}" grub


--=_Kg1XpJir309PxRU3g25gjYA--


