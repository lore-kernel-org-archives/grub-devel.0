Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZiP7-00052h-Tv
	for mharc-grub-devel@gnu.org; Sun, 31 Aug 2008 04:35:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZiP5-00050a-Cu
	for grub-devel@gnu.org; Sun, 31 Aug 2008 04:35:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZiP4-0004zv-K9
	for grub-devel@gnu.org; Sun, 31 Aug 2008 04:35:22 -0400
Received: from [199.232.76.173] (port=58922 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZiP4-0004zn-7s
	for grub-devel@gnu.org; Sun, 31 Aug 2008 04:35:22 -0400
Received: from gateway16.websitewelcome.com ([70.85.130.5]:49691)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1KZiP3-0007ni-Gr
	for grub-devel@gnu.org; Sun, 31 Aug 2008 04:35:22 -0400
Received: (qmail 4102 invoked from network); 31 Aug 2008 06:56:56 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway16.websitewelcome.com with SMTP; 31 Aug 2008 06:56:56 -0000
Received: from c-67-185-142-228.hsd1.wa.comcast.net ([67.185.142.228]:57277
	helo=gamma.lan)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>) id 1KZgjk-0005A8-4C
	for grub-devel@gnu.org; Sun, 31 Aug 2008 01:48:36 -0500
Date: Sat, 30 Aug 2008 23:48:35 -0700
From: Colin D Bennett <colin@gibibit.com>
To: grub-devel@gnu.org
Message-ID: <20080830234835.391327e7@gamma.lan>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.12.11; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/EPxKf2HGG/=7Q8XFPF+dmH7";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: [PATCH] GSoC #03 Menu viewer interface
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
X-List-Received-Date: Sun, 31 Aug 2008 08:35:24 -0000

--Sig_/EPxKf2HGG/=7Q8XFPF+dmH7
Content-Type: multipart/mixed; boundary="MP_/8RoDBEWjFXOU6e0p4IQefNv"

--MP_/8RoDBEWjFXOU6e0p4IQefNv
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

This patch introduces a "menu viewer" handler interface.  This will
allow the graphical menu to be used interchangeably with the terminal
based menu that normal.mod provides.

Regards,
Colin

--MP_/8RoDBEWjFXOU6e0p4IQefNv
Content-Type: text/plain; name=03_ChangeLog.txt
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment; filename=03_ChangeLog.txt

2008-08-30  Colin D Bennett <colin@gibibit.com>

	Introduced menu_viewer interface.

	* include/grub/menu.h: Added.
	* include/grub/menu_viewer.h: Added.
	* kern/menu_viewer.c: Added.

	* include/grub/normal.h (grub_menu_entry): Removed (moved to
	include/grub/menu.h).
	(grub_menu): Likewise.
	(grub_normal_terminal_menu_viewer): New variable.
	(grub_menu_run): Removed.
	(grub_menu_execute_entry): New prototype.

	* normal/main.c (grub_normal_execute): Use the menu viewer interface
	to display the menu.
	(GRUB_MODE_INIT): Register the normal.mod 'terminal' menu viewer.

	* normal/menu.c (run_menu_entry): Renamed to grub_menu_execute_entry.
	(grub_menu_execute_entry): Renamed from run_menu_entry, and made it
	global instead of static.
	(grub_menu_run): Renamed to show_menu, and made it static..
	(show_menu): Renamed from grub_menu_run.
	(grub_normal_terminal_menu_viewer): Handler struct definition for the
	menu viewer interface.
	* conf/i386-pc.rmk: Add menu_viewer .c and .h files to kernel.

--MP_/8RoDBEWjFXOU6e0p4IQefNv
Content-Type: text/x-patch; name=03_menu-viewer.patch
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment; filename=03_menu-viewer.patch

=3D=3D=3D modified file 'conf/i386-pc.rmk'
--- conf/i386-pc.rmk	2008-08-23 13:51:19 +0000
+++ conf/i386-pc.rmk	2008-08-31 05:19:44 +0000
@@ -49,11 +49,13 @@
 	kern/generic/rtc_get_time_ms.c \
 	kern/generic/millisleep.c \
 	kern/env.c \
+	kern/menu_viewer.c \
 	term/i386/pc/console.c \
 	symlist.c
 kernel_img_HEADERS =3D arg.h boot.h cache.h device.h disk.h dl.h elf.h elf=
load.h \
 	env.h err.h file.h fs.h kernel.h loader.h misc.h mm.h net.h parser.h \
 	partition.h pc_partition.h rescue.h symbol.h term.h time.h types.h \
+	menu_viewer.h \
 	machine/biosdisk.h machine/boot.h machine/console.h machine/init.h \
 	machine/memory.h machine/loader.h machine/vga.h machine/vbe.h \
 	machine/kernel.h machine/pxe.h

