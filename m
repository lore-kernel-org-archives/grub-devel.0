Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CHEbc-0004RL-IW
	for mharc-grub-devel@gnu.org; Tue, 12 Oct 2004 00:49:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CHEba-0004Pz-Vx
	for grub-devel@gnu.org; Tue, 12 Oct 2004 00:49:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CHEba-0004P8-6X
	for grub-devel@gnu.org; Tue, 12 Oct 2004 00:49:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CHEba-0004Os-3Z
	for grub-devel@gnu.org; Tue, 12 Oct 2004 00:49:46 -0400
Received: from [207.217.120.228] (helo=mynah.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CHEUV-0005Av-2I
	for grub-devel@gnu.org; Tue, 12 Oct 2004 00:42:27 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by mynah.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1CHEUU-0006GF-Ld
	for grub-devel@gnu.org; Mon, 11 Oct 2004 21:42:26 -0700
Mime-Version: 1.0 (Apple Message framework v619)
Content-Transfer-Encoding: quoted-printable
Message-Id: <1BC0E666-1C09-11D9-AD2F-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 11 Oct 2004 23:42:23 -0500
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79288ce0ba8e1df3f1e1e38c6960e80a2e350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: [ppc rfc] memory allocation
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
X-List-Received-Date: Tue, 12 Oct 2004 04:49:47 -0000

This patch (yes I'm sorry its whitespace will be eaten) changes the=20
memory allocation layout: we start after 0x3000 (the exception=20
vectors), then use the /memory/available property to claim all memory=20
up to 20M, where Linux expects to live.

Also we can move grub_console_init() earlier, which I think is a good=20
thing.

We should probably find the true length of /memory/available and then=20
use alloca() to allocate it, since on large or complicated systems it=20
might be large.

I haven't tested this all the way on New World yet (getting the GRUB=20
prompt works), but is the general idea ok?

-Hollis

Index: include/grub/powerpc/ieee1275/ieee1275.h
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /cvsroot/grub/grub2/include/grub/powerpc/ieee1275/ieee1275.h,v
retrieving revision 1.6
diff -u -r1.6 ieee1275.h
--- include/grub/powerpc/ieee1275/ieee1275.h	12 Oct 2004 03:56:10=20
-0000	1.6
+++ include/grub/powerpc/ieee1275/ieee1275.h	12 Oct 2004 04:29:11 =
-0000
@@ -49,6 +49,9 @@
  /* Old World firmware fails seek when "dev:0" is opened.  */
  #define GRUB_IEEE1275_NO_PARTITION_0 0x1

+#define GRUB_IEEE1275_OS_BASE 0x01400000
+#define GRUB_IEEE1275_RESERVED_MEM 0x00003000
+
  =0C

  uint32_t EXPORT_FUNC(grub_ieee1275_decode_int_4) (unsigned char *p);
@@ -98,6 +101,7 @@
  int EXPORT_FUNC(grub_ieee1275_set_color) (grub_ieee1275_ihandle_t=20
ihandle,
  					  int index, int r, int g, int =
b);

+void EXPORT_FUNC(abort) (void);

  grub_err_t EXPORT_FUNC(grub_devalias_iterate)
       (int (*hook) (struct grub_ieee1275_devalias *alias));
Index: kern/powerpc/ieee1275/init.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /cvsroot/grub/grub2/kern/powerpc/ieee1275/init.c,v
retrieving revision 1.6
diff -u -r1.6 init.c
--- kern/powerpc/ieee1275/init.c	3 Oct 2004 09:19:10 -0000	=
1.6
+++ kern/powerpc/ieee1275/init.c	12 Oct 2004 04:29:11 -0000
@@ -46,14 +46,52 @@
    for (;;);
  }

+/* Find free memory in /memory/available. Use it all, up to the OS=20
base.  */
+void
+grub_arch_mem_init(void)
+{
+  char data[64];
+  grub_ieee1275_phandle_t memory;
+  grub_size_t actual;
+  struct grub_ieee1275_mem_region *range;
+
+  if (grub_ieee1275_finddevice ("/memory", &memory))
+    abort();
+
+  if (grub_ieee1275_get_property (memory, "available", data, sizeof=20
data,
+				  &actual))
+    abort ();
+
+  for (range =3D (struct grub_ieee1275_mem_region *)data;
+       range < (struct grub_ieee1275_mem_region *)(data + actual);
+       range++) {
+    /* Leave GRUB_IEEE1275_OS_BASE and above free.  */
+    if (range->start > GRUB_IEEE1275_OS_BASE)
+      continue;
+    if (range->start + range->size > GRUB_IEEE1275_OS_BASE)
+      range->size =3D GRUB_IEEE1275_OS_BASE - range->start;
+
+    /* briQ firmware leaves the exception vectors in=20
/memory/available, but
+     * we should really avoid that.  */
+    if (range->start < GRUB_IEEE1275_RESERVED_MEM)
+      {
+	if (range->start + range->size < GRUB_IEEE1275_RESERVED_MEM)
+	  continue;
+	range->size -=3D GRUB_IEEE1275_RESERVED_MEM - range->start;
+	range->start =3D GRUB_IEEE1275_RESERVED_MEM;
+      }
+
+    if (grub_ieee1275_claim (range->start, range->size, 0, 0) =3D=3D =
-1)
+      continue;
+    grub_mm_init_region ((void *) range->start, range->size);
+  }
+}
+
  void
  grub_machine_init (void)
  {
-  if (grub_ieee1275_claim (0x300000, 0x150000, 0, 0) =3D=3D -1)
-    abort (); /* Damn, we are in trouble!  */
-
-  /* The memory allocations were copied from yaboot.  */
-  grub_mm_init_region ((void *) 0x300000, 0x150000);
+  grub_console_init ();
+  grub_arch_mem_init ();

    /* XXX: Loadable modules are not supported.  */
    grub_env_set ("prefix", "");
@@ -64,7 +102,6 @@
    grub_linux_init ();
    grub_linux_normal_init ();
    grub_ofdisk_init ();
-  grub_console_init ();
  }

  int



