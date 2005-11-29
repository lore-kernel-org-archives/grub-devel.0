Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EhDd7-0000Uv-OZ
	for mharc-grub-devel@gnu.org; Tue, 29 Nov 2005 17:07:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EhDd5-0000TT-2R
	for grub-devel@gnu.org; Tue, 29 Nov 2005 17:07:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EhDd3-0000SR-8z
	for grub-devel@gnu.org; Tue, 29 Nov 2005 17:07:14 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EhDd3-0000SN-38
	for grub-devel@gnu.org; Tue, 29 Nov 2005 17:07:13 -0500
Received: from [66.163.169.225] (helo=smtp105.mail.sc5.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EhDd2-0000Bx-Ci
	for grub-devel@gnu.org; Tue, 29 Nov 2005 17:07:12 -0500
Received: (qmail 94243 invoked from network); 29 Nov 2005 22:05:30 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Date:From:To:Subject:Message-ID:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type;
	b=SXOnPPWwfOOtuoH867Y4z8GfIjr4HFX4q/6e6Zarh1M4XcbupfJYHXkCzUtvkoZ/myn/oWUXh8S3gDO15WkpA9SYao1LSEG1SKA3uTnY1/42FyL9jvFSECLt+RV4wdJ2bVL9DosQYFgaiJVudXFymaHXtxTVV+aiJzQ/KOoNZtM=
	; 
Received: from unknown (HELO synapse) (subdino2004@83.204.26.57 with login)
	by smtp105.mail.sc5.yahoo.com with SMTP; 29 Nov 2005 22:05:29 -0000
Date: Tue, 29 Nov 2005 23:05:21 +0100
From: Vincent Pelletier <subdino2004@yahoo.fr>
To: grub-devel@gnu.org
Message-ID: <20051129230521.097f014b@synapse>
In-Reply-To: <436D1420.80507@yahoo.fr>
References: <436CBF00.1060304@yahoo.fr> <200511051928.49549.okuji@enbug.org>
	<436D1420.80507@yahoo.fr>
X-Mailer: Sylpheed-Claws 1.9.100 (GTK+ 2.6.10; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="MP_bwk9x/C4XgvvBlj.zlVWsLF"
Subject: Re: play.c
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
X-List-Received-Date: Tue, 29 Nov 2005 22:07:15 -0000

--MP_bwk9x/C4XgvvBlj.zlVWsLF
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: base64
Content-Disposition: inline

LS0tLS1CRUdJTiBQR1AgU0lHTkVEIE1FU1NBR0UtLS0tLQ0KSGFzaDogU0hBMQ0KDQpOZXcgdmVy
c2lvbiBvZiBteSBwYXRjaC4NCkkgdGhpbmsgSSBmb2xsb3dlZCBhbGwgdGhlIGdpdmVuIGFkdmlj
ZXMuDQoNClZpbmNlbnQgUGVsbGV0aWVyDQotLS0tLUJFR0lOIFBHUCBTSUdOQVRVUkUtLS0tLQ0K
VmVyc2lvbjogR251UEcgdjEuNC4yIChHTlUvTGludXgpDQoNCmlEOERCUUZEak5DbmliTitNWEhr
QW9nUkF0SzhBSjRySW5YTW9XcWlyZENXVXdrcmNoejFoaEFXWEFDZmV0TmcNCnQ5WGxDMlhTNHpM
ajA4VGY2QTJISHp5SVB3TUZBVU9NMEtjVVJDZ3BGREtPMVJFQzByd0FuaWZISEI2NldJdlUNCndM
NVRHVkc3eUF5T050QURBS0MwMmxEVHU4QzE3OElWcVYyZWpmV2RzQWk0V1E9PQ0KPTRVSmcNCi0t
LS0tRU5EIFBHUCBTSUdOQVRVUkUtLS0tLQ0K

--MP_bwk9x/C4XgvvBlj.zlVWsLF
Content-Type: text/x-patch; name=play.diff
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment; filename=play.diff

Index: commands/i386/pc/play.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: commands/i386/pc/play.c
diff -N commands/i386/pc/play.c
--- /dev/null	1 Jan 1970 00:00:00 -0000
+++ commands/i386/pc/play.c	29 Nov 2005 22:03:58 -0000
@@ -0,0 +1,228 @@
+/* play.c - command to play a tune  */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2005  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+/* Lots of this file is borrowed from GNU/Hurd generic-speaker driver.  */
+
+#include <grub/normal.h>
+#include <grub/dl.h>
+#include <grub/arg.h>
+#include <grub/file.h>
+#include <grub/disk.h>
+#include <grub/term.h>
+#include <grub/misc.h>
+
+/* Read a byte from a port.  */
+static inline unsigned char
+inb (unsigned short port)
+{
+  unsigned char value;
+  asm volatile ("inb    %w1, %0" : "=3Da" (value) : "Nd" (port));
+  return value;
+}
+
+/* Write a byte to a port.  */
+static inline void
+outb (unsigned short port, unsigned char value)
+{
+  asm volatile ("outb   %b0, %w1" : : "a" (value), "Nd" (port));
+}
+
+/* The speaker port.  */
+#define SPEAKER			0x61
+
+/* If 0, follow state of SPEAKER_DATA bit, otherwise enable output
+   from timer 2.  */
+#define SPEAKER_TMR2		0x01
+
+/* If SPEAKER_TMR2 is not set, this provides direct input into the
+   speaker.  Otherwise, this enables or disables the output from the
+   timer.  */
+#define SPEAKER_DATA		0x02
+
+/* The PIT channel value ports.  You can write to and read from them.
+   Do not mess with timer 0 or 1.  */
+#define PIT_COUNTER_0		0x40
+#define PIT_COUNTER_1		0x41
+#define PIT_COUNTER_2		0x42
+
+/* The frequency of the PIT clock.  */
+#define PIT_FREQUENCY		0x1234dd
+
+/* The PIT control port.  You can only write to it.  Do not mess with
+   timer 0 or 1.  */
+#define PIT_CTRL		0x43
+#define PIT_CTRL_SELECT_MASK	0xc0
+#define PIT_CTRL_SELECT_0	0x00
+#define PIT_CTRL_SELECT_1	0x40
+#define PIT_CTRL_SELECT_2	0x80
+
+/* Read and load control.  */
+#define PIT_CTRL_READLOAD_MASK	0x30
+#define PIT_CTRL_COUNTER_LATCH	0x00	/* Hold timer value until read.  */
+#define PIT_CTRL_READLOAD_LSB	0x10	/* Read/load the LSB.  */
+#define PIT_CTRL_READLOAD_MSB	0x20	/* Read/load the MSB.  */
+#define PIT_CTRL_READLOAD_WORD	0x30	/* Read/load the LSB then the MSB.  */
+
+/* Mode control.  */
+#define PIT_CTRL_MODE_MASK	0x0e
+
+/* Interrupt on terminal count.  Setting the mode sets output to low.
+   When counter is set and terminated, output is set to high.  */
+#define PIT_CTRL_INTR_ON_TERM	0x00
+
+/* Programmable one-shot.  When loading counter, output is set to
+   high.  When counter terminated, output is set to low.  Can be
+   triggered again from that point on by setting the gate pin to
+   high.  */
+#define PIT_CTRL_PROGR_ONE_SHOT	0x02
+
+/* Rate generator.  Output is low for one period of the counter, and
+   high for the other.  */
+#define PIT_CTRL_RATE_GEN	0x04
+
+/* Square wave generator.  Output is low for one half of the period,
+   and high for the other half.  */
+#define PIT_CTRL_SQUAREWAVE_GEN	0x06
+
+/* Software triggered strobe.  Setting the mode sets output to high.
+   When counter is set and terminated, output is set to low.  */
+#define PIT_CTRL_SOFTSTROBE	0x08
+
+/* Hardware triggered strobe.  Like software triggered strobe, but
+   only starts the counter when the gate pin is set to high.  */
+#define PIT_CTRL_HARDSTROBE	0x0a
+
+/* Count mode.  */
+#define PIT_CTRL_COUNT_MASK	0x01
+#define PIT_CTRL_COUNT_BINARY	0x00	/* 16-bit binary counter.  */
+#define PIT_CTRL_COUNT_BCD	0x01	/* 4-decade BCD counter.  */
+
+#define T_REST			((short) 0)
+#define T_FINE			((short) -1)
+
+struct note
+{
+  short pitch;
+  short duration;
+};
+
+static void
+beep_off (void)
+{
+  unsigned char status;
+
+  status =3D inb (SPEAKER);
+  outb (SPEAKER, status & ~(SPEAKER_TMR2 | SPEAKER_DATA));
+}
+
+static void
+beep_on (short pitch)
+{
+  unsigned char status;
+  unsigned int counter;
+
+  if (pitch < 20)
+    pitch =3D 20;
+  else if (pitch > 20000)
+    pitch =3D 20000;
+
+  counter =3D PIT_FREQUENCY / pitch;
+
+  /* Program timer 2.  */
+  outb (PIT_CTRL, PIT_CTRL_SELECT_2 | PIT_CTRL_READLOAD_WORD
+	| PIT_CTRL_SQUAREWAVE_GEN | PIT_CTRL_COUNT_BINARY);
+  outb (PIT_COUNTER_2, counter & 0xff);		/* LSB */
+  outb (PIT_COUNTER_2, (counter >> 8) & 0xff);	/* MSB */
+
+  /* Start speaker.  */
+  status =3D inb (SPEAKER) | SPEAKER_TMR2 | SPEAKER_DATA;
+  outb (SPEAKER, status);
+
+}
+
+static grub_err_t
+grub_cmd_play (struct grub_arg_list *state __attribute__ ((unused)),
+	       int argc, char **args)
+{
+  grub_file_t file;
+  struct note buf;
+  int tempo;
+  unsigned int to;
+
+  if (argc !=3D 1)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "file name required");
+
+  file =3D grub_file_open (args[0]);
+  if (! file)
+    return grub_error (GRUB_ERR_FILE_NOT_FOUND, "file not found");
+
+  if (grub_file_read (file, (void *) &tempo, sizeof(tempo)) !=3D sizeof(te=
mpo))
+    return grub_error (GRUB_ERR_FILE_READ_ERROR,
+                       "file doesn't even contains a full tempo record");
+
+  grub_dprintf ("play","tempo =3D %d\n", tempo);
+
+  while (grub_file_read (file, (void *) &buf,
+                         sizeof (struct note)) =3D=3D sizeof (struct note)
+         && buf.pitch !=3D T_FINE && grub_checkkey () < 0)
+    {
+     =20
+      grub_dprintf ("play","pitch =3D %d, duration =3D %d\n", buf.pitch,
+                    buf.duration);
+
+      switch (buf.pitch)
+        {
+          case T_REST:
+            beep_off ();
+            break;
+
+          default:
+            beep_on (buf.pitch);
+            break;
+        }
+
+      to =3D grub_get_rtc () + 120 * buf.duration / tempo;
+      while (((unsigned int) grub_get_rtc () <=3D to) && (grub_checkkey ()=
 < 0))
+        ;
+
+    }
+
+  beep_off ();
+
+  grub_file_close (file);
+
+  while (grub_checkkey () > 0)
+    grub_getkey ();
+
+  return 0;
+}
+
+=0C
+GRUB_MOD_INIT(play)
+{
+  (void)mod;			/* To stop warning. */
+  grub_register_command ("play", grub_cmd_play, GRUB_COMMAND_FLAG_BOTH,
+			 "play FILE", "Play a tune", 0);
+}
+
+GRUB_MOD_FINI(play)
+{
+  grub_unregister_command ("play");
+}
Index: conf/i386-pc.rmk
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /cvsroot/grub/grub2/conf/i386-pc.rmk,v
retrieving revision 1.55
diff -u -p -r1.55 i386-pc.rmk
--- conf/i386-pc.rmk	18 Nov 2005 14:56:55 -0000	1.55
+++ conf/i386-pc.rmk	29 Nov 2005 22:03:58 -0000
@@ -114,7 +114,7 @@ grub_install_SOURCES =3D util/i386/pc/grub
 # Modules.
 pkgdata_MODULES =3D _chain.mod _linux.mod linux.mod normal.mod vga.mod	\
 	_multiboot.mod chain.mod multiboot.mod reboot.mod halt.mod	\
-	vbe.mod vesafb.mod vbetest.mod vbeinfo.mod
+	vbe.mod vesafb.mod vbetest.mod vbeinfo.mod play.mod
=20
 # For _chain.mod.
 _chain_mod_SOURCES =3D loader/i386/pc/chainloader.c
@@ -195,5 +195,10 @@ vbeinfo_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
 vbetest_mod_SOURCES =3D commands/i386/pc/vbetest.c
 vbetest_mod_CFLAGS =3D $(COMMON_CFLAGS)
 vbetest_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
+# For play.mod.
+play_mod_SOURCES =3D commands/i386/pc/play.c
+play_mod_CFLAGS =3D $(COMMON_CFLAGS)
+play_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=20
 include $(srcdir)/conf/common.mk

--MP_bwk9x/C4XgvvBlj.zlVWsLF--

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



