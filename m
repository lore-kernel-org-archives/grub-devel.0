Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hnR2p-0003rF-HB
	for mharc-grub-devel@gnu.org; Tue, 16 Jul 2019 13:15:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56955)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <glenntanner3@gmail.com>) id 1hnQYw-0004BZ-8S
 for grub-devel@gnu.org; Tue, 16 Jul 2019 12:44:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <glenntanner3@gmail.com>) id 1hnQYu-0003A9-HV
 for grub-devel@gnu.org; Tue, 16 Jul 2019 12:44:22 -0400
Received: from mail-qt1-x844.google.com ([2607:f8b0:4864:20::844]:39602)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <glenntanner3@gmail.com>)
 id 1hnQYu-00038y-BD
 for grub-devel@gnu.org; Tue, 16 Jul 2019 12:44:20 -0400
Received: by mail-qt1-x844.google.com with SMTP id l9so20257106qtu.6
 for <grub-devel@gnu.org>; Tue, 16 Jul 2019 09:44:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=+GNnT/EyqaOSPxSyKsMU91UniAcqVvXD9MwSPPjTHvo=;
 b=vCvksCnaQYNsmksnIYsI1gBC8QjYiTC/8oVypIyhYGs8I4I5/AcKDXcMwYuAKrS9Ga
 qqFjoLyWN9rE+4uH7DYIgHDKBYGzJQ1HbKKo3KP8WzstvgeSAMSVG3p3Tw+KlO43yWeY
 FvgLfH9K7yB50iozEd964VPn3opBPzFq8N9f5yXN/6863oSM3J6W+p72rRgOKyXGlaRZ
 XZsmAfoBwECUq+uJ2KSfXhWoOz1HFC3SGoQi75Vhh8Yoe5rIQXnuLq06KfU8Q8siUmy4
 cloF4gIr3+cXPoOd/mImo+KTKqUcm68kZekBeStAMZVFtDGday0QKsu+zx+v3Xg5UB2x
 Hl7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=+GNnT/EyqaOSPxSyKsMU91UniAcqVvXD9MwSPPjTHvo=;
 b=ijyt8JlMHTLClGluk6GThlMLWVuwTE7ufdPXCw63WT1go1JJpHNXOUbKWzFAKeYW4o
 nL8WjMeIahmehZn9X0sgdOSntjCBriBgj0hbAEUuO0yEG0hu9g/fERaJCxeg+Nk6lXBs
 A+2y/+1Ag6+yQgQWA+agXhp6UJYPxhVi/6ul5aJFtV9T5QRnC8KRmQC1lu/FqV3vYTQx
 71Ha6S0tfnlWcRf9kmB8QZrSHHhK0TGgQCWIYQrfgezqEzdWd+7Ij+f2D+Kl4RCmxrp7
 K8dfbu55qwZTOiwBaA4XY1xWdWxgccpyB6Jd0xY2Ad2x6Z9DWmUq2Yp/FpsYQijK3TTg
 zRhw==
X-Gm-Message-State: APjAAAV8y6g2FVSo70/ToNPTc6IbXCj8Ej+SayZ2hWPVQXHY/O8CMBou
 yBwdnGqRq12L9QkWJWOeMZHES5HHvoAz0DEGQMyFtFmf
X-Google-Smtp-Source: APXvYqxI7cRBfzvCj7WjHd7D8HXaFy4l0GOeGvvU5TeyC25RKwz/HvOIaHAPfVf1ygY5myYXEa5WFbmPtEutZBQKwMw=
X-Received: by 2002:ac8:27db:: with SMTP id x27mr24930425qtx.4.1563295458811; 
 Tue, 16 Jul 2019 09:44:18 -0700 (PDT)
MIME-Version: 1.0
From: glenn tanner <glenntanner3@gmail.com>
Date: Tue, 16 Jul 2019 12:44:07 -0400
Message-ID: <CAEXYV_ZkzDQUAzSb_s8kn5eTSmbUybjXtZZzdpf7XLRO-=XY_A@mail.gmail.com>
Subject: [PATCH] grub-core/commands/basic_math.c: New commands to perform
 basic math operations on variables
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000806634058dcf163b"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::844
X-Mailman-Approved-At: Tue, 16 Jul 2019 13:15:13 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 16 Jul 2019 16:44:24 -0000

--000000000000806634058dcf163b
Content-Type: text/plain; charset="UTF-8"

