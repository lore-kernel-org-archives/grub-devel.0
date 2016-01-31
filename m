Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aQ1cr-0003iH-2T
	for mharc-grub-devel@gnu.org; Sun, 31 Jan 2016 18:41:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59750)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aQ1cn-0003i6-Dy
	for grub-devel@gnu.org; Sun, 31 Jan 2016 18:41:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aQ1cl-0000ZW-CP
	for grub-devel@gnu.org; Sun, 31 Jan 2016 18:41:45 -0500
Received: from mail-wm0-x22c.google.com ([2a00:1450:400c:c09::22c]:36821)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aQ1ck-0000ZC-Sw
	for grub-devel@gnu.org; Sun, 31 Jan 2016 18:41:43 -0500
Received: by mail-wm0-x22c.google.com with SMTP id p63so47334260wmp.1
	for <grub-devel@gnu.org>; Sun, 31 Jan 2016 15:41:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc:content-type;
	bh=WNHFVZsBQGVD4MFn3Iwmxapabu6CPdpTGRB3AwObfWY=;
	b=myJEIey+Vj5qA6j+A1LDCiuZMMfT4NcRTIMRgV6BH+KlRqYdSjTYpOsZVLNqxVWsTz
	IGhKQ7WryWaGstJ7n8yI5T5ja9OgSr/JIN46W2hMZNB4FEZA3Uw6X2zRL6N+v+lt809R
	ooueJT5hJpO8tjlO6VLPURVT1G/NsXzHbVja8NT2Rtat4JJAwhkpFvEWuzvCZ4CxkuZe
	QcxsaaAnB39/r9bvS6DUkCNI4sCuD5rJWpENp+zZX0W03aKR3TXTgnzvem1PeOHGVbgA
	a3SU7S0pRZqNxUB/Lg1iqPxUVQEk6Hsqb1FTpbZU3oqaeFKW5hR8C3c+e33jug9UkHSr
	+Y3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc:content-type;
	bh=WNHFVZsBQGVD4MFn3Iwmxapabu6CPdpTGRB3AwObfWY=;
	b=VgKY7vIJiR8UqeqEyTqaDaC26hyXdzrSx28F69etn8wAqVoioTGgW/lGzBq8nzJzoh
	d+pb2l/f86aU3XOVVV2ZNUCssQDdhUsc944vFvsy5a7T2tWXUEXTii5JmqzzyC/vBfWU
	xtnIJFIiPXBku9/guIsZFfXG+8eyUpaB6xCFQqKVKIK7MOuAC3ER72YgiI4KtW7FhF/a
	Bch/5fo/2Vs7kphvbbb2AAjNHLMD8iGr3x1BKGZRanUF20nFRqKCy/A+trL5uW+LIkD1
	I/3BPSbeD2PciFHUq3eFmsvxm7nQ8v89wNtPv9UgoJ0Ox3PvAlW2aWzx5NLdG127A5Es
	4ydQ==
X-Gm-Message-State: AG10YOQh/Sd5LkFdaBpp2LcL6EAl4ZL45kRJadkGP9rdMLK1HelwTS/+sRwnXh8/Uk4AIKx/3wMJGv86jeagAw==
X-Received: by 10.28.111.10 with SMTP id k10mr1597578wmc.86.1454283702158;
	Sun, 31 Jan 2016 15:41:42 -0800 (PST)
MIME-Version: 1.0
References: <1454281263-19141-1-git-send-email-shea@shealevy.com>
In-Reply-To: <1454281263-19141-1-git-send-email-shea@shealevy.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 31 Jan 2016 23:41:32 +0000
Message-ID: <CAEaD8JM9JQVg9M3ZwZoqEfCW500PUb-4X7QHCQkfk4rEt40RPQ@mail.gmail.com>
Subject: Re: [PATCH] Add module for interacting with the android bootloader
	control block
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1146e17c784d30052aa9cfc4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22c
Cc: Shea Levy <shea@shealevy.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 31 Jan 2016 23:41:47 -0000

--001a1146e17c784d30052aa9cfc4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Sorry but I don't quite understand what this module is for. Can you please
give an example of how it's used both in original context and in GRUB. I
have couple of style comments as well but clarifying the usecase first is
important.

Le lun. 1 f=C3=A9vr. 2016 00:01, Shea Levy <shea@shealevy.com> a =C3=A9crit=
 :

