Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C1Ytj-0004TJ-Ls
	for mharc-grub-devel@gnu.org; Sun, 29 Aug 2004 19:15:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C1Yth-0004Ra-Nu
	for grub-devel@gnu.org; Sun, 29 Aug 2004 19:15:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C1Ytf-0004QZ-2V
	for grub-devel@gnu.org; Sun, 29 Aug 2004 19:15:40 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C1Yte-0004QL-SD
	for grub-devel@gnu.org; Sun, 29 Aug 2004 19:15:38 -0400
Received: from [207.217.120.227] (helo=starling.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C1Yoa-0006UM-B0
	for grub-devel@gnu.org; Sun, 29 Aug 2004 19:10:24 -0400
Received: from user-0vvde38.cable.mindspring.com ([63.246.184.104]
	helo=[192.168.0.6])
	by starling.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1C1YoZ-0003yO-TE
	for grub-devel@gnu.org; Sun, 29 Aug 2004 16:10:23 -0700
Mime-Version: 1.0 (Apple Message framework v619)
Content-Transfer-Encoding: 7bit
Message-Id: <92A2BE8E-FA10-11D8-A0F6-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: grub-devel@gnu.org
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 29 Aug 2004 18:10:09 -0500
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79b9115134dfa4b8cd4d0ec94e833d2077350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.104
Subject: memset/memcmp/memmove aliases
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
X-List-Received-Date: Sun, 29 Aug 2004 23:15:42 -0000

I just tried to build grub2 from cvs on PPC and got this error:
	grubof-fs_hfs.o(.text+0xbc4): In function `grub_hfs_iterate_dir':
	fs/hfs.c:588: undefined reference to `memset'
	grubof-fs_hfs.o(.text+0xe74): In function `dir_hook':
	fs/hfs.c:728: undefined reference to `memset'

The lines in question are these:
	588:	struct grub_hfs_catalog_key key = {0, grub_cpu_to_be32 (dir), 0, 
""};
	728:	char fname[32] = { 0 };
gcc is turning these into memset calls, despite the fact that this 
object was built with -fno-builtin.

http://gcc.gnu.org/onlinedocs/gcc-3.3.1/gcc/Standards.html#Standards 
says "Most of the compiler support routines used by GCC are present in 
libgcc, but there are a few exceptions. GCC requires the freestanding 
environment provide memcpy, memmove, memset and memcmp."

memcpy has already been aliased to grub_memmove; this patch adds 
aliases for the other three.

-Hollis

2004-08-29	Hollis Blanchard	<hollis@penguinppc.org>
	* kern/misc.c: add aliases for memmove, memcmp, and memset to meet
	gcc "freestanding environment" requirements.

Index: kern/misc.c
===================================================================
RCS file: /cvsroot/grub/grub2/kern/misc.c,v
retrieving revision 1.14
diff -u -r1.14 misc.c
--- kern/misc.c 28 Aug 2004 13:14:29 -0000      1.14
+++ kern/misc.c 29 Aug 2004 22:48:11 -0000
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
@@ -359,6 +363,9 @@

    return s;
  }
+/* GCC emits references to memset() for struct initialization etc.  */
+void *memset (void *s, int c, grub_size_t n)
+  __attribute__ ((alias ("grub_memset")));

  grub_size_t
  grub_strlen (const char *s)



