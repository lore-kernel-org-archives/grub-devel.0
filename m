Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dLJgO-0004yw-TO
	for mharc-grub-devel@gnu.org; Wed, 14 Jun 2017 21:34:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56980)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dLJgK-0004yV-H8
	for grub-devel@gnu.org; Wed, 14 Jun 2017 21:34:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dLJgI-0003i6-J5
	for grub-devel@gnu.org; Wed, 14 Jun 2017 21:34:44 -0400
Received: from mail-yw0-x244.google.com ([2607:f8b0:4002:c05::244]:35929)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dLJgI-0003hs-Bi
	for grub-devel@gnu.org; Wed, 14 Jun 2017 21:34:42 -0400
Received: by mail-yw0-x244.google.com with SMTP id s127so26547ywg.3
	for <grub-devel@gnu.org>; Wed, 14 Jun 2017 18:34:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=J1QZQu2A4sS62fw+jKm/tta7XHkAdBH6siIZs8PqJko=;
	b=BeM1GhBGWFTOw9fZ7v/00xsGSyGM5fuD+d/JJ/HDxGg1yAfIBKAg58hGXPcjp4AvuO
	HNHWq2ibxE7Gh44L+AYXfRmj1z5bzrfxiPRebjr4s27Ze5j+jjNQgAvvcg1/QsdwTkFK
	COyj/vbv/9FdX1K4sx7GxbCgj9uAIv3E0G3wzOtBShG7SEipetcA6413GqV77iaQjzfN
	jsPN2B+UVWoyMlt/weqpyYnEA5xaJ0brk3iCAzQRWhZq7SjyORyLIwgjs9DBYb0MzXMV
	OkcWYLsMOM27Jy+OQIe+rs/9ixNNz7XV2q0SBA0DFS48SIeBdL4OYDXinQ9UULOyX3FN
	2mnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=J1QZQu2A4sS62fw+jKm/tta7XHkAdBH6siIZs8PqJko=;
	b=MYw1u03D2IOHHUuVSwGJmgQQFTfWMKk3GHfOKI0iQej4atSQT0RUiX7vqdPwK6w16M
	uloYBlHrKHas2cezsdg1POQoJwd+4TKJ0hspYIyPsykCkMqHaT6z5AQ4jI/UnwNd8w6I
	LPCPFB/q2wx5/+3T1r/O4AhdgLcDHWpkH+4hErY5W8GOWtRdBH8cG21tM6LglMnI/hrP
	sA0eOIKLFO2kGsy2oQkzXU3Yje0f8iFg+5EMWuwoA7F7GoBsOBg9jKUknl6NWO4DPg7t
	ky0nIV1KYBW/NRlThIDmawer7HhYnz/WUrgwww13gPtBUam1DqpBcGid4HQ87t99tdAZ
	S6Pw==
X-Gm-Message-State: AKS2vOx1V1EK/c9ECg/U/DmpacCg55VRPYpU0V34zZlpY2MO7rFHMECP
	6lBA3h5+LlBNRzwQpMMxSSWd4qLtA597
X-Received: by 10.13.200.67 with SMTP id k64mr2518692ywd.12.1497490479746;
	Wed, 14 Jun 2017 18:34:39 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.129.73.86 with HTTP; Wed, 14 Jun 2017 18:34:38 -0700 (PDT)
Received: by 10.129.73.86 with HTTP; Wed, 14 Jun 2017 18:34:38 -0700 (PDT)
In-Reply-To: <20170615004245.127430-2-mjg59@google.com>
References: <20170615004245.127430-1-mjg59@google.com>
	<20170615004245.127430-2-mjg59@google.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 14 Jun 2017 18:34:38 -0700
Message-ID: <CAEaD8JP2OnTp+goQMOkw=H0ya-wKTdnbhNbGvkeoAP-htchWEA@mail.gmail.com>
Subject: Re: [PATCH 1/3] Move verifiers to the kernel
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a114e4e8e1994b90551f5acbf"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::244
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 15 Jun 2017 01:34:47 -0000

