Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOH54-0007qS-Gh
	for mharc-grub-devel@gnu.org; Wed, 30 Jul 2008 15:11:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOH51-0007po-Uu
	for grub-devel@gnu.org; Wed, 30 Jul 2008 15:11:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOH50-0007pL-I1
	for grub-devel@gnu.org; Wed, 30 Jul 2008 15:11:23 -0400
Received: from [199.232.76.173] (port=36088 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOH50-0007pI-CX
	for grub-devel@gnu.org; Wed, 30 Jul 2008 15:11:22 -0400
Received: from moutng.kundenserver.de ([212.227.126.179]:61791)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KOH50-00056s-68
	for grub-devel@gnu.org; Wed, 30 Jul 2008 15:11:22 -0400
Received: from [85.180.34.54] (e180034054.adsl.alicedsl.de [85.180.34.54])
	by mrelayeu.kundenserver.de (node=mrelayeu8) with ESMTP (Nemesis)
	id 0ML31I-1KOH4y3gcS-0000mI; Wed, 30 Jul 2008 21:11:21 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: grub-devel@gnu.org
Content-Type: text/plain
Date: Wed, 30 Jul 2008 21:11:22 +0200
Message-Id: <1217445082.23034.22.camel@fz-deb.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19T6i9pU02jTueZ3IDcQtZ+SDT/a7CZiAyZX//
	1y83gHF0wJWTWbCQnFTueoJsaCUkDJfoX7ISa5d0mwJsfP++Yi
	HP+PTd+NR3Jmt2kjxIfvsEtsWhkse7A
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: [PATCH] Add support for /dev/md/N style mdraid devices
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
X-List-Received-Date: Wed, 30 Jul 2008 19:11:24 -0000

Here's a patch to add support for the /dev/md/N form of mdraid devices.


2008-07-30  Felix Zielcke  <fzielcke@z-51.de>

	* util/getroot.c: Add support for /dev/md/N style mdraid devices.



Index: util/getroot.c
===================================================================
--- util/getroot.c	(Revision 1753)
+++ util/getroot.c	(Arbeitskopie)
@@ -460,6 +460,12 @@
 	  memcpy (grub_dev, os_dev + 5, 7);
 	  grub_dev[7] = '\0';
 	}
+      else if (os_dev[7] == '/' && os_dev[8] >= '0' && os_dev[8] <= '9')
+	{
+	  memcpy (grub_dev, os_dev + 5, 2);
+	  memcpy (grub_dev + 2, os_dev + 8, 5);
+	  grub_dev[7] = '\0';
+	}
       else
 	grub_util_error ("Unknown kind of RAID device `%s'", os_dev);