=3D=3D=3D added file 'include/grub/menu.h'
--- include/grub/menu.h	1970-01-01 00:00:00 +0000
+++ include/grub/menu.h	2008-08-31 05:19:44 +0000
@@ -0,0 +1,51 @@
+/* menu.h - Menu and menu entry model declarations. */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2002,2003,2005,2006,2007,2008  Free Software Foundation,=
 Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#ifndef GRUB_MENU_HEADER
+#define GRUB_MENU_HEADER 1
+
+/* The menu entry.  */
+struct grub_menu_entry
+{
+  /* The title name.  */
+  const char *title;
+
+  /* The commands associated with this menu entry.  */
+  struct grub_script *commands;
+
+  /* The sourcecode of the menu entry, used by the editor.  */
+  const char *sourcecode;
+
+  /* The next element.  */
+  struct grub_menu_entry *next;
+};
+typedef struct grub_menu_entry *grub_menu_entry_t;
+
+/* The menu.  */
+struct grub_menu
+{
+  /* The size of a menu.  */
+  int size;
+
+  /* The list of menu entries.  */
+  grub_menu_entry_t entry_list;
+};
+typedef struct grub_menu *grub_menu_t;
+
+#endif /* GRUB_MENU_HEADER */

=3D=3D=3D added file 'include/grub/menu_viewer.h'
--- include/grub/menu_viewer.h	1970-01-01 00:00:00 +0000
+++ include/grub/menu_viewer.h	2008-08-31 05:19:44 +0000
@@ -0,0 +1,43 @@
+/* menu_viewer.h - Interface to menu viewer implementations. */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2002,2003,2005,2007,2008  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#ifndef GRUB_MENU_VIEWER_HEADER
+#define GRUB_MENU_VIEWER_HEADER 1
+
+#include <grub/err.h>
+#include <grub/symbol.h>
+#include <grub/types.h>
+#include <grub/menu.h>
+
+struct grub_menu_viewer
+{
+  /* The menu viewer name.  */
+  const char *name;
+
+  grub_err_t (*show_menu) (grub_menu_t menu, int nested);
+
+  struct grub_menu_viewer *next;
+};
+typedef struct grub_menu_viewer *grub_menu_viewer_t;
+
+void EXPORT_FUNC(grub_menu_viewer_register) (grub_menu_viewer_t viewer);
+
+grub_err_t EXPORT_FUNC(grub_menu_viewer_show_menu) (grub_menu_t menu, int =
nested);
+
+#endif /* GRUB_MENU_VIEWER_HEADER */

=3D=3D=3D modified file 'include/grub/normal.h'
--- include/grub/normal.h	2008-08-30 18:59:20 +0000
+++ include/grub/normal.h	2008-08-31 05:19:44 +0000
@@ -25,6 +25,7 @@
 #include <grub/err.h>
 #include <grub/arg.h>
 #include <grub/env.h>
+#include <grub/menu.h>
=20
 /* The maximum size of a command-line.  */
 #define GRUB_MAX_CMDLINE	1600
@@ -84,34 +85,6 @@
 };
 typedef struct grub_command *grub_command_t;
=20
-/* The menu entry.  */
-struct grub_menu_entry
-{
-  /* The title name.  */
-  const char *title;
-
-    /* The commands associated with this menu entry.  */
-  struct grub_script *commands;
-
-  /* The sourcecode of the menu entry, used by the editor.  */
-  const char *sourcecode;
-
-  /* The next element.  */
-  struct grub_menu_entry *next;
-};
-typedef struct grub_menu_entry *grub_menu_entry_t;
-
-/* The menu.  */
-struct grub_menu
-{
-  /* The size of a menu.  */
-  int size;
-
-  /* The list of menu entries.  */
-  grub_menu_entry_t entry_list;
-};
-typedef struct grub_menu *grub_menu_t;
-
 /* This is used to store the names of filesystem modules for auto-loading.=
  */
 struct grub_fs_module_list
 {
@@ -123,10 +96,12 @@
 /* To exit from the normal mode.  */
 extern grub_jmp_buf grub_exit_env;
=20
+extern struct grub_menu_viewer grub_normal_terminal_menu_viewer;
+
 void grub_enter_normal_mode (const char *config);
 void grub_normal_execute (const char *config, int nested);
-void grub_menu_run (grub_menu_t menu, int nested);
 void grub_menu_entry_run (grub_menu_entry_t entry);
+void grub_menu_execute_entry(grub_menu_entry_t entry);
 void grub_cmdline_run (int nested);
 int grub_cmdline_get (const char *prompt, char cmdline[], unsigned max_len,
 		      int echo_char, int readline);

=3D=3D=3D added file 'kern/menu_viewer.c'
--- kern/menu_viewer.c	1970-01-01 00:00:00 +0000
+++ kern/menu_viewer.c	2008-08-31 05:19:44 +0000
@@ -0,0 +1,63 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2002,2003,2005,2007  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#include <grub/mm.h>
+#include <grub/misc.h>
+#include <grub/env.h>
+#include <grub/menu_viewer.h>
+#include <grub/menu.h>
+
+/* The list of menu viewers.  */
+static grub_menu_viewer_t menu_viewer_list;
+
+void
+grub_menu_viewer_register (grub_menu_viewer_t viewer)
+{
+  viewer->next =3D menu_viewer_list;
+  menu_viewer_list =3D viewer;
+}
+
+static grub_menu_viewer_t get_current_menu_viewer (void)
+{
+  const char *selected_name =3D grub_env_get ("menuviewer");
+
+  /* If none selected, pick the last registered one. */
+  if (selected_name =3D=3D 0)
+    return menu_viewer_list;
+
+  grub_menu_viewer_t cur;
+  for (cur =3D menu_viewer_list; cur; cur =3D cur->next)
+    {
+      if (grub_strcmp (cur->name, selected_name) =3D=3D 0)
+        return cur;
+    }
+
+  /* Fall back to the first entry (or null).  */
+  return menu_viewer_list;
+}
+
+grub_err_t
+grub_menu_viewer_show_menu (grub_menu_t menu, int nested)
+{
+  grub_menu_viewer_t cur =3D get_current_menu_viewer ();
+  if (!cur)=20
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "No menu viewer available.");
+
+  return cur->show_menu (menu, nested);
+}
+

