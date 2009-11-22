Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NCHR7-0000zm-Cg
	for mharc-grub-devel@gnu.org; Sun, 22 Nov 2009 13:45:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NCHR6-0000z4-6y
	for grub-devel@gnu.org; Sun, 22 Nov 2009 13:45:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NCHR1-0000xn-TN
	for grub-devel@gnu.org; Sun, 22 Nov 2009 13:45:23 -0500
Received: from [199.232.76.173] (port=41493 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NCHR1-0000xk-MN
	for grub-devel@gnu.org; Sun, 22 Nov 2009 13:45:19 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:35821
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NCHR0-0003XI-Bk
	for grub-devel@gnu.org; Sun, 22 Nov 2009 13:45:19 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id 19F9C288FBA1E
	for <grub-devel@gnu.org>; Sun, 22 Nov 2009 19:45:17 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 9478FE169C; Sun, 22 Nov 2009 18:45:19 +0000 (GMT)
Date: Sun, 22 Nov 2009 18:45:19 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091122184519.GA14931@pina.cat>
References: <20091121212712.GA25254@pina.cat> <20091121220054.GA29354@thorin>
	<20091121221410.GA26442@pina.cat> <20091121230904.GA29740@thorin>
	<20091122124632.GA30899@pina.cat> <20091122170715.GC11942@pina.cat>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="h31gzZEtNLTqOjlF"
Content-Disposition: inline
In-Reply-To: <20091122170715.GC11942@pina.cat>
User-Agent: Mutt/1.5.20 (2009-06-14)
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: merging of gettext branch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 22 Nov 2009 18:45:24 -0000


--h31gzZEtNLTqOjlF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline


Hi,

On Nov/22/2009, Carles Pina i Estany wrote:
> 
> Hi,
> 
> On Nov/22/2009, Carles Pina i Estany wrote:
> > 
> > Hello,
> > 
> > Briefly: applied the suggested changes, and new patch attached. Don't
> > hesitate to say anything back (I know that you don't :-) ). Later I will
> > spend some time with it again.
> 
> I send attached gettext09.patch. It's the same than before but not using
> a temporary variable that I used for some debugging.

same with gettext command registered so test the gettext module.
The only syntax is gettext "string to be translated". So, right now,
without domains, -h, -s, etc. like the standard gettext command. I don't
think that it's needed but I can implement if we decide that it's
needed.

-- 
Carles Pina i Estany
	http://pinux.info

--h31gzZEtNLTqOjlF
Content-Type: text/x-diff; charset=iso-8859-1
Content-Disposition: attachment; filename="gettext11.patch"
Content-Transfer-Encoding: quoted-printable

=3D=3D=3D added file 'ChangeLog.gettext'
--- ChangeLog.gettext	1970-01-01 00:00:00 +0000
+++ ChangeLog.gettext	2009-11-22 12:40:27 +0000
@@ -0,0 +1,18 @@
+YYYY-MM-DD  Carles Pina i Estany <carles@pina.cat>
+
+	* conf/common.rmk: Add grub-gettext_lib target and updates
+	  lib_DATA and CLEANFILES. Adds gettext.mod SOURCES, CFLAGS,
+	  LDFLAGS.
+	* gettext/gettext.c: New file. (Reads mo files).
+	* include/grub/file.h (grub_file_pread): New prototype.
+	* include/grub/i18n.h (_): New prototype.
+	* include/grub/misc.h (grub_gettext_dummy, grub_gettext): New=20
+	  prototypes.
+	* kern/misc.c (grub_gettext_dummy): New function.
+	* menu/menu_text.c: Include <grub/i18n.h>.
+	* menu/menu_text.c (print_timeout): Gettexttize string.
+	* menu/menu_text.c (print_message): Gettexttize string.
+	* po/POTFILES: Add `normal/menu_text.c'.
+	* po/ca.po: Add new translations.
+	* util/grub.d/00_header.in: Define locale_dir and lang. insmod=20
+	  gettext module and defines locale_dir and lang in grub.cfg.

=3D=3D=3D modified file 'conf/common.rmk'
--- conf/common.rmk	2009-11-18 23:05:59 +0000
+++ conf/common.rmk	2009-11-22 12:02:01 +0000
@@ -163,6 +163,12 @@
 lib_SCRIPTS +=3D update-grub_lib
 CLEANFILES +=3D update-grub_lib
=20
+grub-gettext_lib: util/grub-gettext_lib.in config.status
+	./config.status --file=3D$@:$<
+	chmod +x $@
+lib_DATA +=3D grub-gettext_lib
+CLEANFILES +=3D grub-gettext_lib
+
 %: util/grub.d/%.in config.status
 	./config.status --file=3D$@:$<
 	chmod +x $@
@@ -610,6 +616,12 @@
 bufio_mod_CFLAGS =3D $(COMMON_CFLAGS)
 bufio_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
=20
+# For gettext.mod.
+pkglib_MODULES +=3D gettext.mod
+gettext_mod_SOURCES =3D gettext/gettext.c
+gettext_mod_CFLAGS =3D $(COMMON_CFLAGS)
+gettext_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
+
 # Misc.
 pkglib_MODULES +=3D xnu_uuid.mod
=20

=3D=3D=3D added directory 'gettext'
=3D=3D=3D added file 'gettext/gettext.c'
--- gettext/gettext.c	1970-01-01 00:00:00 +0000
+++ gettext/gettext.c	2009-11-22 18:31:38 +0000
@@ -0,0 +1,310 @@
+/* gettext.c - gettext module */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2009 Free Software Foundation, Inc.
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
+#include <grub/types.h>
+#include <grub/misc.h>
+#include <grub/mm.h>
+#include <grub/err.h>
+#include <grub/dl.h>
+#include <grub/normal.h>
+#include <grub/file.h>
+#include <grub/kernel.h>
+#include <grub/gzio.h>
+
+/*=20
+   .mo file information from:=20
+   http://www.gnu.org/software/autoconf/manual/gettext/MO-Files.html .
+*/
+
+
+static grub_file_t fd_mo;
+
+static int grub_gettext_offsetoriginal;
+static int grub_gettext_max;
+
+static const char *(*grub_gettext_original) (const char *s);
+
+#define GETTEXT_MAGIC_NUMBER 		0
+#define GETTEXT_FILE_FORMAT		4
+#define GETTEXT_NUMBER_OF_STRINGS 	8
+#define GETTEXT_OFFSET_ORIGINAL 	12
+#define GETTEXT_OFFSET_TRANSLATION 	16
+
+#define MO_MAGIC_NUMBER 		0x950412de
+
+static grub_ssize_t
+grub_gettext_pread (grub_file_t file, void *buf, grub_size_t len,
+		    grub_off_t offset)
+{
+  if (grub_file_seek (file, offset) =3D=3D (grub_off_t) - 1)
+    {
+      return -1;
+    }
+  return grub_file_read (file, buf, len);
+}
+
+static grub_uint32_t
+grub_gettext_get_info (int offset)
+{
+  grub_uint32_t value;
+
+  grub_gettext_pread (fd_mo, (char *) &value, 4, offset);
+
+  value =3D grub_cpu_to_le32 (value);
+  return value;
+}
+
+static void
+grub_gettext_getstring_from_offset (grub_uint32_t offset,
+				    grub_uint32_t length, char *translation)
+{
+  grub_gettext_pread (fd_mo, translation, length, offset);
+  translation[length] =3D '\0';
+}
+
+static char *
+grub_gettext_gettranslation_from_position (int position)
+{
+  int offsettranslation;
+  int internal_position;
+  grub_uint32_t length, offset;
+  char *translation;
+
+  offsettranslation =3D grub_gettext_get_info (GETTEXT_OFFSET_TRANSLATIO=
N);
+
+  internal_position =3D offsettranslation + position * 8;
+
+  grub_gettext_pread (fd_mo, (char *) &length, 4, internal_position);
+  length =3D grub_cpu_to_le32 (length);
+
+  grub_gettext_pread (fd_mo, (char *) &offset, 4, internal_position + 4)=
;
+  offset =3D grub_cpu_to_le32 (offset);
+
+  translation =3D grub_malloc (length + 1);
+  grub_gettext_getstring_from_offset (offset, length, translation);
+
+  return translation;
+}
+
+static char *
+grub_gettext_getstring_from_position (int position)
+{
+  int internal_position;
+  int length, offset;
+  char *original;
+
+  /* Get position for string i.  */
+  internal_position =3D grub_gettext_offsetoriginal + (position * 8);
+
+  /* Get the length of the string i.  */
+  grub_gettext_pread (fd_mo, (char *) &length, 4, internal_position);
+
+  /* Get the offset of the string i.  */
+  grub_gettext_pread (fd_mo, (char *) &offset, 4, internal_position + 4)=
;
+
+  /* Get the string i.  */
+  original =3D grub_malloc (length + 1);
+  grub_gettext_getstring_from_offset (offset, length, original);
+
+  return original;
+}
+
+static const char *
+grub_gettext_translate (const char *orig)
+{
+  char *current_string;
+  char *ret;
+
+  int min, max, current;
+
+  if (fd_mo =3D=3D 0)
+    return orig;
+
+  min =3D 0;
+  max =3D grub_gettext_max;
+
+  current =3D (max + min) / 2;
+
+  while (current !=3D min && current !=3D max)
+    {
+      current_string =3D grub_gettext_getstring_from_position (current);
+
+      /* Search by bisection.  */
+      if (grub_strcmp (current_string, orig) < 0)
+	{
+	  grub_free (current_string);
+	  min =3D current;
+	}
+      else if (grub_strcmp (current_string, orig) > 0)
+	{
+	  grub_free (current_string);
+	  max =3D current;
+	}
+      else if (grub_strcmp (current_string, orig) =3D=3D 0)
+	{
+	  grub_free (current_string);
+	  return grub_gettext_gettranslation_from_position (current);
+	}
+      current =3D (max + min) / 2;
+    }
+
+  ret =3D grub_malloc (grub_strlen (orig) + 1);
+  grub_strcpy (ret, orig);
+  return ret;
+}
+
+/* This is similar to grub_gzfile_open. */
+static grub_file_t
+grub_mofile_open (const char *filename)
+{
+  int unsigned magic;
+  int version;
+
+  /* Using fd_mo and not another variable because
+     it's needed for grub_gettext_get_info.  */
+
+  fd_mo =3D grub_gzfile_open (filename, 1);
+  grub_errno =3D GRUB_ERR_NONE;
+
+  if (!fd_mo)
+    {
+      grub_dprintf ("gettext", "Cannot read %s\n", filename);
+      return 0;
+    }
+
+  magic =3D grub_gettext_get_info (GETTEXT_MAGIC_NUMBER);
+
+  if (magic !=3D MO_MAGIC_NUMBER)
+    {
+      grub_error (GRUB_ERR_BAD_FILE_TYPE, "mo: invalid mo file: %s",
+		  filename);
+      grub_file_close (fd_mo);
+      fd_mo =3D 0;
+      return 0;
+    }
+
+  version =3D grub_gettext_get_info (GETTEXT_FILE_FORMAT);
+
+  if (version !=3D 0)
+    {
+      grub_error (GRUB_ERR_BAD_FILE_TYPE,
+		  "mo: invalid mo version in file: %s\n", filename);
+      fd_mo =3D 0;
+      return 0;
+    }
+
+  return fd_mo;
+}
+
+static void
+grub_gettext_init_ext (const char *lang)
+{
+  char *mo_file;
+  char *locale_dir;
+
+  locale_dir =3D grub_env_get ("locale_dir");
+  if (locale_dir =3D=3D NULL)
+    {
+      grub_printf ("locale_dir variable is not setted up.");
+      return;
+    }
+
+  fd_mo =3D NULL;
+
+  /* mo_file e.g.: /boot/grub/locale/ca.mo   */
+
+  mo_file =3D
+    grub_malloc (grub_strlen (locale_dir) + grub_strlen ("/") +
+		 grub_strlen (lang) + grub_strlen (".mo") + 1);
+
+  /* Warning: if changing some paths in the below line, change the grub_=
malloc
+     contents below.  */
+
+  grub_sprintf (mo_file, "%s/%s.mo", locale_dir, lang);
+
+  fd_mo =3D grub_mofile_open (mo_file);
+
+  /* Will try adding .gz as well.  */
+  if (fd_mo =3D=3D NULL)
+    {
+      grub_sprintf (mo_file, "%s.gz", mo_file);
+      fd_mo =3D grub_mofile_open (mo_file);
+    }
+
+  if (fd_mo)
+    {
+      grub_gettext_offsetoriginal =3D
+	grub_gettext_get_info (GETTEXT_OFFSET_ORIGINAL);
+      grub_gettext_max =3D grub_gettext_get_info (GETTEXT_NUMBER_OF_STRI=
NGS);
+
+      grub_gettext_original =3D grub_gettext;
+      grub_gettext =3D grub_gettext_translate;
+    }
+}
+
+static char *
+grub_gettext_env_write_lang (struct grub_env_var *var
+			     __attribute__ ((unused)), const char *val)
+{
+  grub_gettext_init_ext (val);
+
+  return grub_strdup (val);
+}
+
+static grub_err_t
+grub_cmd_translate (grub_command_t cmd __attribute__ ((unused)),
+		    int argc, char **args)
+{
+  if (argc !=3D 1)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "text to translate require=
d");
+
+  const char *translation;
+  translation =3D grub_gettext_translate (args[0]);
+  grub_printf ("%s\n", translation);
+  return 0;
+}
+
+GRUB_MOD_INIT (gettext)
+{
+  (void) mod;			/* To stop warning.  */
+
+  const char *lang;
+
+  lang =3D grub_env_get ("lang");
+
+  grub_gettext_init_ext (lang);
+
+  grub_register_command_p1 ("gettext", grub_cmd_translate,
+			    "gettext STRING",
+			    "Translates the string with the current settings.");
+
+  /* Reload .mo file information if lang changes.  */
+  grub_register_variable_hook ("lang", NULL, grub_gettext_env_write_lang=
);
+
+  /* Preserve hooks after context changes.  */
+  grub_env_export ("lang");
+}
+
+GRUB_MOD_FINI (gettext)
+{
+  if (fd_mo !=3D 0)
+    grub_file_close (fd_mo);
+
+  grub_gettext =3D grub_gettext_original;
+}

=3D=3D=3D modified file 'include/grub/i18n.h'
--- include/grub/i18n.h	2009-11-17 09:52:08 +0000
+++ include/grub/i18n.h	2009-11-21 23:52:17 +0000
@@ -24,7 +24,7 @@
 # include <libintl.h>
 # define _(str) gettext(str)
 #else
-# define _(str) str
+# define _(str) grub_gettext(str)
 #endif
=20
 #endif /* GRUB_I18N_H */

=3D=3D=3D modified file 'include/grub/misc.h'
--- include/grub/misc.h	2009-10-28 22:55:27 +0000
+++ include/grub/misc.h	2009-11-22 12:34:50 +0000
@@ -1,7 +1,7 @@
 /* misc.h - prototypes for misc functions */
 /*
  *  GRUB  --  GRand Unified Bootloader
- *  Copyright (C) 2002,2003,2005,2006,2007,2008,2009,2008  Free Software=
 Foundation, Inc.
+ *  Copyright (C) 2002,2003,2005,2006,2007,2008,2009,2008,2009  Free Sof=
tware Foundation, Inc.
  *
  *  GRUB is free software: you can redistribute it and/or modify
  *  it under the terms of the GNU General Public License as published by
@@ -191,6 +191,9 @@
 grub_uint64_t EXPORT_FUNC(grub_divmod64) (grub_uint64_t n,
 					  grub_uint32_t d, grub_uint32_t *r);
=20
+const char *EXPORT_FUNC(grub_gettext_dummy) (const char *s);
+extern const char *(*EXPORT_VAR(grub_gettext)) (const char *s);
+
 #ifdef NEED_ENABLE_EXECUTE_STACK
 void EXPORT_FUNC(__enable_execute_stack) (void *addr);
 #endif

=3D=3D=3D modified file 'kern/misc.c'
--- kern/misc.c	2009-11-01 23:03:09 +0000
+++ kern/misc.c	2009-11-22 18:32:38 +0000
@@ -30,6 +30,8 @@
   return (grub_isspace (c) || c =3D=3D ',' || c =3D=3D ';' || c =3D=3D '=
|' || c =3D=3D '&');
 }
=20
+const char* (*grub_gettext) (const char *s) =3D grub_gettext_dummy;
+
 void *
 grub_memmove (void *dest, const void *src, grub_size_t n)
 {
@@ -984,6 +986,13 @@
   return p - dest;
 }
=20
+/* grub_gettext_dummy is not translating anything.  */
+const char *
+grub_gettext_dummy (const char *s)
+{
+  return s;
+}
+
 /* Abort GRUB. This function does not return.  */
 void
 grub_abort (void)

=3D=3D=3D modified file 'normal/menu_text.c'
--- normal/menu_text.c	2009-05-02 19:49:34 +0000
+++ normal/menu_text.c	2009-11-22 17:48:22 +0000
@@ -25,6 +25,7 @@
 #include <grub/time.h>
 #include <grub/env.h>
 #include <grub/menu_viewer.h>
+#include <grub/i18n.h>
=20
 /* Time to delay after displaying an error message about a default/fallb=
ack
    entry failing to boot.  */
@@ -93,8 +94,8 @@
     }
   else
     {
-      grub_printf ("\n\
-      Use the %C and %C keys to select which entry is highlighted.\n",
+      grub_printf (_("\n\
+      Use the %C and %C keys to select which entry is highlighted.\n"),
 		   (grub_uint32_t) GRUB_TERM_DISP_UP, (grub_uint32_t) GRUB_TERM_DISP_D=
OWN);
       grub_printf ("\
       Press enter to boot the selected OS, \'e\' to edit the\n\
@@ -266,7 +267,7 @@
 {
   /* NOTE: Do not remove the trailing space characters.
      They are required to clear the line.  */
-  char *msg =3D "   The highlighted entry will be booted automatically i=
n %ds.    ";
+  const char *msg =3D _("   The highlighted entry will be booted automat=
ically in %ds.    ");
   char *msg_end =3D grub_strchr (msg, '%');
=20
   grub_gotoxy (second_stage ? (msg_end - msg) : 0, GRUB_TERM_HEIGHT - 3)=
;

=3D=3D=3D modified file 'po/POTFILES'
--- po/POTFILES	2009-11-18 23:20:22 +0000
+++ po/POTFILES	2009-11-22 11:45:38 +0000
@@ -10,3 +10,5 @@
 util/mkisofs/rock.c
 util/mkisofs/tree.c
 util/mkisofs/write.c
+
+normal/menu_text.c

=3D=3D=3D modified file 'po/ca.po'
--- po/ca.po	2009-11-18 23:20:22 +0000
+++ po/ca.po	2009-11-22 18:40:53 +0000
@@ -6,7 +6,7 @@
 msgstr ""
 "Project-Id-Version: GNU GRUB\n"
 "Report-Msgid-Bugs-To: \n"
-"POT-Creation-Date: 2009-11-19 00:16+0100\n"
+"POT-Creation-Date: 2009-11-22 11:45+0000\n"
 "PO-Revision-Date: 2009-11-17 12:26+0100\n"
 "Last-Translator: Robert Millan <rmh.grub@aybabtu.com>\n"
 "Language-Team: None <no-team-yet@li.org>\n"
@@ -882,6 +882,20 @@
 msgid "Path table size(bytes): %d\n"
 msgstr ""
=20
+#: normal/menu_text.c:97
+#, c-format
+msgid ""
+"\n"
+"      Use the %C and %C keys to select which entry is highlighted.\n"
+msgstr ""
+"\n"
+"      Utilitzeu les tecles %C i %C per a seleccionar l'entrada ressalta=
da.\n"
+
+#: normal/menu_text.c:270
+#, c-format
+msgid "   The highlighted entry will be booted automatically in %ds.    =
"
+msgstr "   L' entrada seleccionada arrencar=C3=A0 autom=C3=A0ticament en=
 %ds.      "
+
 #: util/grub.d/10_kfreebsd.in:40
 msgid "%s, with kFreeBSD %s"
 msgstr ""

=3D=3D=3D modified file 'util/grub.d/00_header.in'
--- util/grub.d/00_header.in	2009-08-25 19:42:56 +0000
+++ util/grub.d/00_header.in	2009-11-21 23:53:44 +0000
@@ -22,6 +22,8 @@
 exec_prefix=3D@exec_prefix@
 libdir=3D@libdir@
 grub_prefix=3D`echo /boot/grub | sed ${transform}`
+locale_dir=3D`echo /boot/grub/locale | sed ${transform}`
+grub_lang=3D`echo $LANG | cut -d _ -f 1`
=20
 . ${libdir}/grub/grub-mkconfig_lib
=20
@@ -100,6 +102,15 @@
   ;;
 esac
=20
+# Gettext variables and module
+if [ "x${LANG}" !=3D "xC" ] ; then
+  cat << EOF
+set locale_dir=3D${locale_dir}
+set lang=3D${grub_lang}
+insmod gettext=20
+EOF
+fi
+
 if [ "x${GRUB_HIDDEN_TIMEOUT}" !=3D "x" ] ; then
   if [ "x${GRUB_HIDDEN_TIMEOUT_QUIET}" =3D "xtrue" ] ; then=20
     verbose=3D


--h31gzZEtNLTqOjlF--


