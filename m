Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1T1M8l-00010J-RF
	for mharc-grub-devel@gnu.org; Tue, 14 Aug 2012 14:46:55 -0400
Received: from eggs.gnu.org ([208.118.235.92]:45265)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1T1Ggs-0000Vg-Dw
	for grub-devel@gnu.org; Tue, 14 Aug 2012 08:57:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1T1Ggq-000637-Fk
	for grub-devel@gnu.org; Tue, 14 Aug 2012 08:57:46 -0400
Received: from e33.co.us.ibm.com ([32.97.110.151]:43321)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1T1Ggq-000630-7O
	for grub-devel@gnu.org; Tue, 14 Aug 2012 08:57:44 -0400
Received: from /spool/local
	by e33.co.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Tue, 14 Aug 2012 06:57:43 -0600
Received: from d03dlp01.boulder.ibm.com (9.17.202.177)
	by e33.co.us.ibm.com (192.168.1.133) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Tue, 14 Aug 2012 06:57:22 -0600
Received: from d03relay01.boulder.ibm.com (d03relay01.boulder.ibm.com
	[9.17.195.226])
	by d03dlp01.boulder.ibm.com (Postfix) with ESMTP id 9347B1FF001F
	for <grub-devel@gnu.org>; Tue, 14 Aug 2012 12:57:17 +0000 (WET)
Received: from d03av03.boulder.ibm.com (d03av03.boulder.ibm.com [9.17.195.169])
	by d03relay01.boulder.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	q7ECv8nF082416
	for <grub-devel@gnu.org>; Tue, 14 Aug 2012 06:57:08 -0600
Received: from d03av03.boulder.ibm.com (loopback [127.0.0.1])
	by d03av03.boulder.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP
	id q7ECv7D4003314
	for <grub-devel@gnu.org>; Tue, 14 Aug 2012 06:57:07 -0600
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d03av03.boulder.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	q7ECv5un003216
	for <grub-devel@gnu.org>; Tue, 14 Aug 2012 06:57:06 -0600
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id 649C4160068C; Tue, 14 Aug 2012 08:57:05 -0400 (EDT)
Received: from beren.br.ibm.com (beren.br.ibm.com [9.18.235.57]) by
	imap.linux.ibm.com (Horde Framework) with HTTP;
	Tue, 14 Aug 2012 08:57:05 -0400
Date: Tue, 14 Aug 2012 08:57:05 -0400
Message-ID: <20120814085705.Horde.Xz_m5pir309QKkshWJ9CW4A@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: grub-devel@gnu.org
Subject: [PATCH 2/2] Search for specific config file when it boots from tftp
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: multipart/mixed; boundary="=_dzR8jJir309QKkshWH0CW4A"
MIME-Version: 1.0
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 12081412-2398-0000-0000-0000096D8BB4
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 32.97.110.151
X-Mailman-Approved-At: Tue, 14 Aug 2012 14:46:54 -0400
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
X-List-Received-Date: Tue, 14 Aug 2012 12:57:49 -0000

This message is in MIME format.

--=_dzR8jJir309QKkshWH0CW4A
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
Content-Disposition: inline


Hi all,

This patch implements a search for a specific configuration (based on  
MAC or IP) when the config file is on the tftp server. He uses the  
following order:

    1) By MAC address (in lower case hexadecimal with dash separators);
    2) By IP (in upper case hexadecimal). It removes one hex digit  
from the end and try again;
    3) The original grub.cfg file.

For example, MAC address e4:1f:13:f4:ad:c2 and IP 192.168.1.100 (C0A80164):

(tftp,192.168.1.1)//boot/grub/grub.cfg-01-e4-1f-13-f4-ad-c2
(tftp,192.168.1.1)//boot/grub/grub.cfg-C0A80164
(tftp,192.168.1.1)//boot/grub/grub.cfg-C0A8016
(tftp,192.168.1.1)//boot/grub/grub.cfg-C0A801
(tftp,192.168.1.1)//boot/grub/grub.cfg-C0A80
(tftp,192.168.1.1)//boot/grub/grub.cfg-C0A8
(tftp,192.168.1.1)//boot/grub/grub.cfg-C0A
(tftp,192.168.1.1)//boot/grub/grub.cfg-C0
(tftp,192.168.1.1)//boot/grub/grub.cfg-C
(tftp,192.168.1.1)//boot/grub/grub.cfg

