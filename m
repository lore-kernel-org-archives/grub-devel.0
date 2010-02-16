Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NhRQN-0003uB-Dp
	for mharc-grub-devel@gnu.org; Tue, 16 Feb 2010 12:41:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NhRQM-0003rc-1q
	for grub-devel@gnu.org; Tue, 16 Feb 2010 12:41:26 -0500
Received: from [140.186.70.92] (port=32925 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NhRQL-0003qF-A7
	for grub-devel@gnu.org; Tue, 16 Feb 2010 12:41:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <mrabran@linux.vnet.ibm.com>) id 1NhRQK-0003sQ-7V
	for grub-devel@gnu.org; Tue, 16 Feb 2010 12:41:25 -0500
Received: from e24smtp05.br.ibm.com ([32.104.18.26]:53241)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <mrabran@linux.vnet.ibm.com>) id 1NhRQJ-0003qG-TW
	for grub-devel@gnu.org; Tue, 16 Feb 2010 12:41:24 -0500
Received: from mailhub1.br.ibm.com (mailhub1.br.ibm.com [9.18.232.109])
	by e24smtp05.br.ibm.com (8.14.3/8.13.1) with ESMTP id o1GHTID4030511
	for <grub-devel@gnu.org>; Tue, 16 Feb 2010 15:29:18 -0200
Received: from d24av01.br.ibm.com (d24av01.br.ibm.com [9.8.31.91])
	by mailhub1.br.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	o1GHhq4v971244
	for <grub-devel@gnu.org>; Tue, 16 Feb 2010 15:43:52 -0200
Received: from d24av01.br.ibm.com (loopback [127.0.0.1])
	by d24av01.br.ibm.com (8.14.3/8.13.1/NCO v10.0 AVout) with ESMTP id
	o1GHfAjw002626
	for <grub-devel@gnu.org>; Tue, 16 Feb 2010 15:41:10 -0200
Received: from [9.8.6.232] ([9.8.6.232])
	by d24av01.br.ibm.com (8.14.3/8.13.1/NCO v10.0 AVin) with ESMTP id
	o1GHf9Ie002622
	for <grub-devel@gnu.org>; Tue, 16 Feb 2010 15:41:10 -0200
From: Manoel Rebelo Abraches <mrabran@linux.vnet.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <1265913384.1810.23.camel@abranches-laptop>
References: <1265913384.1810.23.camel@abranches-laptop>
Content-Type: multipart/mixed; boundary="=-NVtBCFqW+CFR18dbnCVM"
Date: Tue, 16 Feb 2010 15:41:09 -0200
Message-ID: <1266342069.22852.5.camel@abranches-laptop>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: [PATCH] delete and backspace; unimplemented keys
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
X-List-Received-Date: Tue, 16 Feb 2010 17:41:26 -0000


--=-NVtBCFqW+CFR18dbnCVM
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit

Hi.
As talked with phcoder in #grub on freenode, there is a cleaner version
of the first patch, taking in consideration the recent changes in
ofconsole.
There is also a little fix to get the "~" character when the "DEL" key
is pressed. 

On Thu, 2010-02-11 at 16:36 -0200, Manoel Rebelo Abraches wrote:
> Hello.
> We have made those simple patches to fix some problems with
> unimplemented keys in ieee1275 terminals.
> The first patch (ofconsole_keys) implements the "backspace" and "delete"
> keys.
> The second one (ofconsole_unimplemented_keys) will clean the buffer of
> unknown keys and prevent garbage to show up in the screen. This patch
> was tested in both P5 and P6 machines.
> Please review and let me know your opinion about it.
> Thank you.
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


-- 
Best Regards,

Manoel Rebelo Abranches
Software engineer
IBM - Linux Technology Center - Brazil

--=-NVtBCFqW+CFR18dbnCVM
Content-Disposition: attachment; filename="ofconsole_keys.patch"
Content-Type: text/x-patch; name="ofconsole_keys.patch"; charset="UTF-8"
Content-Transfer-Encoding: 7bit

=== modified file 'ChangeLog'
--- ChangeLog	2010-02-14 17:36:26 +0000
+++ ChangeLog	2010-02-16 16:41:50 +0000
@@ -130,6 +130,11 @@
 
 	* util/grub-mkrawimage.c (generate_image): Add forgotten ALIGN_UP.
 
+2010-02-16  Manoel Rebelo Abranches <mrabran@br.ibm.com>
+
+	* term/ieee1275/ofconsole.c (grub_ofconsole_readkey): Add some
+	unimplemented keys.
+
 2010-02-10  Vladimir Serbinenko  <phcoder@gmail.com>
 
 	Pass SIMPLE framebuffer size in bytes and not 64K blocks.

=== modified file 'term/ieee1275/ofconsole.c'
--- term/ieee1275/ofconsole.c	2010-02-14 13:52:10 +0000
+++ term/ieee1275/ofconsole.c	2010-02-16 19:15:34 +0000
@@ -202,9 +202,16 @@
 
   grub_ieee1275_read (stdin_ihandle, &c, 1, &actual);
 
-  if (actual > 0 && c == '\e')
+  if (actual > 0)
+    switch(c)
     {
       grub_uint64_t start;
+      case 0x7f:
+        /* Backspace: Ctrl-h.  */
+        c=8; 
+        break;
+      case '\e':
+
       grub_ieee1275_read (stdin_ihandle, &c, 1, &actual);
 
       /* On 9600 we have to wait up to 12 milliseconds.  */
@@ -247,7 +254,25 @@
 	  /* Left: Ctrl-b.  */
 	  c = GRUB_TERM_LEFT;
 	  break;
+  	  case '3':
+
+            grub_ieee1275_read (stdin_ihandle, &c, 1, &actual);
+            /* On 9600 we have to wait up to 12 milliseconds.  */
+            start = grub_get_time_ms ();
+            while (actual <= 0 && grub_get_time_ms () - start < 12)
+              grub_ieee1275_read (stdin_ihandle, &c, 1, &actual);
+
+            if (actual <= 0)
+  	      return 0;
+  	    
+            /* Delete: Ctrl-d.  */
+            if (c == '~')
+  	      c = 4;
+            else
+              return 0;
+  	    break;
 	}
+      break;
     }
 
   *key = c;


--=-NVtBCFqW+CFR18dbnCVM--