Added new commands to add and subtract values from grub variables, was
desirable for automated testing. Compiled and tested under x86_64-efi.

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 474a63e68..c383f0157 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -2503,3 +2503,8 @@ module = {
  common = commands/i386/wrmsr.c;
  enable = x86;
};
+
+module = {
+  name = basic_math;
+  common = commands/basic_math.c;
+};
diff --git a/grub-core/commands/basic_math.c
b/grub-core/commands/basic_math.c
new file mode 100644
index 000000000..9337cd5b1
--- /dev/null
+++ b/grub-core/commands/basic_math.c
@@ -0,0 +1,134 @@
+/* basic_math.c - basic math functions.  */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2008,2009,2010  Free Software Foundation, Inc.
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
+/* what any module needs */
+#include <grub/dl.h>
+#include <grub/misc.h>
+#include <grub/extcmd.h>
+#include <grub/i18n.h>
+#include <grub/mm.h>
+/* what my module needs */
+#include <grub/env.h>
+
+GRUB_MOD_LICENSE ("GPLv3+");
+
+static grub_err_t
+grub_cmd_add (grub_extcmd_context_t ctxt __attribute__ ((unused)), int
argc, char **args)
+{
+  unsigned int i;
+  int ret, value_int=0, arg_int=0, digit;
+  const char *value;
+  char buf[512];
+
+  if (argc != 2)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Variable and value
required"));
+
+  value = grub_env_get (args[0]);
+  if (!value)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Variable must be
defined"));
+
+  for (i=0;i<grub_strlen(value);i++) {
+    if (grub_isdigit((int)value[i])) {
+      digit = value[i] - '0';
+      value_int = (10*value_int) + digit;
+    }
+  }
+
+  for (i=0;i<grub_strlen(args[1]);i++) {
+    if (grub_isdigit((int)args[1][i])) {
+      digit = args[1][i] - '0';
+      arg_int = (10*arg_int) + digit;
+    } else {
+      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Value must be a
positive interger"));
+    }
+  }
+
+  ret=value_int+arg_int;
+  /* grub_printf ("%d\n", ret); */
+
+  grub_snprintf (buf, sizeof (buf), "%d", ret);
+  /* grub_printf ("%s\n", buf); */
+  grub_env_set (args[0], buf);
+  return 0;
+}
+
+static grub_err_t
+grub_cmd_sub (grub_extcmd_context_t ctxt __attribute__ ((unused)), int
argc, char **args)
+{
+  unsigned int i;
+  int ret, value_int=0, arg_int=0, digit;
+  const char *value;
+  char buf[512];
+
+  if (argc != 2)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Variable and value
required"));
+
+  value = grub_env_get (args[0]);
+  if (!value)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Variable must be
defined"));
+
+  for (i=0;i<grub_strlen(value);i++) {
+    if (grub_isdigit((int)value[i])) {
+      digit = value[i] - '0';
+      value_int = (10*value_int) + digit;
+    }
+  }
+
+  for (i=0;i<grub_strlen(args[1]);i++) {
+    if (grub_isdigit((int)args[1][i])) {
+      digit = args[1][i] - '0';
+      arg_int = (10*arg_int) + digit;
+    } else {
+      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Value must be a
positive interger"));
+    }
+  }
+
+  if (arg_int > value_int)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Result may not be
negitive"));
+
+  ret=value_int-arg_int;
+  /* grub_printf ("%d\n", ret); */
+
+  grub_snprintf (buf, sizeof (buf), "%d", ret);
+  /* grub_printf ("%s\n", buf); */
+  grub_env_set (args[0], buf);
+  return 0;
+}
+
+static grub_extcmd_t cmd_add, cmd_sub;
+

+GRUB_MOD_INIT(basic_math)
+{
+  cmd_add =
+    grub_register_extcmd ("add", grub_cmd_add, 0,
+                         N_("<variable_name> <value>"),
+                         N_("Add value to variable."),
+                         0);
+  cmd_sub =
+    grub_register_extcmd ("sub", grub_cmd_sub, 0,
+                         N_("<variable_name> <value>"),
+                         N_("Subtract value from variable."),
+                         0);
+}
+
+GRUB_MOD_FINI(basic_math)
+{
+  grub_unregister_extcmd (cmd_add);
+  grub_unregister_extcmd (cmd_sub);
+}

--
Regards,
Glenn Tanner