> ---
>  grub-core/Makefile.core.def     |   5 ++
>  grub-core/android/android_bcb.c | 163
> ++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 168 insertions(+)
>  create mode 100644 grub-core/android/android_bcb.c
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 0cc40bb..b045ea4 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -2327,3 +2327,8 @@ module =3D {
>    common =3D loader/i386/xen_file64.c;
>    extra_dist =3D loader/i386/xen_fileXX.c;
>  };
> +
> +module =3D {
> +  name =3D android_bcb;
> +  common =3D android/android_bcb.c;
> +};
> diff --git a/grub-core/android/android_bcb.c
> b/grub-core/android/android_bcb.c
> new file mode 100644
> index 0000000..db49446
> --- /dev/null
> +++ b/grub-core/android/android_bcb.c
> @@ -0,0 +1,163 @@
> +/* android_bcb.c - module for interacting with the android bootloader
> control block */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2016  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <stddef.h>
> +
> +#include <grub/dl.h>
> +#include <grub/env.h>
> +#include <grub/disk.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +/* Definition of struct bootloader message from
> https://android.googlesource.com/platform/bootable/recovery/+/9d72d4175b0=
6a70c64c8867ff65b3c4c2181c9a9/bootloader.h#20
> + * Available under the following copyright and terms:
> + *
> + * Copyright (C) 2008 The Android Open Source Project
> + *
> + * Licensed under the Apache License, Version 2.0 (the "License");
> + * you may not use this file except in compliance with the License.
> + * You may obtain a copy of the License at
> + *
> + *      http://www.apache.org/licenses/LICENSE-2.0
> + *
> + * Unless required by applicable law or agreed to in writing, software
> + * distributed under the License is distributed on an "AS IS" BASIS,
> + * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or
> implied.
> + * See the License for the specific language governing permissions and
> + * limitations under the License.
> + */
> +struct bootloader_message
> +{
> +  char command[32];
> +  char status[32];
> +  char recovery[768];
> +  // The 'recovery' field used to be 1024 bytes.  It has only ever
> +  // been used to store the recovery command line, so 768 bytes
> +  // should be plenty.  We carve off the last 256 bytes to store the
> +  // stage string (for multistage packages) and possible future
> +  // expansion.
> +  char stage[32];
> +  char slot_suffix[32];
> +  char reserved[192];
> +} GRUB_PACKED;
> +
> +struct bcb_state
> +{
> +  grub_disk_t disk;
> +  char internal_write;
> +  struct bootloader_message msg;
> +};
> +
> +static struct bcb_state state =3D { 0 };
> +
> +#define SET_FIELD(field) \
> +  state.msg. field[sizeof state.msg. field - 1] =3D '\0'; \
> +  grub_env_set ("android_bcb_" #field, state.msg. field)
> +
> +static void open_disk (const char *name) {
> +  if (state.disk) {
> +    grub_disk_close (state.disk);
> +  }
> +
> +  state.disk =3D grub_disk_open (name);
> +  if (state.disk) {
> +    grub_err_t err =3D grub_disk_read (state.disk, 0, 0, sizeof state.ms=
g,
> +                                     &state.msg);
> +    if (err) {
> +      grub_disk_close (state.disk);
> +      state.disk =3D 0;
> +    } else {
> +      state.internal_write =3D 1;
> +      SET_FIELD (command);
> +      SET_FIELD (status);
> +      SET_FIELD (recovery);
> +      SET_FIELD (stage);
> +      SET_FIELD (slot_suffix);
> +      state.internal_write =3D 0;
> +    }
> +  }
> +}
> +
> +#define MAYBE_UPDATE_FIELD(field) \
> +  do { if (!grub_strcmp (var->name, "android_bcb_" #field)) \
> +    { \
> +      grub_memcpy (state.msg. field, val, sizeof state.msg. field - 1); =
\
> +      state.msg. field[sizeof state.msg. field - 1] =3D '\0'; \
> +      grub_disk_write (state.disk, 0, \
> +                       offsetof (struct bootloader_message, field), \
> +                       sizeof state.msg. field, state.msg. field); \
> +    } } while (0)
> +
> +static char *handle_write (struct grub_env_var *var,
> +                           const char *val)
> +{
> +  if (!grub_strcmp (var->name, "android_bcb_disk"))
> +    {
> +      open_disk (val);
> +      if (!state.disk)
> +        grub_print_error ();
> +    }
> +  else if (state.disk && !state.internal_write)
> +    {
> +      MAYBE_UPDATE_FIELD (command);
> +      MAYBE_UPDATE_FIELD (status);
> +      MAYBE_UPDATE_FIELD (recovery);
> +      MAYBE_UPDATE_FIELD (stage);
> +      MAYBE_UPDATE_FIELD (slot_suffix);
> +    }
> +
> +  return grub_strdup (val);
> +}
> +
> +GRUB_MOD_INIT(android_bcb)
> +{
> +  const char *disk =3D grub_env_get ("android_bcb_disk");
> +  if (disk)
> +    {
> +      open_disk (disk);
> +      if (!state.disk)
> +        grub_print_error ();
> +    }
> +
> +  if (!grub_register_variable_hook ("android_bcb_disk", 0, handle_write)=
)
> +    grub_print_error ();
> +  if (grub_register_variable_hook ("android_bcb_command", 0,
> handle_write))
> +    grub_print_error ();
> +  if (grub_register_variable_hook ("android_bcb_status", 0, handle_write=
))
> +    grub_print_error ();
> +  if (grub_register_variable_hook ("android_bcb_recovery", 0,
> handle_write))
> +    grub_print_error ();
> +  if (grub_register_variable_hook ("android_bcb_stage", 0, handle_write)=
)
> +    grub_print_error ();
> +  if (grub_register_variable_hook ("android_bcb_slot_suffix", 0,
> handle_write))
> +    grub_print_error ();
> +}
> +
> +GRUB_MOD_FINI(android_bcb)
> +{
> +  grub_register_variable_hook ("android_bcb_disk", 0, 0);
> +  grub_register_variable_hook ("android_bcb_command", 0, 0);
> +  grub_register_variable_hook ("android_bcb_status", 0, 0);
> +  grub_register_variable_hook ("android_bcb_recovery", 0, 0);
> +  grub_register_variable_hook ("android_bcb_stage", 0, 0);
> +  grub_register_variable_hook ("android_bcb_slot_suffix", 0, 0);
> +
> +  if (state.disk)
> +    grub_disk_close (state.disk);
> +}
> --
> 2.7.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1146e17c784d30052aa9cfc4
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Sorry but I don&#39;t quite understand what this module is f=
or. Can you please give an example of how it&#39;s used both in original co=
ntext and in GRUB. I have couple of style comments as well but clarifying t=
he usecase first is important.</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0lun. 1 f=C3=A9vr. 2=
016 00:01,=C2=A0Shea Levy &lt;<a href=3D"mailto:shea@shealevy.com">shea@she=
alevy.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x">---<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A05 ++<br>
=C2=A0grub-core/android/android_bcb.c | 163 +++++++++++++++++++++++++++++++=
+++++++++<br>
=C2=A02 files changed, 168 insertions(+)<br>
=C2=A0create mode 100644 grub-core/android/android_bcb.c<br>
<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index 0cc40bb..b045ea4 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -2327,3 +2327,8 @@ module =3D {<br>
=C2=A0 =C2=A0common =3D loader/i386/xen_file64.c;<br>
=C2=A0 =C2=A0extra_dist =3D loader/i386/xen_fileXX.c;<br>
=C2=A0};<br>
+<br>
+module =3D {<br>
+=C2=A0 name =3D android_bcb;<br>
+=C2=A0 common =3D android/android_bcb.c;<br>
+};<br>
diff --git a/grub-core/android/android_bcb.c b/grub-core/android/android_bc=
b.c<br>
new file mode 100644<br>
index 0000000..db49446<br>
--- /dev/null<br>
+++ b/grub-core/android/android_bcb.c<br>
@@ -0,0 +1,163 @@<br>
+/* android_bcb.c - module for interacting with the android bootloader cont=
rol block */<br>
+/*<br>
+ *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
+ *=C2=A0 Copyright (C) 2016=C2=A0 Free Software Foundation, Inc.<br>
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
nses/</a>&gt;.<br>
+ */<br>
+<br>
+#include &lt;stddef.h&gt;<br>
+<br>
+#include &lt;grub/dl.h&gt;<br>
+#include &lt;grub/env.h&gt;<br>
+#include &lt;grub/disk.h&gt;<br>
+<br>
+GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
+<br>
+/* Definition of struct bootloader message from <a href=3D"https://android=
.googlesource.com/platform/bootable/recovery/+/9d72d4175b06a70c64c8867ff65b=
3c4c2181c9a9/bootloader.h#20" rel=3D"noreferrer" target=3D"_blank">https://=
android.googlesource.com/platform/bootable/recovery/+/9d72d4175b06a70c64c88=
67ff65b3c4c2181c9a9/bootloader.h#20</a><br>
+ * Available under the following copyright and terms:<br>
+ *<br>
+ * Copyright (C) 2008 The Android Open Source Project<br>
+ *<br>
+ * Licensed under the Apache License, Version 2.0 (the &quot;License&quot;=
);<br>
+ * you may not use this file except in compliance with the License.<br>
+ * You may obtain a copy of the License at<br>
+ *<br>
+ *=C2=A0 =C2=A0 =C2=A0 <a href=3D"http://www.apache.org/licenses/LICENSE-2=
.0" rel=3D"noreferrer" target=3D"_blank">http://www.apache.org/licenses/LIC=
ENSE-2.0</a><br>
+ *<br>
+ * Unless required by applicable law or agreed to in writing, software<br>
+ * distributed under the License is distributed on an &quot;AS IS&quot; BA=
SIS,<br>
+ * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied=
.<br>
+ * See the License for the specific language governing permissions and<br>
+ * limitations under the License.<br>
+ */<br>
+struct bootloader_message<br>
+{<br>
+=C2=A0 char command[32];<br>
+=C2=A0 char status[32];<br>
+=C2=A0 char recovery[768];<br>
+=C2=A0 // The &#39;recovery&#39; field used to be 1024 bytes.=C2=A0 It has=
 only ever<br>
+=C2=A0 // been used to store the recovery command line, so 768 bytes<br>
+=C2=A0 // should be plenty.=C2=A0 We carve off the last 256 bytes to store=
 the<br>
+=C2=A0 // stage string (for multistage packages) and possible future<br>
+=C2=A0 // expansion.<br>
+=C2=A0 char stage[32];<br>
+=C2=A0 char slot_suffix[32];<br>
+=C2=A0 char reserved[192];<br>
+} GRUB_PACKED;<br>
+<br>
+struct bcb_state<br>
+{<br>
+=C2=A0 grub_disk_t disk;<br>
+=C2=A0 char internal_write;<br>
+=C2=A0 struct bootloader_message msg;<br>
+};<br>
+<br>
+static struct bcb_state state =3D { 0 };<br>
+<br>
+#define SET_FIELD(field) \<br>
+=C2=A0 state.msg. field[sizeof state.msg. field - 1] =3D &#39;\0&#39;; \<b=
r>
+=C2=A0 grub_env_set (&quot;android_bcb_&quot; #field, state.msg. field)<br=
>
+<br>
+static void open_disk (const char *name) {<br>
+=C2=A0 if (state.disk) {<br>
+=C2=A0 =C2=A0 grub_disk_close (state.disk);<br>
+=C2=A0 }<br>
+<br>
+=C2=A0 state.disk =3D grub_disk_open (name);<br>
+=C2=A0 if (state.disk) {<br>
+=C2=A0 =C2=A0 grub_err_t err =3D grub_disk_read (state.disk, 0, 0, sizeof =
state.msg,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;state.msg);=
<br>
+=C2=A0 =C2=A0 if (err) {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_disk_close (state.disk);<br>
+=C2=A0 =C2=A0 =C2=A0 state.disk =3D 0;<br>
+=C2=A0 =C2=A0 } else {<br>
+=C2=A0 =C2=A0 =C2=A0 state.internal_write =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 SET_FIELD (command);<br>
+=C2=A0 =C2=A0 =C2=A0 SET_FIELD (status);<br>
+=C2=A0 =C2=A0 =C2=A0 SET_FIELD (recovery);<br>
+=C2=A0 =C2=A0 =C2=A0 SET_FIELD (stage);<br>
+=C2=A0 =C2=A0 =C2=A0 SET_FIELD (slot_suffix);<br>
+=C2=A0 =C2=A0 =C2=A0 state.internal_write =3D 0;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 }<br>
+}<br>
+<br>
+#define MAYBE_UPDATE_FIELD(field) \<br>
+=C2=A0 do { if (!grub_strcmp (var-&gt;name, &quot;android_bcb_&quot; #fiel=
d)) \<br>
+=C2=A0 =C2=A0 { \<br>
+=C2=A0 =C2=A0 =C2=A0 grub_memcpy (state.msg. field, val, sizeof state.msg.=
 field - 1); \<br>
+=C2=A0 =C2=A0 =C2=A0 state.msg. field[sizeof state.msg. field - 1] =3D &#3=
9;\0&#39;; \<br>
+=C2=A0 =C2=A0 =C2=A0 grub_disk_write (state.disk, 0, \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0offsetof (struct bootloader_message, field), \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0sizeof state.msg. field, state.msg. field); \<br>
+=C2=A0 =C2=A0 } } while (0)<br>
+<br>
+static char *handle_write (struct grub_env_var *var,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0const char *val)<br>
+{<br>
+=C2=A0 if (!grub_strcmp (var-&gt;name, &quot;android_bcb_disk&quot;))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 open_disk (val);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!state.disk)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_print_error ();<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else if (state.disk &amp;&amp; !state.internal_write)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 MAYBE_UPDATE_FIELD (command);<br>
+=C2=A0 =C2=A0 =C2=A0 MAYBE_UPDATE_FIELD (status);<br>
+=C2=A0 =C2=A0 =C2=A0 MAYBE_UPDATE_FIELD (recovery);<br>
+=C2=A0 =C2=A0 =C2=A0 MAYBE_UPDATE_FIELD (stage);<br>
+=C2=A0 =C2=A0 =C2=A0 MAYBE_UPDATE_FIELD (slot_suffix);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return grub_strdup (val);<br>
+}<br>
+<br>
+GRUB_MOD_INIT(android_bcb)<br>
+{<br>
+=C2=A0 const char *disk =3D grub_env_get (&quot;android_bcb_disk&quot;);<b=
r>
+=C2=A0 if (disk)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 open_disk (disk);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!state.disk)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_print_error ();<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (!grub_register_variable_hook (&quot;android_bcb_disk&quot;, 0, =
handle_write))<br>
+=C2=A0 =C2=A0 grub_print_error ();<br>
+=C2=A0 if (grub_register_variable_hook (&quot;android_bcb_command&quot;, 0=
, handle_write))<br>
+=C2=A0 =C2=A0 grub_print_error ();<br>
+=C2=A0 if (grub_register_variable_hook (&quot;android_bcb_status&quot;, 0,=
 handle_write))<br>
+=C2=A0 =C2=A0 grub_print_error ();<br>
+=C2=A0 if (grub_register_variable_hook (&quot;android_bcb_recovery&quot;, =
0, handle_write))<br>
+=C2=A0 =C2=A0 grub_print_error ();<br>
+=C2=A0 if (grub_register_variable_hook (&quot;android_bcb_stage&quot;, 0, =
handle_write))<br>
+=C2=A0 =C2=A0 grub_print_error ();<br>
+=C2=A0 if (grub_register_variable_hook (&quot;android_bcb_slot_suffix&quot=
;, 0, handle_write))<br>
+=C2=A0 =C2=A0 grub_print_error ();<br>
+}<br>
+<br>
+GRUB_MOD_FINI(android_bcb)<br>
+{<br>
+=C2=A0 grub_register_variable_hook (&quot;android_bcb_disk&quot;, 0, 0);<b=
r>
+=C2=A0 grub_register_variable_hook (&quot;android_bcb_command&quot;, 0, 0)=
;<br>
+=C2=A0 grub_register_variable_hook (&quot;android_bcb_status&quot;, 0, 0);=
<br>
+=C2=A0 grub_register_variable_hook (&quot;android_bcb_recovery&quot;, 0, 0=
);<br>
+=C2=A0 grub_register_variable_hook (&quot;android_bcb_stage&quot;, 0, 0);<=
br>
+=C2=A0 grub_register_variable_hook (&quot;android_bcb_slot_suffix&quot;, 0=
, 0);<br>
+<br>
+=C2=A0 if (state.disk)<br>
+=C2=A0 =C2=A0 grub_disk_close (state.disk);<br>
+}<br>
--<br>
2.7.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a1146e17c784d30052aa9cfc4--

