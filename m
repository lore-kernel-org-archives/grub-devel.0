Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JM7on-0004bp-Fx
	for mharc-grub-devel@gnu.org; Mon, 04 Feb 2008 15:21:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JM7om-0004b3-1i
	for grub-devel@gnu.org; Mon, 04 Feb 2008 15:21:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JM7oj-0004a4-1E
	for grub-devel@gnu.org; Mon, 04 Feb 2008 15:21:27 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JM7oi-0004Zx-S8
	for grub-devel@gnu.org; Mon, 04 Feb 2008 15:21:24 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1JM7oi-0002oC-Ie
	for grub-devel@gnu.org; Mon, 04 Feb 2008 15:21:24 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1JM7oe-0006Ir-3b
	for grub-devel@gnu.org; Mon, 04 Feb 2008 20:21:20 +0000
Received: from adsl-69-234-179-108.dsl.irvnca.pacbell.net ([69.234.179.108])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 04 Feb 2008 20:21:20 +0000
Received: from wa1ter by adsl-69-234-179-108.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 04 Feb 2008 20:21:20 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <wa1ter@myrealbox.com>
Date: Mon, 04 Feb 2008 12:21:11 -0800
Organization: gmane
Message-ID: <1202156471.582.11.camel@k9.localnet>
References: <1202074413.560.7.camel@k9.localnet>  <874pco90mm.fsf@xs4all.nl>
Mime-Version: 1.0
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-179-108.dsl.irvnca.pacbell.net
In-Reply-To: <874pco90mm.fsf@xs4all.nl>
X-Mailer: Evolution 2.12.3nb1 
Sender: news <news@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] to make grub2 compile on NetBSD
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
X-List-Received-Date: Mon, 04 Feb 2008 20:21:28 -0000


On Mon, 2008-02-04 at 16:56 +0100, Marco Gerards wrote:
> walt <wa1ter@myrealbox.com> writes:
> 
> > NetBSD's gcc wants libgcc and libc to define __enable_execute_stack,
> > but this is useless for a free-standing executable like grub.  Define
> > a dummy function in lieu of libgcc to supply __enable_execute_stack.

> ...  If this is for NetBSD only,
> shouldn't you add a #ifdef instead of a comment?

Second try:

	Make NetBSD's gcc happy.

	* kern/mm.c: New dummy symbol __enable_execute_stack.
	(include/grub/mm.h): Likewise.


Index: include/grub/mm.h
===================================================================
RCS file: /sources/grub/grub2/include/grub/mm.h,v
retrieving revision 1.8
diff -u -r1.8 mm.h
--- include/grub/mm.h   21 Jul 2007 23:32:22 -0000      1.8
+++ include/grub/mm.h   4 Feb 2008 20:05:36 -0000
@@ -34,6 +34,11 @@
 void *EXPORT_FUNC(grub_realloc) (void *ptr, grub_size_t size);
 void *EXPORT_FUNC(grub_memalign) (grub_size_t align, grub_size_t size);
 
+#ifdef __NetBSD__
+/* Dummy symbol to make gcc happy. */
+void EXPORT_FUNC(__enable_execute_stack) (void);
+#endif
+
 /* For debugging.  */
 #if defined(MM_DEBUG) && !defined(GRUB_UTIL)
 /* Set this variable to 1 when you want to trace all memory function
calls.  */
Index: kern/mm.c
===================================================================
RCS file: /sources/grub/grub2/kern/mm.c,v
retrieving revision 1.19
diff -u -r1.19 mm.c
--- kern/mm.c   23 Jan 2008 14:57:40 -0000      1.19
+++ kern/mm.c   4 Feb 2008 20:05:36 -0000
@@ -66,6 +66,14 @@
 #include <grub/disk.h>
 #include <grub/dl.h>
 
+#ifdef __NetBSD__
+/* Dummy symbol to make gcc happy. */
+void
+__enable_execute_stack(void)
+{
+}
+#endif
+
 #ifdef MM_DEBUG
 # undef grub_malloc
 # undef grub_realloc