This procedure is similar to what is used by pxelinux and yaboot:

http://www.syslinux.org/wiki/index.php/PXELINUX#config

-- 
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group
freenode/bluenet: pfsmorigo or smow


--=_dzR8jJir309QKkshWH0CW4A
Content-Type: text/x-patch; charset=utf-8; name=search_configfile.patch
Content-Language: NIL
Content-Disposition: attachment; size=4679; filename=search_configfile.patch
Content-Transfer-Encoding: quoted-printable

=3D=3D=3D modified file 'ChangeLog'=0D
--- ChangeLog	2012-08-14 08:56:19 +0000=0D
+++ ChangeLog	2012-08-14 09:10:27 +0000=0D
@@ -1,5 +1,14 @@=0D
 2012-08-13 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>=0D
=0D
+	Search for specific config file when it boots from tftp.=0D
+=0D
+	* grub-core/normal/main.c: Call search function.=0D
+	* grub-core/net/net.c: New function.=0D
+	* include/grub/net.h: New function.=0D
+=0D
+=0D
+2012-08-13 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>=0D
+=0D
 	* grub-core/kern/misc.c: Add %X option to printf functions.=0D
=0D
 2012-08-05  Gr=C3=A9goire Sutre  <gregoire.sutre@gmail.com>=0D
=0D
=3D=3D=3D modified file 'grub-core/net/net.c'=0D
--- grub-core/net/net.c	2012-06-22 20:02:47 +0000=0D
+++ grub-core/net/net.c	2012-08-14 08:59:46 +0000=0D
@@ -1548,6 +1548,96 @@=0D
   return GRUB_ERR_NONE;=0D
 }=0D
=0D
+grub_err_t=0D
+grub_net_search_configfile (char *config)=0D
+{=0D
+  grub_size_t config_len;=0D
+  char *suffix;=0D
+=0D
+  auto int search_through (grub_size_t num_tries, grub_size_t slice_size);=
=0D
+  int search_through (grub_size_t num_tries, grub_size_t slice_size)=0D
+    {=0D
+      while (num_tries-- > 0)=0D
+        {=0D
+	  grub_dprintf ("net", "probe %s\n", config);=0D
+=0D
+          grub_file_t file;=0D
+          file =3D grub_file_open (config);=0D
+=0D
+          if (file)=0D
+            {=0D
+              grub_file_close (file);=0D
+              grub_dprintf ("net", "found!\n");=0D
+              return 0;=0D
+            }=0D
+          else=0D
+            {=0D
+              if (grub_errno =3D=3D GRUB_ERR_IO)=0D
+                grub_errno =3D GRUB_ERR_NONE;=0D
+            }=0D
+=0D
+          if (grub_strlen (suffix) < slice_size)=0D
+            break;=0D
+=0D
+          config[grub_strlen (config) - slice_size] =3D '\0';=0D
+        }=0D
+=0D
+      return 1;=0D
+    }=0D
+=0D
+  config_len =3D grub_strlen (config);=0D
+  config[config_len] =3D '-';=0D
+  suffix =3D config + config_len + 1;=0D
+=0D
+  struct grub_net_network_level_interface *inf;=0D
+  FOR_NET_NETWORK_LEVEL_INTERFACES (inf)=0D
+    {=0D
+      /* Try by the MAC address. */=0D
+=0D
+      /* Add ethernet type */=0D
+      grub_strcpy (suffix, "01-");=0D
+=0D
+      grub_net_hwaddr_to_str (&inf->hwaddress, suffix + 3);=0D
+=0D
+      char *ptr;=0D
+      for (ptr =3D suffix; *ptr; ptr++)=0D
+        if (*ptr =3D=3D ':')=0D
+          *ptr =3D '-';=0D
+=0D
+      if (search_through (1, 3) =3D=3D 0) return GRUB_ERR_NONE;=0D
+=0D
+      /* Then by IP address */=0D
+=0D
+      switch ((&inf->address)->type)=0D
+        {=0D
+        case GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV6:=0D
+            {=0D
+              break;=0D
+            }=0D
+        case GRUB_NET_NETWORK_LEVEL_PROTOCOL_IPV4:=0D
+            {=0D
+              grub_uint32_t n =3D grub_be_to_cpu32 ((&inf->address)->ipv4)=
;=0D
+              grub_snprintf (suffix, GRUB_NET_MAX_STR_ADDR_LEN, "%02X%02X%=
02X%02X", \=0D
+                             ((n >> 24) & 0xff), ((n >> 16) & 0xff), \=0D
+                             ((n >> 8) & 0xff), ((n >> 0) & 0xff));=0D
+=0D
+              if (search_through (8, 1) =3D=3D 0) return GRUB_ERR_NONE;=0D
+              break;=0D
+            }=0D
+        case GRUB_NET_NETWORK_LEVEL_PROTOCOL_DHCP_RECV:=0D
+          return grub_error (GRUB_ERR_BUG, "shouldn't reach here");=0D
+        default:=0D
+          return grub_error (GRUB_ERR_BUG,=0D
+                             "unsupported address type %d", (&inf->address=
)->type);=0D
+        }=0D
+    }=0D
+=0D
+  /* Remove the remaining minus sign at the end. */=0D
+  config[config_len] =3D '\0';=0D
+=0D
+  return GRUB_ERR_NONE;=0D
+}=0D
+=0D
 static struct grub_preboot *fini_hnd;=0D