--000000000000806634058dcf163b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><font color=3D"#000000" face=3D"monospace">Added new =
commands to add and subtract values from grub variables, was desirable=C2=
=A0for automated testing. Compiled and tested under x86_64-efi.</font></div=
><div><span style=3D"font-family:monospace"><span style=3D"color:rgb(0,0,0)=
"><br></span></span></div><div><span style=3D"font-family:monospace"><span =
style=3D"color:rgb(0,0,0)">diff --git a/grub-core/Makefile.core.def b/grub-=
core/Makefile.core.def
</span><br>index 474a63e68..c383f0157 100644
<br>--- a/grub-core/Makefile.core.def
<br>+++ b/grub-core/Makefile.core.def
<br>@@ -2503,3 +2503,8 @@ module =3D {
<br> =C2=A0=C2=A0common =3D commands/i386/wrmsr.c;
<br> =C2=A0=C2=A0enable =3D x86;
<br> };
<br>+
<br>+module =3D {
<br>+ =C2=A0name =3D basic_math;
<br>+ =C2=A0common =3D commands/basic_math.c;
<br>+};
<br>diff --git a/grub-core/commands/basic_math.c b/grub-core/commands/basic=
_math.c
<br>new file mode 100644
<br>index 000000000..9337cd5b1
<br>--- /dev/null
<br>+++ b/grub-core/commands/basic_math.c
<br>@@ -0,0 +1,134 @@
<br>+/* basic_math.c - basic math functions. =C2=A0*/
<br>+/*
<br>+ * =C2=A0GRUB =C2=A0-- =C2=A0GRand Unified Bootloader
<br>+ * =C2=A0Copyright (C) 2008,2009,2010 =C2=A0Free Software Foundation, =
Inc.
<br>+ *
<br>+ * =C2=A0GRUB is free software: you can redistribute it and/or modify
<br>+ * =C2=A0it under the terms of the GNU General Public License as publi=
shed by
<br>+ * =C2=A0the Free Software Foundation, either version 3 of the License=
, or
<br>+ * =C2=A0(at your option) any later version.
<br>+ *
<br>+ * =C2=A0GRUB is distributed in the hope that it will be useful,
<br>+ * =C2=A0but WITHOUT ANY WARRANTY; without even the implied warranty o=
f
<br>+ * =C2=A0MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 Se=
e the
<br>+ * =C2=A0GNU General Public License for more details.
<br>+ *
<br>+ * =C2=A0You should have received a copy of the GNU General Public Lic=
ense
<br>+ * =C2=A0along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.=
gnu.org/licenses/">http://www.gnu.org/licenses/</a>&gt;.
<br>+ */
<br>+
<br>+/* what any module needs */
<br>+#include &lt;grub/dl.h&gt;
<br>+#include &lt;grub/misc.h&gt;
<br>+#include &lt;grub/extcmd.h&gt;
<br>+#include &lt;grub/i18n.h&gt;
<br>+#include &lt;grub/mm.h&gt;
<br>+/* what my module needs */
<br>+#include &lt;grub/env.h&gt;
<br>+
<br>+GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);
<br>+
<br>+static grub_err_t
<br>+grub_cmd_add (grub_extcmd_context_t ctxt __attribute__ ((unused)), int=
 argc, char **args)
<br>+{
<br>+ =C2=A0unsigned int i;
<br>+ =C2=A0int ret, value_int=3D0, arg_int=3D0, digit;
<br>+ =C2=A0const char *value;
<br>+ =C2=A0char buf[512];
<br>+ =C2=A0=C2=A0<br>+ =C2=A0if (argc !=3D 2)
<br>+ =C2=A0=C2=A0=C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;=
Variable and value required&quot;));
<br>+ =C2=A0=C2=A0<br>+ =C2=A0value =3D grub_env_get (args[0]);
<br>+ =C2=A0if (!value)
<br>+ =C2=A0=C2=A0=C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;=
Variable must be defined&quot;));
<br>+ =C2=A0=C2=A0<br>+ =C2=A0for (i=3D0;i&lt;grub_strlen(value);i++) {
<br>+ =C2=A0=C2=A0=C2=A0if (grub_isdigit((int)value[i])) {
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0digit =3D value[i] - &#39;0&#39;;
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0value_int =3D (10*value_int) + digit;
<br>+ =C2=A0=C2=A0=C2=A0}
<br>+ =C2=A0}
<br>+ =C2=A0=C2=A0<br>+ =C2=A0for (i=3D0;i&lt;grub_strlen(args[1]);i++) {
<br>+ =C2=A0=C2=A0=C2=A0if (grub_isdigit((int)args[1][i])) {
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0digit =3D args[1][i] - &#39;0&#39;;
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0arg_int =3D (10*arg_int) + digit;
<br>+ =C2=A0=C2=A0=C2=A0} else {
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0return grub_error (GRUB_ERR_BAD_ARGUMEN=
T, N_(&quot;Value must be a positive interger&quot;));
<br>+ =C2=A0=C2=A0=C2=A0}
<br>+ =C2=A0}
<br>+ =C2=A0=C2=A0<br>+ =C2=A0ret=3Dvalue_int+arg_int;
<br>+ =C2=A0/* grub_printf (&quot;%d\n&quot;, ret); */
<br>+ =C2=A0=C2=A0<br>+ =C2=A0grub_snprintf (buf, sizeof (buf), &quot;%d&qu=
ot;, ret);
<br>+ =C2=A0/* grub_printf (&quot;%s\n&quot;, buf); */
<br>+ =C2=A0grub_env_set (args[0], buf);
<br>+ =C2=A0return 0;
<br>+}
<br>+
<br>+static grub_err_t
<br>+grub_cmd_sub (grub_extcmd_context_t ctxt __attribute__ ((unused)), int=
 argc, char **args)
