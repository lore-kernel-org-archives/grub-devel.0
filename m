Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1ClAyW-00015e-8M
	for mharc-grub-devel@gnu.org; Sun, 02 Jan 2005 14:01:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1ClAyU-00015H-0c
	for grub-devel@gnu.org; Sun, 02 Jan 2005 14:01:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1ClAyS-00014T-JH
	for grub-devel@gnu.org; Sun, 02 Jan 2005 14:01:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1ClAyS-00014Q-H0
	for grub-devel@gnu.org; Sun, 02 Jan 2005 14:01:08 -0500
Received: from [207.217.121.170] (helo=pop-a065b10.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ClAlq-00036O-9G
	for grub-devel@gnu.org; Sun, 02 Jan 2005 13:48:06 -0500
Received: from user-0vvde4j.cable.mindspring.com ([63.246.184.147]
	helo=miracle)
	by pop-a065b10.pas.sa.earthlink.net with esmtp (Exim 3.33 #1)
	id 1ClAlp-0000Ry-00
	for grub-devel@gnu.org; Sun, 02 Jan 2005 10:48:05 -0800
Received: from hollis by miracle with local (Exim 3.36 #1 (Debian))
	id 1ClATc-00075V-00
	for <grub-devel@gnu.org>; Sun, 02 Jan 2005 12:29:16 -0600
Date: Sun, 2 Jan 2005 12:29:15 -0600
To: grub-devel@gnu.org
Message-ID: <20050102182915.GA27227@miracle>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.6+20040907i
From: Hollis Blanchard <hollis@penguinppc.org>
Subject: Re: Claim on IEEE1275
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
X-List-Received-Date: Sun, 02 Jan 2005 19:01:10 -0000

This patch implements the idea I described: only use "map" in virtual
mode, and report errors instead of treating them as fatal. It fixes
Linux loading on briQ (and most likely Pegasos). May I check it in?

2005-01-02  Hollis Blanchard  <hollis@penguinppc.org>
	* boot/powerpc/ieee1275/cmain.c (grub_ieee1275_realmode): New
	variable.
	(find_options): New function.
	(cmain): Call find_options.
	* include/grub/powerpc/ieee1275/ieee1275.h
	(grub_ieee1275_realmode): New extern.
	* kern/powerpc/ieee1275/openfw.c (grub_claimmap): Only call
	grub_map if grub_ieee1275_realmode is false. Print map failures,
	but return success.

Index: boot/powerpc/ieee1275/cmain.c
===================================================================
RCS file: /cvsroot/grub/grub2/boot/powerpc/ieee1275/cmain.c,v
retrieving revision 1.5
diff -u -p -r1.5 cmain.c
--- boot/powerpc/ieee1275/cmain.c	27 Dec 2004 13:46:20 -0000	1.5
+++ boot/powerpc/ieee1275/cmain.c	2 Jan 2005 17:40:57 -0000
@@ -37,8 +37,21 @@ struct module_info
 intptr_t (*grub_ieee1275_entry_fn) (void *);
 
 grub_uint32_t grub_ieee1275_flags;
+int grub_ieee1275_realmode;
 
 
+
+static void
+find_options (void)
+{
+  grub_ieee1275_phandle_t options;
+
+  grub_ieee1275_finddevice ("/options", &options);
+
+  grub_ieee1275_get_property (options, "real-mode?", &grub_ieee1275_realmode,
+			      sizeof (grub_ieee1275_realmode), 0);
+}
+
 /* Setup the argument vector and pass control over to the main
    function.  */
 void
@@ -72,6 +85,8 @@ cmain (uint32_t r3, uint32_t r4 __attrib
       grub_ieee1275_entry_fn = (intptr_t (*)(void *)) r5;
     }
 
+  find_options ();
+
   /* If any argument was passed to the kernel (us), they are
      put in the bootargs property of /chosen.  The string can
      be null (just the nul-character), so check that the size
Index: include/grub/powerpc/ieee1275/ieee1275.h
===================================================================
RCS file: /cvsroot/grub/grub2/include/grub/powerpc/ieee1275/ieee1275.h,v
retrieving revision 1.10
diff -u -p -r1.10 ieee1275.h
--- include/grub/powerpc/ieee1275/ieee1275.h	27 Dec 2004 13:46:20 -0000	1.10
+++ include/grub/powerpc/ieee1275/ieee1275.h	2 Jan 2005 17:40:58 -0000
@@ -66,6 +66,7 @@ typedef intptr_t grub_ieee1275_phandle_t
 
 extern intptr_t (*grub_ieee1275_entry_fn) (void *);
 extern grub_uint32_t grub_ieee1275_flags;
+extern int grub_ieee1275_realmode;
 
 /* Old World firmware fails seek when "dev:0" is opened.  */
 #define GRUB_IEEE1275_NO_PARTITION_0 0x1
Index: kern/powerpc/ieee1275/openfw.c
===================================================================
RCS file: /cvsroot/grub/grub2/kern/powerpc/ieee1275/openfw.c,v
retrieving revision 1.6
diff -u -p -r1.6 openfw.c
--- kern/powerpc/ieee1275/openfw.c	27 Dec 2004 13:46:20 -0000	1.6
+++ kern/powerpc/ieee1275/openfw.c	2 Jan 2005 17:40:58 -0000
@@ -189,10 +189,9 @@ grub_claimmap (grub_addr_t addr, grub_si
 {
   if (grub_ieee1275_claim (addr, size, 0, 0))
     return -1;
-  if (grub_map (addr, addr, size, 0x00))
-    {
-      grub_ieee1275_release (addr, size);
-      return -1;
-    }
+
+  if ((! grub_ieee1275_realmode) && grub_map (addr, addr, size, 0x00))
+    grub_printf ("map failed: address 0x%x, size 0x%x\n", addr, size);
+
   return 0;
 }