=0D
 static grub_command_t cmd_addaddr, cmd_deladdr, cmd_addroute, cmd_delroute=
;=0D
=0D
=3D=3D=3D modified file 'grub-core/normal/main.c'=0D
--- grub-core/normal/main.c	2012-06-28 00:06:36 +0000=0D
+++ grub-core/normal/main.c	2012-08-14 08:56:59 +0000=0D
@@ -32,6 +32,7 @@=0D
 #include <grub/i18n.h>=0D
 #include <grub/charset.h>=0D
 #include <grub/script_sh.h>=0D
+#include <grub/net.h>=0D
=0D
 GRUB_MOD_LICENSE ("GPLv3+");=0D
=0D
@@ -337,10 +338,18 @@=0D
=0D
       prefix =3D grub_env_get ("prefix");=0D
       if (prefix)=0D
-	{=0D
-	  config =3D grub_xasprintf ("%s/grub.cfg", prefix);=0D
-	  if (! config)=0D
-	    goto quit;=0D
+        {=0D
+          grub_size_t config_len;=0D
+          config_len =3D grub_strlen (prefix) + sizeof ("/grub.cfg-XX-XX-X=
X-XX-XX-XX-XX");=0D
+          config =3D grub_malloc (config_len);=0D
+=0D
+          if (! config)=0D
+            goto quit;=0D
+=0D
+          grub_snprintf (config, config_len, "%s/grub.cfg", prefix);=0D
+=0D
+          if (grub_strncmp (prefix + 1, "tftp", sizeof ("tftp") - 1) =3D=
=3D 0)=0D
+            grub_net_search_configfile (config);=0D
=0D
 	  grub_enter_normal_mode (config);=0D
 	  grub_free (config);=0D
=0D
=3D=3D=3D modified file 'include/grub/net.h'=0D
--- include/grub/net.h	2012-06-22 12:17:46 +0000=0D
+++ include/grub/net.h	2012-08-14 08:56:59 +0000=0D
@@ -523,4 +523,7 @@=0D
 #define GRUB_NET_TRIES 40=0D
 #define GRUB_NET_INTERVAL 400=0D
=0D
+grub_err_t=0D
+grub_net_search_configfile (char *config);=0D
+=0D
 #endif /* ! GRUB_NET_HEADER */=0D
=0D

--=_dzR8jJir309QKkshWH0CW4A--