<br>+{
<br>+ =C2=A0unsigned int i;
<br>+ =C2=A0int ret, value_int=3D0, arg_int=3D0, digit;
<br>+ =C2=A0const char *value;
<br>+ =C2=A0char buf[512];
<br>+ =C2=A0=C2=A0<br>+ =C2=A0if (argc !=3D 2)
<br>+ =C2=A0=C2=A0=C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;=
Variable and value required&quot;));
<br>+ =C2=A0=C2=A0<br>+ =C2=A0value =3D grub_env_get (args[0]);
<br>+ =C2=A0if (!value)
<br>+ =C2=A0=C2=A0=C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;=
Variable must be defined&quot;));
<br>+ =C2=A0=C2=A0<br>+ =C2=A0for (i=3D0;i&lt;grub_strlen(value);i++) {
<br>+ =C2=A0=C2=A0=C2=A0if (grub_isdigit((int)value[i])) {
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0digit =3D value[i] - &#39;0&#39;;
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0value_int =3D (10*value_int) + digit;
<br>+ =C2=A0=C2=A0=C2=A0}
<br>+ =C2=A0}
<br>+ =C2=A0=C2=A0<br>+ =C2=A0for (i=3D0;i&lt;grub_strlen(args[1]);i++) {
<br>+ =C2=A0=C2=A0=C2=A0if (grub_isdigit((int)args[1][i])) {
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0digit =3D args[1][i] - &#39;0&#39;;
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0arg_int =3D (10*arg_int) + digit;
<br>+ =C2=A0=C2=A0=C2=A0} else {
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0return grub_error (GRUB_ERR_BAD_ARGUMEN=
T, N_(&quot;Value must be a positive interger&quot;));
<br>+ =C2=A0=C2=A0=C2=A0}
<br>+ =C2=A0}
<br>+ =C2=A0=C2=A0<br>+ =C2=A0if (arg_int &gt; value_int)
<br>+ =C2=A0=C2=A0=C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;=
Result may not be negitive&quot;));
<br>+ =C2=A0=C2=A0<br>+ =C2=A0ret=3Dvalue_int-arg_int;
<br>+ =C2=A0/* grub_printf (&quot;%d\n&quot;, ret); */
<br>+ =C2=A0=C2=A0<br>+ =C2=A0grub_snprintf (buf, sizeof (buf), &quot;%d&qu=
ot;, ret);
<br>+ =C2=A0/* grub_printf (&quot;%s\n&quot;, buf); */
<br>+ =C2=A0grub_env_set (args[0], buf);
<br>+ =C2=A0return 0;
<br>+}
<br>+
<br>+static grub_extcmd_t cmd_add, cmd_sub;
<br>+
<br>
<br>+GRUB_MOD_INIT(basic_math)
<br>+{
<br>+ =C2=A0cmd_add =3D
<br>+ =C2=A0=C2=A0=C2=A0grub_register_extcmd (&quot;add&quot;, grub_cmd_add=
, 0,
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
N_(&quot;&lt;variable_name&gt; &lt;value&gt;&quot;),
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
N_(&quot;Add value to variable.&quot;),
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
0);
<br>+ =C2=A0cmd_sub =3D
<br>+ =C2=A0=C2=A0=C2=A0grub_register_extcmd (&quot;sub&quot;, grub_cmd_sub=
, 0,
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
N_(&quot;&lt;variable_name&gt; &lt;value&gt;&quot;),
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
N_(&quot;Subtract value from variable.&quot;),
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
0);
<br>+}
<br>+
<br>+GRUB_MOD_FINI(basic_math)
<br>+{
<br>+ =C2=A0grub_unregister_extcmd (cmd_add);
<br>+ =C2=A0grub_unregister_extcmd (cmd_sub);
<br>+}</span></div><div><div dir=3D"ltr" class=3D"gmail_signature" data-sma=
rtmail=3D"gmail_signature"><div dir=3D"ltr"><div><br>--<br>Regards,<br>Glen=
n Tanner</div></div></div></div></div>

--000000000000806634058dcf163b--