=3D=3D=3D modified file 'normal/main.c'
--- normal/main.c	2008-07-29 14:07:47 +0000
+++ normal/main.c	2008-08-31 05:19:44 +0000
@@ -28,6 +28,7 @@
 #include <grub/env.h>
 #include <grub/parser.h>
 #include <grub/script.h>
+#include <grub/menu_viewer.h>
=20
 grub_jmp_buf grub_exit_env;
=20
@@ -476,7 +477,7 @@
=20
   if (menu && menu->size)
     {
-      grub_menu_run (menu, nested);
+      grub_menu_viewer_show_menu (menu, nested);
       if (nested)
 	free_menu (menu);
     }
@@ -519,6 +520,8 @@
   if (mod)
     grub_dl_ref (mod);
=20
+  grub_menu_viewer_register (&grub_normal_terminal_menu_viewer);
+
   grub_set_history (GRUB_DEFAULT_HISTORY_SIZE);
=20
   /* Register a command "normal" for the rescue mode.  */

=3D=3D=3D modified file 'normal/menu.c'
--- normal/menu.c	2008-08-20 09:07:56 +0000
+++ normal/menu.c	2008-08-31 05:19:44 +0000
@@ -24,6 +24,7 @@
 #include <grub/time.h>
 #include <grub/env.h>
 #include <grub/script.h>
+#include <grub/menu_viewer.h>
=20
 static grub_uint8_t grub_color_menu_normal;
 static grub_uint8_t grub_color_menu_highlight;
@@ -497,8 +498,8 @@
 }
=20
 /* Run a menu entry.  */
-static void
-run_menu_entry (grub_menu_entry_t entry)
+void
+grub_menu_execute_entry(grub_menu_entry_t entry)
 {
   grub_script_execute (entry->commands);
  =20
@@ -507,8 +508,8 @@
     grub_command_execute ("boot", 0);
 }
=20
-void
-grub_menu_run (grub_menu_t menu, int nested)
+static grub_err_t
+show_menu (grub_menu_t menu, int nested)
 {
   while (1)
     {
@@ -529,7 +530,7 @@
=20
       grub_printf ("  Booting \'%s\'\n\n", e->title);
  =20
-      run_menu_entry (e);
+      grub_menu_execute_entry (e);
=20
       /* Deal with a fallback entry.  */
       /* FIXME: Multiple fallback entries like GRUB Legacy.  */
@@ -542,7 +543,7 @@
 	  e =3D get_entry (menu, fallback_entry);
 	  grub_env_unset ("fallback");
 	  grub_printf ("\n  Falling back to \'%s\'\n\n", e->title);
-	  run_menu_entry (e);
+	  grub_menu_execute_entry (e);
 	}
=20
       if (grub_errno !=3D GRUB_ERR_NONE)
@@ -553,4 +554,12 @@
 	  grub_wait_after_message ();
 	}
     }
+
+  return GRUB_ERR_NONE;
 }
+
+struct grub_menu_viewer grub_normal_terminal_menu_viewer =3D
+{
+  .name =3D "terminal",
+  .show_menu =3D show_menu
+};


--MP_/8RoDBEWjFXOU6e0p4IQefNv--

--Sig_/EPxKf2HGG/=7Q8XFPF+dmH7
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAki6PsYACgkQokx8fzcGbYeLbQCfROITVVrZDZqfFZJQBg/5vDxd
WFgAoICFIboRijhVca30pNFiKtAB5Syg
=w+mM
-----END PGP SIGNATURE-----

--Sig_/EPxKf2HGG/=7Q8XFPF+dmH7--


