Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JL4xs-0001WE-9S
	for mharc-grub-devel@gnu.org; Fri, 01 Feb 2008 18:06:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JL4xr-0001W9-Nc
	for grub-devel@gnu.org; Fri, 01 Feb 2008 18:06:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JL4xr-0001Vx-99
	for grub-devel@gnu.org; Fri, 01 Feb 2008 18:06:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JL4xr-0001Vu-2f
	for grub-devel@gnu.org; Fri, 01 Feb 2008 18:06:31 -0500
Received: from ep09.pld-linux.org ([217.73.31.20])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <agaran@ep09.pld-linux.org>) id 1JL4xq-0001wH-Ea
	for grub-devel@gnu.org; Fri, 01 Feb 2008 18:06:30 -0500
Received: from agaran by ep09.pld-linux.org with local (Exim 4.68)
	(envelope-from <agaran@ep09.pld-linux.org>) id 1JL4xo-00018C-R9
	for grub-devel@gnu.org; Sat, 02 Feb 2008 00:06:28 +0100
Date: Sat, 2 Feb 2008 00:06:28 +0100
From: Maciej 'Agaran' Pijanka <agaran@pld-linux.org>
To: Grub Devel List <grub-devel@gnu.org>
Message-ID: <20080201230628.GB2974@ep09.pld-linux.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.4.2.3i
Sender: PLD Agaran <agaran@ep09.pld-linux.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: disk/ata.c patch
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
X-List-Received-Date: Fri, 01 Feb 2008 23:06:31 -0000


Hello

am trying to get working grub2 as payload for coreboot2 without
much success but thats another story but i created that patch maybe
anyone finds it usefull or interesting.

Index: disk/ata.c
===================================================================
RCS file: /sources/grub/grub2/disk/ata.c,v
retrieving revision 1.6
diff -u -r1.6 ata.c
--- disk/ata.c	5 Nov 2007 16:15:26 -0000	1.6
+++ disk/ata.c	1 Feb 2008 22:59:35 -0000
@@ -204,18 +204,36 @@
 grub_ata_dumpinfo (struct grub_ata_device *dev, char *info)
 {
   char text[41];
+  char *s,*p = 0;
 
   /* The device information was read, dump it for debugging.  */
-  grub_ata_strncpy (text, info + 20, 20);
-  grub_printf ("Serial: %s\n", text);
+  grub_ata_strncpy (text, info + 54, 40); // model
+  s=text;
+  while(*s) {
+	  if(*s != ' ')
+		  p = (char *)s;
+	  s++;
+  }
+  *p = '\0';
+  grub_printf("ata%d: Model: %s, ", dev->port * 2 + dev->device, text);
+  grub_ata_strncpy (text, info + 20, 20); // serial
+  s=text;
+  while(*s) {
+	  if(*s != ' ')
+		  p = (char *)s;
+	  s++;
+  }
+  *p = '\0';
+  grub_printf("Serial: %s, ", text);
   grub_ata_strncpy (text, info + 46, 8);
-  grub_printf ("Firmware: %s\n", text);
-  grub_ata_strncpy (text, info + 54, 40);
-  grub_printf ("Model: %s\n", text);
-
-  grub_printf ("Addressing: %d\n", dev->addr);
-  grub_printf ("#sectors: %d\n", dev->size);
-
+  s=text;
+  while(*s) {
+	  if(*s != ' ')
+		  p = (char *)s;
+	  s++;
+  }
+  *p = '\0';
+  grub_printf ("Firmware: %s, Addressing: %d, #sectors: %d\n", text, dev->addr, dev->size);
 }
 
 static grub_err_t


best regards


-- 
agaran at pld dash linux dot org :: PLD Linux Developer [#133161]
I do not fear computers. I fear the lack of them. [Isaac Asimov]


