Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C71dT-0000Uo-12
	for mharc-grub-devel@gnu.org; Mon, 13 Sep 2004 20:57:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C71dQ-0000U3-VG
	for grub-devel@gnu.org; Mon, 13 Sep 2004 20:57:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C71dP-0000TW-1x
	for grub-devel@gnu.org; Mon, 13 Sep 2004 20:57:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C71dO-0000TT-VS
	for grub-devel@gnu.org; Mon, 13 Sep 2004 20:57:27 -0400
Received: from [207.217.120.228] (helo=mynah.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C71Xb-0001Cl-Hm
	for grub-devel@gnu.org; Mon, 13 Sep 2004 20:51:27 -0400
Received: from bi01p1.co.us.ibm.com ([32.97.110.142] helo=[10.0.0.2])
	by mynah.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1C71Xa-0007Xr-4I
	for grub-devel@gnu.org; Mon, 13 Sep 2004 17:51:26 -0700
Mime-Version: 1.0 (Apple Message framework v619)
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-Id: <3371EF29-05E8-11D9-8F77-000A95A0560C@penguinppc.org>
Content-Type: multipart/mixed; boundary=Apple-Mail-8-851766841
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 13 Sep 2004 19:51:23 -0500
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec795132b40fbd1bc8aa419ae1e0d948dd24350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 32.97.110.142
Subject: [patch] build fix: memset, memcmp, memmove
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
X-List-Received-Date: Tue, 14 Sep 2004 00:57:29 -0000


--Apple-Mail-8-851766841
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed

This patch fulfills the requirements for a "freestanding" environment 
listed at 
http://gcc.gnu.org/onlinedocs/gcc-3.3.1/gcc/Standards.html#Standards .

2004-09-13	Hollis Blanchard	<hollis@penguinppc.org>

	* kern/misc.c: add aliases for memmove, memcmp, and memset

-Hollis


--Apple-Mail-8-851766841
Content-Transfer-Encoding: 7bit
Content-Type: application/octet-stream; x-unix-mode=0644;
	name="01-freestanding.diff"
Content-Disposition: attachment;
	filename=01-freestanding.diff

Index: kern/misc.c
===================================================================
RCS file: /cvsroot/grub/grub2/kern/misc.c,v
retrieving revision 1.14
diff -u -r1.14 misc.c
--- kern/misc.c	28 Aug 2004 13:14:29 -0000	1.14
+++ kern/misc.c	14 Sep 2004 00:21:46 -0000
@@ -45,6 +45,8 @@
   
   return dest;
 }
+void *memmove (void *dest, const void *src, grub_size_t n)
+  __attribute__ ((alias ("grub_memmove")));
 /* GCC emits references to memcpy() for struct copies etc.  */
 void *memcpy (void *dest, const void *src, grub_size_t n)
   __attribute__ ((alias ("grub_memmove")));
@@ -134,6 +136,8 @@
 
   return 0;
 }
+void *memcmp (const void *s1, const void *s2, grub_size_t n)
+  __attribute__ ((alias ("grub_memcmp")));
 
 int
 grub_strcmp (const char *s1, const char *s2)
@@ -359,6 +363,8 @@
 
   return s;
 }
+void *memset (void *s, int c, grub_size_t n)
+  __attribute__ ((alias ("grub_memset")));
 
 grub_size_t
 grub_strlen (const char *s)

--Apple-Mail-8-851766841--