--001a114e4e8e1994b90551f5acbf
Content-Type: text/plain; charset="UTF-8"

On Jun 15, 2017 2:43 AM, "Matthew Garrett" <mjg59@google.com> wrote:

We want to be able to measure stuff right from the very beginning of
grub execution, so it makes sense for the core verifiers code to be
present in-kernel rather than having it as an external module.

This bid at odds with the need to keep kernel small. Why not just put
verifiers as the first module to load? Presumably you need to verify the
whole core in either case.

---
 grub-core/Makefile.am                              |  1 +
 grub-core/Makefile.core.def                        |  6 +---
 grub-core/kern/main.c                              |  3 ++
 .../{commands/verify_helper.c => kern/verifiers.c} | 35
+++++++++++++++++-----
 include/grub/verify.h                              | 16 +++-------
 5 files changed, 36 insertions(+), 25 deletions(-)
 rename grub-core/{commands/verify_helper.c => kern/verifiers.c} (78%)

diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am
index 104513847..ef2b66e0f 100644
--- a/grub-core/Makefile.am
+++ b/grub-core/Makefile.am
@@ -93,6 +93,7 @@ KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/time.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/mm_private.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/net.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/memory.h
+KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/verify.h

 if COND_i386_pc
 KERNEL_HEADER_FILES += $(top_builddir)/include/grub/machine/kernel.h
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 16c4d0ea5..ab0f29960 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -129,6 +129,7 @@ kernel = {
   common = kern/rescue_parser.c;
   common = kern/rescue_reader.c;
   common = kern/term.c;
+  common = kern/verifiers.c;

   noemu = kern/compiler-rt.c;
   noemu = kern/mm.c;
@@ -899,11 +900,6 @@ module = {
   cppflags = '-I$(srcdir)/lib/posix_wrap';
 };

-module = {
-  name = verify_helper;
-  common = commands/verify_helper.c;
-};
-
 module = {
   name = hdparm;
   common = commands/hdparm.c;
diff --git a/grub-core/kern/main.c b/grub-core/kern/main.c
index 9cad0c448..b5a43c155 100644
--- a/grub-core/kern/main.c
+++ b/grub-core/kern/main.c
@@ -29,6 +29,7 @@
 #include <grub/command.h>
 #include <grub/reader.h>
 #include <grub/parser.h>
+#include <grub/verify.h>

 #ifdef GRUB_MACHINE_PCBIOS
 #include <grub/machine/memory.h>
@@ -274,6 +275,8 @@ grub_main (void)
   grub_printf ("Welcome to GRUB!\n\n");
   grub_setcolorstate (GRUB_TERM_COLOR_STANDARD);

+  grub_file_filter_register (GRUB_FILE_FILTER_VERIFY,
grub_verify_helper_open);
+
   grub_load_config ();

   grub_boot_time ("Before loading embedded modules.");
diff --git a/grub-core/commands/verify_helper.c b/grub-core/kern/verifiers.c
similarity index 78%
rename from grub-core/commands/verify_helper.c
rename to grub-core/kern/verifiers.c
index 5a55927e3..f8e47b009 100644
--- a/grub-core/commands/verify_helper.c
+++ b/grub-core/kern/verifiers.c
@@ -1,8 +1,25 @@
+/* verifiers.c - core verifiers support code */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2009  Free Software Foundation, Inc.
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
 #include <grub/file.h>
 #include <grub/verify.h>
-#include <grub/dl.h>
-
-GRUB_MOD_LICENSE ("GPLv3+");
+#include <grub/misc.h>

 struct grub_file_verifier *grub_file_verifiers;

@@ -55,7 +72,7 @@ struct grub_fs verified_fs =
   .close = verified_close
 };

-static grub_file_t
+grub_file_t
 grub_verify_helper_open (grub_file_t io, enum grub_file_type type)
 {
   grub_verified_t verified = 0;
@@ -175,12 +192,14 @@ grub_verify_string (char *str, enum
grub_verify_string_type type)
   return GRUB_ERR_NONE;
 }

-GRUB_MOD_INIT(verify_helper)
+void
+grub_verifier_register (struct grub_file_verifier *ver)
 {
-  grub_file_filter_register (GRUB_FILE_FILTER_VERIFY,
grub_verify_helper_open);
+  grub_list_push (GRUB_AS_LIST_P (&grub_file_verifiers), GRUB_AS_LIST
(ver));
 }

-GRUB_MOD_FINI(verify_helper)
+void
+grub_verifier_unregister (struct grub_file_verifier *ver)
 {
-  grub_file_filter_unregister (GRUB_FILE_FILTER_VERIFY);
+  grub_list_remove (GRUB_AS_LIST (ver));
 }
diff --git a/include/grub/verify.h b/include/grub/verify.h
index acab4f437..891036eb4 100644
--- a/include/grub/verify.h
+++ b/include/grub/verify.h
@@ -37,17 +37,9 @@ struct grub_file_verifier

 extern struct grub_file_verifier *grub_file_verifiers;

-static inline void
-grub_verifier_register (struct grub_file_verifier *ver)
-{
-  grub_list_push (GRUB_AS_LIST_P (&grub_file_verifiers), GRUB_AS_LIST
(ver));
-}
-
-static inline void
-grub_verifier_unregister (struct grub_file_verifier *ver)
-{
-  grub_list_remove (GRUB_AS_LIST (ver));
-}
+grub_file_t grub_verify_helper_open(grub_file_t io, enum grub_file_type
type);

+void EXPORT_FUNC(grub_verifier_register) (struct grub_file_verifier *ver);
+void EXPORT_FUNC(grub_verifier_unregister) (struct grub_file_verifier
*ver);
 grub_err_t
-grub_verify_string (char *str, enum grub_verify_string_type type);
+EXPORT_FUNC(grub_verify_string) (char *str, enum grub_verify_string_type
type);
--
2.13.1.518.g3df882009-goog


_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

--001a114e4e8e1994b90551f5acbf
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><div class=3D"gmail_extra"><br><div class=3D"gma=
il_quote">On Jun 15, 2017 2:43 AM, &quot;Matthew Garrett&quot; &lt;<a href=
=3D"mailto:mjg59@google.com">mjg59@google.com</a>&gt; wrote:<br type=3D"att=
ribution"><blockquote class=3D"quote" style=3D"margin:0 0 0 .8ex;border-lef=
t:1px #ccc solid;padding-left:1ex">We want to be able to measure stuff righ=
t from the very beginning of<br>
grub execution, so it makes sense for the core verifiers code to be<br>
present in-kernel rather than having it as an external module.<br></blockqu=
ote></div></div></div><div dir=3D"auto">This bid at odds with the need to k=
eep kernel small. Why not just put verifiers as the first module to load? P=
resumably you need to verify the whole core in either case.</div><div dir=
=3D"auto"><div class=3D"gmail_extra"><div class=3D"gmail_quote"><blockquote=
 class=3D"quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
---<br>
=C2=A0grub-core/Makefile.am=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 1 +<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 6 +---<br>
=C2=A0grub-core/kern/main.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 3 ++<br>
=C2=A0.../{commands/verify_helper.c =3D&gt; kern/verifiers.c} | 35 ++++++++=
+++++++++-----<br>
=C2=A0include/grub/verify.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 16 +++-------<br=
>
=C2=A05 files changed, 36 insertions(+), 25 deletions(-)<br>
=C2=A0rename grub-core/{commands/verify_<wbr>helper.c =3D&gt; kern/verifier=
s.c} (78%)<br>
<br>
diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am<br>
index 104513847..ef2b66e0f 100644<br>
--- a/grub-core/Makefile.am<br>
+++ b/grub-core/Makefile.am<br>
@@ -93,6 +93,7 @@ KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/<wbr>=
time.h<br>
=C2=A0KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/mm_<wbr>private.h=
<br>
=C2=A0KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/<wbr>net.h<br>
=C2=A0KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/<wbr>memory.h<br>
+KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/<wbr>verify.h<br>
<br>
=C2=A0if COND_i386_pc<br>
=C2=A0KERNEL_HEADER_FILES +=3D $(top_builddir)/include/grub/<wbr>machine/ke=
rnel.h<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index 16c4d0ea5..ab0f29960 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -129,6 +129,7 @@ kernel =3D {<br>
=C2=A0 =C2=A0common =3D kern/rescue_parser.c;<br>
=C2=A0 =C2=A0common =3D kern/rescue_reader.c;<br>
=C2=A0 =C2=A0common =3D kern/term.c;<br>
+=C2=A0 common =3D kern/verifiers.c;<br>
<br>
=C2=A0 =C2=A0noemu =3D kern/compiler-rt.c;<br>
=C2=A0 =C2=A0noemu =3D kern/mm.c;<br>
@@ -899,11 +900,6 @@ module =3D {<br>
=C2=A0 =C2=A0cppflags =3D &#39;-I$(srcdir)/lib/posix_wrap&#39;;<br>
=C2=A0};<br>
<br>
-module =3D {<br>
-=C2=A0 name =3D verify_helper;<br>
-=C2=A0 common =3D commands/verify_helper.c;<br>
-};<br>
-<br>
=C2=A0module =3D {<br>
=C2=A0 =C2=A0name =3D hdparm;<br>
=C2=A0 =C2=A0common =3D commands/hdparm.c;<br>
diff --git a/grub-core/kern/main.c b/grub-core/kern/main.c<br>
index 9cad0c448..b5a43c155 100644<br>
--- a/grub-core/kern/main.c<br>
+++ b/grub-core/kern/main.c<br>
@@ -29,6 +29,7 @@<br>
=C2=A0#include &lt;grub/command.h&gt;<br>
=C2=A0#include &lt;grub/reader.h&gt;<br>
=C2=A0#include &lt;grub/parser.h&gt;<br>
+#include &lt;grub/verify.h&gt;<br>
<br>
=C2=A0#ifdef GRUB_MACHINE_PCBIOS<br>
=C2=A0#include &lt;grub/machine/memory.h&gt;<br>
@@ -274,6 +275,8 @@ grub_main (void)<br>
=C2=A0 =C2=A0grub_printf (&quot;Welcome to GRUB!\n\n&quot;);<br>
=C2=A0 =C2=A0grub_setcolorstate (GRUB_TERM_COLOR_STANDARD);<br>
<br>
+=C2=A0 grub_file_filter_register (GRUB_FILE_FILTER_VERIFY, grub_verify_hel=
per_open);<br>
+<br>
=C2=A0 =C2=A0grub_load_config ();<br>
<br>
=C2=A0 =C2=A0grub_boot_time (&quot;Before loading embedded modules.&quot;);=
<br>
diff --git a/grub-core/commands/verify_<wbr>helper.c b/grub-core/kern/verif=
iers.c<br>
similarity index 78%<br>
rename from grub-core/commands/verify_<wbr>helper.c<br>
rename to grub-core/kern/verifiers.c<br>
index 5a55927e3..f8e47b009 100644<br>
--- a/grub-core/commands/verify_<wbr>helper.c<br>
+++ b/grub-core/kern/verifiers.c<br>
@@ -1,8 +1,25 @@<br>
+/* verifiers.c - core verifiers support code */<br>
+/*<br>
+ *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
+ *=C2=A0 Copyright (C) 2009=C2=A0 Free Software Foundation, Inc.<br>
+ *<br>
+ *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
+ *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
+ *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
+ *=C2=A0 (at your option) any later version.<br>
+ *<br>
+ *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
+ *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
+ *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
+ *=C2=A0 GNU General Public License for more details.<br>
+ *<br>
+ *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
+ *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer" target=3D"_blank">http://www.gnu.org/lice=
nses/</a>&gt;<wbr>.<br>
+ */<br>
+<br>
=C2=A0#include &lt;grub/file.h&gt;<br>
=C2=A0#include &lt;grub/verify.h&gt;<br>
-#include &lt;grub/dl.h&gt;<br>
-<br>
-GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
+#include &lt;grub/misc.h&gt;<br>
<br>
=C2=A0struct grub_file_verifier *grub_file_verifiers;<br>
<br>
@@ -55,7 +72,7 @@ struct grub_fs verified_fs =3D<br>
=C2=A0 =C2=A0.close =3D verified_close<br>
=C2=A0};<br>
<br>
-static grub_file_t<br>
+grub_file_t<br>
=C2=A0grub_verify_helper_open (grub_file_t io, enum grub_file_type type)<br=
>
=C2=A0{<br>
=C2=A0 =C2=A0grub_verified_t verified =3D 0;<br>
@@ -175,12 +192,14 @@ grub_verify_string (char *str, enum grub_verify_strin=
g_type type)<br>
=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
=C2=A0}<br>
<br>
-GRUB_MOD_INIT(verify_helper)<br>
+void<br>
+grub_verifier_register (struct grub_file_verifier *ver)<br>
=C2=A0{<br>
-=C2=A0 grub_file_filter_register (GRUB_FILE_FILTER_VERIFY, grub_verify_hel=
per_open);<br>
+=C2=A0 grub_list_push (GRUB_AS_LIST_P (&amp;grub_file_verifiers), GRUB_AS_=
LIST (ver));<br>
=C2=A0}<br>
<br>
-GRUB_MOD_FINI(verify_helper)<br>
+void<br>
+grub_verifier_unregister (struct grub_file_verifier *ver)<br>
=C2=A0{<br>
-=C2=A0 grub_file_filter_unregister (GRUB_FILE_FILTER_VERIFY);<br>
+=C2=A0 grub_list_remove (GRUB_AS_LIST (ver));<br>
=C2=A0}<br>
diff --git a/include/grub/verify.h b/include/grub/verify.h<br>
index acab4f437..891036eb4 100644<br>
--- a/include/grub/verify.h<br>
+++ b/include/grub/verify.h<br>
@@ -37,17 +37,9 @@ struct grub_file_verifier<br>
<br>
=C2=A0extern struct grub_file_verifier *grub_file_verifiers;<br>
<br>
-static inline void<br>
-grub_verifier_register (struct grub_file_verifier *ver)<br>
-{<br>
-=C2=A0 grub_list_push (GRUB_AS_LIST_P (&amp;grub_file_verifiers), GRUB_AS_=
LIST (ver));<br>
-}<br>
-<br>
-static inline void<br>
-grub_verifier_unregister (struct grub_file_verifier *ver)<br>
-{<br>
-=C2=A0 grub_list_remove (GRUB_AS_LIST (ver));<br>
-}<br>
+grub_file_t grub_verify_helper_open(grub_<wbr>file_t io, enum grub_file_ty=
pe type);<br>
<br>
+void EXPORT_FUNC(grub_verifier_<wbr>register) (struct grub_file_verifier *=
ver);<br>
+void EXPORT_FUNC(grub_verifier_<wbr>unregister) (struct grub_file_verifier=
 *ver);<br>
=C2=A0grub_err_t<br>
-grub_verify_string (char *str, enum grub_verify_string_type type);<br>
+EXPORT_FUNC(grub_verify_<wbr>string) (char *str, enum grub_verify_string_t=
ype type);<br>
<font color=3D"#888888">--<br>
2.13.1.518.g3df882009-goog<br>
<br>
<br>
______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
</font></blockquote></div><br></div></div></div>

--001a114e4e8e1994b90551f5acbf--

