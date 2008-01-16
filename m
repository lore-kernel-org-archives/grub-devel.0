Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JF3V4-0005ma-3L
	for mharc-grub-devel@gnu.org; Wed, 16 Jan 2008 03:19:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JF3V2-0005mV-Ez
	for grub-devel@gnu.org; Wed, 16 Jan 2008 03:19:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JF3V1-0005mG-Ms
	for grub-devel@gnu.org; Wed, 16 Jan 2008 03:19:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JF3V1-0005mC-HY
	for grub-devel@gnu.org; Wed, 16 Jan 2008 03:19:51 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JF3V0-0002M1-VQ
	for grub-devel@gnu.org; Wed, 16 Jan 2008 03:19:51 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <proski@gnu.org>) id 1JF3V0-0005vT-Et
	for grub-devel@gnu.org; Wed, 16 Jan 2008 03:19:50 -0500
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 16 Jan 2008 03:19:50 -0500
Received: from pool-96-227-27-99.phlapa.east.verizon.net
	(pool-96-227-27-99.phlapa.east.verizon.net [96.227.27.99]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 16 Jan 2008
	03:19:49 -0500
Message-ID: <20080116031949.qvrrwl9868o4cwsc@webmail.spamcop.net>
Date: Wed, 16 Jan 2008 03:19:49 -0500
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: [PATCH] Running GRUB under qemu on PowerPC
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
X-List-Received-Date: Wed, 16 Jan 2008 08:19:52 -0000

Hello!

I'm very close to being able to run GRUB2 on an emulated PowerPC =20
machine.  I haven't tried cross compiling.  I compile GRUB on a =20
PowerPC system and run it there under qemu.  This saves time, as it =20
allows to avoid lengthy reboots.

Only the latest qemu 0.9.1 appears to be working with bootable CD-ROMs =20
for PowerPC.  The new qemu is not even in Fedora 8, so I had to =20
compile and install it locally.

A patch needs to be applied to the GRUB sources.  First of all, the =20
firmware used in qemu (Open Hack'Ware) doesn't have an interpreter.  =20
It knows how to interpret some commands, but not "output-device =20
output", which means that GRUB_IEEE1275_FLAG_BROKEN_OUTPUT has to be =20
set.

Also, setting colors doesn't work (i.e. the boot stops).  I introduced =20
a separate flag to suppress color settings.

Here's how to make a bootable image.  Start in an empty directory.  =20
Make a subdirectory called "cdtree" with the "boot" subdirectory in =20
it.  Copy kernel.elf from the GRUB directory to cdtree/boot.  =20
Optionally, copy other files there.  Create a file hfs.map in the =20
current directory.  Here's its contents:

# EXTN          XLate   CREATOR   TYPE     Comment
kernel.elf      Raw     'UNIX'    'tbxi'   "bootstrap"
.cfg            Raw     'UNIX'    'conf'   "bootstrap"

To create the HFS/ISO image, run

genisoimage -hfs -part -map hfs.map -no-desktop -r -J \
  -o bootcd.iso -hfs-bless cdtree/boot cdtree

The compressed image is available at
http://red-bean.com/proski/grub/bootcd.iso.bz2

To run it under qemu (PowerPC is not required!), run:

qemu-system-ppc -cdrom bootcd.iso -boot d

Please note that the "-hfs-bless" switch is extremely finicky and =20
tends to fail silently if there is any extra slash or something like =20
that.  I could not find a way to bless the root directory with =20
genisoimage.  That's why "boot" is used.

The unresolved problem is that the "/memory/available" property is not =20
available.  I get the "grub rescue" prompt, but all commands fail with =20
"out of memory".

ChangeLog:

         * include/grub/ieee1275/ieee1275.h: Introduce a flag for
         broken color support, needed for Open Hack'Ware.
         * kern/powerpc/ieee1275/cmain.c (grub_ieee1275_find_options):
         Recognize Open Hack'Ware.
         * term/ieee1275/ofconsole.c (grub_ofconsole_init): Skip color
         initialization for Open Hack'Ware.

diff --git a/include/grub/ieee1275/ieee1275.h =20
b/include/grub/ieee1275/ieee1275.h
index 57285d8..ddfe1b1 100644
--- a/include/grub/ieee1275/ieee1275.h
+++ b/include/grub/ieee1275/ieee1275.h
@@ -82,6 +82,9 @@ enum grub_ieee1275_flag

    /* CodeGen firmware does not correctly implement "output-device output" =
*/
    GRUB_IEEE1275_FLAG_BROKEN_OUTPUT,
+
+  /* Open Hack'Ware stops while trying to set colors */
+  GRUB_IEEE1275_FLAG_BROKEN_COLORS,
  };

  extern int EXPORT_FUNC(grub_ieee1275_test_flag) (enum =20
grub_ieee1275_flag flag);
diff --git a/kern/powerpc/ieee1275/cmain.c b/kern/powerpc/ieee1275/cmain.c
index f560a03..c34c934 100644
--- a/kern/powerpc/ieee1275/cmain.c
+++ b/kern/powerpc/ieee1275/cmain.c
@@ -50,6 +50,7 @@ grub_ieee1275_find_options (void)
  {
    grub_ieee1275_phandle_t options;
    grub_ieee1275_phandle_t openprom;
+  grub_ieee1275_phandle_t bootrom;
    int rc;
    int realmode =3D 0;
    char tmp[32];
@@ -100,6 +101,16 @@ grub_ieee1275_find_options (void)
  =09    }
  =09}
      }
+
+  if (! grub_ieee1275_finddevice ("/rom/boot-rom", &bootrom)) {
+    rc =3D grub_ieee1275_get_property (bootrom, "model",
+=09=09=09=09     tmp, sizeof (tmp), 0);
+#define OHW "PPC Open Hack'Ware"
+    if (rc >=3D 0 && !grub_strncmp (tmp, OHW, sizeof (OHW) - 1)) {
+      grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_BROKEN_OUTPUT);
+      grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_BROKEN_COLORS);
+    }
+  }
  }

  void cmain (uint32_t r3, uint32_t r4, uint32_t r5);
diff --git a/term/ieee1275/ofconsole.c b/term/ieee1275/ofconsole.c
index 845f198..9246319 100644
--- a/term/ieee1275/ofconsole.c
+++ b/term/ieee1275/ofconsole.c
@@ -338,12 +338,14 @@ grub_ofconsole_init (void)
    stdin_ihandle =3D grub_ieee1275_decode_int_4 (data);

    /* Initialize colors.  */
-  for (col =3D 0; col < 7; col++)
-    grub_ieee1275_set_color (stdout_ihandle, col, colors[col].red,
-=09=09=09     colors[col].green, colors[col].blue);
-
-  /* Set the right fg and bg colors.  */
-  grub_ofconsole_setcolorstate (GRUB_TERM_COLOR_NORMAL);
+  if (! grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_BROKEN_COLORS)) {
+    for (col =3D 0; col < 7; col++)
+      grub_ieee1275_set_color (stdout_ihandle, col, colors[col].red,
+=09=09=09       colors[col].green, colors[col].blue);
+
+    /* Set the right fg and bg colors.  */
+    grub_ofconsole_setcolorstate (GRUB_TERM_COLOR_NORMAL);
+  }

    return 0;
  }

--=20
Regards,
Pavel Roskin


