Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aQ1qN-0004q0-3r
	for mharc-grub-devel@gnu.org; Sun, 31 Jan 2016 18:55:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33506)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aQ1qI-0004pq-MF
	for grub-devel@gnu.org; Sun, 31 Jan 2016 18:55:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aQ1qF-00039s-8X
	for grub-devel@gnu.org; Sun, 31 Jan 2016 18:55:42 -0500
Received: from sub5.mail.dreamhost.com ([208.113.200.129]:40037
	helo=homiemail-a43.g.dreamhost.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aQ1qE-00039W-Rf
	for grub-devel@gnu.org; Sun, 31 Jan 2016 18:55:39 -0500
Received: from homiemail-a43.g.dreamhost.com (localhost [127.0.0.1])
	by homiemail-a43.g.dreamhost.com (Postfix) with ESMTP id AC8608C05F;
	Sun, 31 Jan 2016 15:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=shealevy.com; h=
	mime-version:content-type:date:from:to:cc:subject:in-reply-to
	:references:message-id; s=shealevy.com; bh=UjIEmoDcQ2/PbSR2EDbx9
	pTMwgI=; b=mRbp13Rmx2DiYVnY+Qmjfuy4S9cFbpgBQFt6jUOQvNxLrNGWb8FFj
	u1NNEVnyVokIkUZhU3L2ZnnlcGwjNDJTHyfTJSWZ+zgW9zlTXSZOHHP/vuwGe4lZ
	7dtEbTFcnUGn3Ju5ihutABrTvQy8+Sh4PIBzS2lyAgtfFhFnCVAHYM=
Received: from webmail.shealevy.com (caiajhbihbdd.dreamhost.com
	[208.97.187.133]) (Authenticated sender: shea@shealevy.com)
	by homiemail-a43.g.dreamhost.com (Postfix) with ESMTPA id A5A3C8C057;
	Sun, 31 Jan 2016 15:55:37 -0800 (PST)
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="=_e76a187206e056442c5ac97c7ab03b0e"
Date: Sun, 31 Jan 2016 18:55:37 -0500
From: Shea Levy <shea@shealevy.com>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] Add module for interacting with the android bootloader
	control block
In-Reply-To: <CAEaD8JM9JQVg9M3ZwZoqEfCW500PUb-4X7QHCQkfk4rEt40RPQ@mail.gmail.com>
References: <1454281263-19141-1-git-send-email-shea@shealevy.com>
	<CAEaD8JM9JQVg9M3ZwZoqEfCW500PUb-4X7QHCQkfk4rEt40RPQ@mail.gmail.com>
Message-ID: <b9fc6169faddc26fd25aec34699aa407@shealevy.com>
X-Sender: shea@shealevy.com
User-Agent: Roundcube Webmail/0.8.2
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
	[fuzzy]
X-Received-From: 208.113.200.129
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Sun, 31 Jan 2016 23:55:45 -0000

--=_e76a187206e056442c5ac97c7ab03b0e
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=20

Android systems use a so-called "bootloader control block" to
coordinate between the bootloader and the recovery system (which handles
factory resets, system updates, firmware updates, etc.). The BCB is
traditionally either an MTD device or an eMMC partition, and it contains
a struct bootloader_message directly on the device/partition. The
recovery system will write a message into the control block, which the
bootloader is then meant to check to see if it should boot into recovery
mode or normal mode (the idea being that the control block is only
cleared once recovery is finished, ensuring fault-tolerance; if the
device is powered off mid-update, it will boot back into the same
recovery mode).=20

This module exports the bcb fields as env variables.
First the user sets android_bcb_disk to the partition containing the BCB
(I don't know how to support MTDs yet but I only deal with x86). Then
variables such as android_bcb_command and android_bcb_recovery can be
checked and used to determine which mode to boot into. They can also, if
necessary, be modified by setting the variables in question. The typical
use case will probably be to check if there is a recovery command
present and if so boot into recovery mode.=20

Does that explain enough?


Thanks,
Shea=20

On 2016-01-31 18:41, Vladimir 'phcoder' Serbinenko
wrote:=20

> Sorry but I don't quite understand what this module is for.
Can you please give an example of how it's used both in original context
and in GRUB. I have couple of style comments as well but clarifying the
usecase first is important.=20
>=20
> Le lun. 1 f=C3=A9vr. 2016 00:01, Shea Levy
<shea@shealevy.com> a =C3=A9crit :=20
>=20
>> ---
>> grub-core/Makefile.core.def
| 5 ++
>> grub-core/android/android_bcb.c | 163
++++++++++++++++++++++++++++++++++++++++
>> 2 files changed, 168
insertions(+)
>> create mode 100644 grub-core/android/android_bcb.c
>>

>> diff --git a/grub-core/Makefile.core.def
b/grub-core/Makefile.core.def
>> index 0cc40bb..b045ea4 100644
>> ---
a/grub-core/Makefile.core.def
>> +++ b/grub-core/Makefile.core.def
>> @@
-2327,3 +2327,8 @@ module =3D {
>> common =3D loader/i386/xen_file64.c;
>>
extra_dist =3D loader/i386/xen_fileXX.c;
>> };
>> +
>> +module =3D {
>> +
name =3D android_bcb;
>> + common =3D android/android_bcb.c;
>> +};
>> diff
--git a/grub-core/android/android_bcb.c
b/grub-core/android/android_bcb.c
>> new file mode 100644
>> index
0000000..db49446
>> --- /dev/null
>> +++
b/grub-core/android/android_bcb.c
>> @@ -0,0 +1,163 @@
>> +/*
android_bcb.c - module for interacting with the android bootloader
control block */
>> +/*
>> + * GRUB -- GRand Unified Bootloader
>> + *
Copyright (C) 2016 Free Software Foundation, Inc.
>> + *
>> + * GRUB is
free software: you can redistribute it and/or modify
>> + * it under the
terms of the GNU General Public License as published by
>> + * the Free
Software Foundation, either version 3 of the License, or
>> + * (at your
option) any later version.
>> + *
>> + * GRUB is distributed in the hope
that it will be useful,
>> + * but WITHOUT ANY WARRANTY; without even
the implied warranty of
>> + * MERCHANTABILITY or FITNESS FOR A
PARTICULAR PURPOSE. See the
>> + * GNU General Public License for more
details.
>> + *
>> + * You should have received a copy of the GNU
General Public License
>> + * along with GRUB. If not, see
<http://www.gnu.org/licenses/ [1]>.
>> + */
>> +
>> +#include
<stddef.h>
>> +
>> +#include <grub/dl.h>
>> +#include <grub/env.h>
>>
+#include <grub/disk.h>
>> +
>> +GRUB_MOD_LICENSE ("GPLv3+");
>> +
>>
+/* Definition of struct bootloader message from
https://android.googlesource.com/platform/bootable/recovery/+/9d72d4175b0=
6a70c64c8867ff65b3c4c2181c9a9/bootloader.h#20
[2]
>> + * Available under the following copyright and terms:
>> + *
>>
+ * Copyright (C) 2008 The Android Open Source Project
>> + *
>> + *
Licensed under the Apache License, Version 2.0 (the "License");
>> + *
you may not use this file except in compliance with the License.
>> + *
You may obtain a copy of the License at
>> + *
>> + *
http://www.apache.org/licenses/LICENSE-2.0 [3]
>> + *
>> + * Unless
required by applicable law or agreed to in writing, software
>> + *
distributed under the License is distributed on an "AS IS" BASIS,
>> + *
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or
implied.
>> + * See the License for the specific language governing
permissions and
>> + * limitations under the License.
>> + */
>> +struct
bootloader_message
>> +{
>> + char command[32];
>> + char status[32];
>>
+ char recovery[768];
>> + // The 'recovery' field used to be 1024
bytes. It has only ever
>> + // been used to store the recovery command
line, so 768 bytes
>> + // should be plenty. We carve off the last 256
bytes to store the
>> + // stage string (for multistage packages) and
possible future
>> + // expansion.
>> + char stage[32];
>> + char
slot_suffix[32];
>> + char reserved[192];
>> +} GRUB_PACKED;
>> +
>>
+struct bcb_state
>> +{
>> + grub_disk_t disk;
>> + char
internal_write;
>> + struct bootloader_message msg;
>> +};
>> +
>>
+static struct bcb_state state =3D { 0 };
>> +
>> +#define
SET_FIELD(field)=20
>> + state.msg. field[sizeof state.msg. field - 1] =3D
'';=20
>> + grub_env_set ("android_bcb_" #field, state.msg. field)
>> +
>>
+static void open_disk (const char *name) {
>> + if (state.disk) {
>> +
grub_disk_close (state.disk);
>> + }
>> +
>> + state.disk =3D
grub_disk_open (name);
>> + if (state.disk) {
>> + grub_err_t err =3D
grub_disk_read (state.disk, 0, 0, sizeof state.msg,
>> + &state.msg);
>>
+ if (err) {
>> + grub_disk_close (state.disk);
>> + state.disk =3D 0;
>>
+ } else {
>> + state.internal_write =3D 1;
>> + SET_FIELD (command);
>> +
SET_FIELD (status);
>> + SET_FIELD (recovery);
>> + SET_FIELD
(stage);
>> + SET_FIELD (slot_suffix);
>> + state.internal_write =3D 0;
>>
+ }
>> + }
>> +}
>> +
>> +#define MAYBE_UPDATE_FIELD(field)=20
>> + do {
if (!grub_strcmp (var->name, "android_bcb_" #field))=20
>> + {=20
>> +
grub_memcpy (state.msg. field, val, sizeof state.msg. field - 1);=20
>> +
state.msg. field[sizeof state.msg. field - 1] =3D '';=20
>> +
grub_disk_write (state.disk, 0,=20
>> + offsetof (struct
bootloader_message, field),=20
>> + sizeof state.msg. field, state.msg.
field);=20
>> + } } while (0)
>> +
>> +static char *handle_write (struct
grub_env_var *var,
>> + const char *val)
>> +{
>> + if (!grub_strcmp
(var->name, "android_bcb_disk"))
>> + {
>> + open_disk (val);
>> + if
(!state.disk)
>> + grub_print_error ();
>> + }
>> + else if (state.disk
&& !state.internal_write)
>> + {
>> + MAYBE_UPDATE_FIELD (command);
>> +
MAYBE_UPDATE_FIELD (status);
>> + MAYBE_UPDATE_FIELD (recovery);
>> +
MAYBE_UPDATE_FIELD (stage);
>> + MAYBE_UPDATE_FIELD (slot_suffix);
>> +
}
>> +
>> + return grub_strdup (val);
>> +}
>> +
>>
+GRUB_MOD_INIT(android_bcb)
>> +{
>> + const char *disk =3D grub_env_get
("android_bcb_disk");
>> + if (disk)
>> + {
>> + open_disk (disk);
>> +
if (!state.disk)
>> + grub_print_error ();
>> + }
>> +
>> + if
(!grub_register_variable_hook ("android_bcb_disk", 0, handle_write))
>>
+ grub_print_error ();
>> + if (grub_register_variable_hook
("android_bcb_command", 0, handle_write))
>> + grub_print_error ();
>> +
if (grub_register_variable_hook ("android_bcb_status", 0,
handle_write))
>> + grub_print_error ();
>> + if
(grub_register_variable_hook ("android_bcb_recovery", 0,
handle_write))
>> + grub_print_error ();
>> + if
(grub_register_variable_hook ("android_bcb_stage", 0, handle_write))
>>
+ grub_print_error ();
>> + if (grub_register_variable_hook
("android_bcb_slot_suffix", 0, handle_write))
>> + grub_print_error
();
>> +}
>> +
>> +GRUB_MOD_FINI(android_bcb)
>> +{
>> +
grub_register_variable_hook ("android_bcb_disk", 0, 0);
>> +
grub_register_variable_hook ("android_bcb_command", 0, 0);
>> +
grub_register_variable_hook ("android_bcb_status", 0, 0);
>> +
grub_register_variable_hook ("android_bcb_recovery", 0, 0);
>> +
grub_register_variable_hook ("android_bcb_stage", 0, 0);
>> +
grub_register_variable_hook ("android_bcb_slot_suffix", 0, 0);
>> +
>> +
if (state.disk)
>> + grub_disk_close (state.disk);
>> +}
>> --
>>
2.7.0
>>=20
>> _______________________________________________
>>
Grub-devel mailing list
>> Grub-devel@gnu.org
>>
https://lists.gnu.org/mailman/listinfo/grub-devel [4]




Links:
------
[1] http://www.gnu.org/licenses/
[2]
https://android.googlesource.com/platform/bootable/recovery/+/9d72d4175b0=
6a70c64c8867ff65b3c4c2181c9a9/bootloader.h#20
[3]
http://www.apache.org/licenses/LICENSE-2.0
[4]
https://lists.gnu.org/mailman/listinfo/grub-devel

--=_e76a187206e056442c5ac97c7ab03b0e
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html; charset=UTF-8

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN">
<html><body style=3D'font-family: Verdana,Geneva,sans-serif'>
<p>Android systems use a so-called "bootloader control block" to coordinate=
 between the bootloader and the recovery system (which handles factory rese=
ts, system updates, firmware updates, etc.). The BCB is traditionally eithe=
r an MTD device or an eMMC partition, and it contains a struct bootloader_m=
essage directly on the device/partition. The recovery system will write a m=
essage into the control block, which the bootloader is then meant to check =
to see if it should boot into recovery mode or normal mode (the idea being =
that the control block is only cleared once recovery is finished, ensuring =
fault-tolerance; if the device is powered off mid-update, it will boot back=
 into the same recovery mode).</p>
<p>This module exports the bcb fields as env variables. First the user sets=
 android_bcb_disk to the partition containing the BCB (I don't know how to =
support MTDs yet but I only deal with x86). Then variables such as android_=
bcb_command and android_bcb_recovery can be checked and used to determine w=
hich mode to boot into. They can also, if necessary, be modified by setting=
 the variables in question. The typical use case will probably be to check =
if there is a recovery command present and if so boot into recovery mode.</=
p>
<p>Does that explain enough?</p>
<p>Thanks,<br />Shea</p>
<p>On 2016-01-31 18:41, Vladimir 'phcoder' Serbinenko wrote:</p>
<blockquote type=3D"cite" style=3D"padding-left:5px; border-left:#1010ff 2p=
x solid; margin-left:5px; width:100%"><!-- html ignored --><!-- head ignore=
d --><!-- meta ignored -->
<p dir=3D"ltr">Sorry but I don't quite understand what this module is for=
=2E Can you please give an example of how it's used both in original contex=
t and in GRUB. I have couple of style comments as well but clarifying the u=
secase first is important.</p>
<br />
<div class=3D"gmail_quote">
<div dir=3D"ltr">Le&nbsp;lun. 1 f&eacute;vr. 2016 00:01,&nbsp;Shea Levy &lt=
;<a href=3D"mailto:shea@shealevy.com">shea@shealevy.com</a>&gt; a &eacute;c=
rit&nbsp;:</div>
<blockquote class=3D"gmail_quote" style=3D"margin: 0  0  0  .8ex; border-le=
ft: 1px  #ccc  solid; padding-left: 1ex;">---<br /> &nbsp;grub-core/Makefil=
e.core.def&nbsp; &nbsp; &nbsp;|&nbsp; &nbsp;5 ++<br /> &nbsp;grub-core/andr=
oid/android_bcb.c | 163 ++++++++++++++++++++++++++++++++++++++++<br /> &nbs=
p;2 files changed, 168 insertions(+)<br /> &nbsp;create mode 100644 grub-co=
re/android/android_bcb.c<br /><br /> diff --git a/grub-core/Makefile.core=
=2Edef b/grub-core/Makefile.core.def<br /> index 0cc40bb..b045ea4 100644<br=
 /> --- a/grub-core/Makefile.core.def<br /> +++ b/grub-core/Makefile.core=
=2Edef<br /> @@ -2327,3 +2327,8 @@ module =3D {<br /> &nbsp; &nbsp;common =
=3D loader/i386/xen_file64.c;<br /> &nbsp; &nbsp;extra_dist =3D loader/i386=
/xen_fileXX.c;<br /> &nbsp;};<br /> +<br /> +module =3D {<br /> +&nbsp; nam=
e =3D android_bcb;<br /> +&nbsp; common =3D android/android_bcb.c;<br /> +}=
;<br /> diff --git a/grub-core/android/android_bcb.c b/grub-core/android/an=
droid_bcb.c<br /> new file mode 100644<br /> index 0000000..db49446<br /> -=
-- /dev/null<br /> +++ b/grub-core/android/android_bcb.c<br /> @@ -0,0 +1,1=
63 @@<br /> +/* android_bcb.c - module for interacting with the android boo=
tloader control block */<br /> +/*<br /> + *&nbsp; GRUB&nbsp; --&nbsp; GRan=
d Unified Bootloader<br /> + *&nbsp; Copyright (C) 2016&nbsp; Free Software=
 Foundation, Inc.<br /> + *<br /> + *&nbsp; GRUB is free software: you can =
redistribute it and/or modify<br /> + *&nbsp; it under the terms of the GNU=
 General Public License as published by<br /> + *&nbsp; the Free Software F=
oundation, either version 3 of the License, or<br /> + *&nbsp; (at your opt=
ion) any later version.<br /> + *<br /> + *&nbsp; GRUB is distributed in th=
e hope that it will be useful,<br /> + *&nbsp; but WITHOUT ANY WARRANTY; wi=
thout even the implied warranty of<br /> + *&nbsp; MERCHANTABILITY or FITNE=
SS FOR A PARTICULAR PURPOSE.&nbsp; See the<br /> + *&nbsp; GNU General Publ=
ic License for more details.<br /> + *<br /> + *&nbsp; You should have rece=
ived a copy of the GNU General Public License<br /> + *&nbsp; along with GR=
UB.&nbsp; If not, see &lt;<a href=3D"http://www.gnu.org/licenses/">http://w=
ww.gnu.org/licenses/</a>&gt;.<br /> + */<br /> +<br /> +#include &lt;stddef=
=2Eh&gt;<br /> +<br /> +#include &lt;grub/dl.h&gt;<br /> +#include &lt;grub=
/env.h&gt;<br /> +#include &lt;grub/disk.h&gt;<br /> +<br /> +GRUB_MOD_LICE=
NSE ("GPLv3+");<br /> +<br /> +/* Definition of struct bootloader message f=
rom <a href=3D"https://android.googlesource.com/platform/bootable/recovery/=
+/9d72d4175b06a70c64c8867ff65b3c4c2181c9a9/bootloader.h#20">https://android=
=2Egooglesource.com/platform/bootable/recovery/+/9d72d4175b06a70c64c8867ff6=
5b3c4c2181c9a9/bootloader.h#20</a><br /> + * Available under the following =
copyright and terms:<br /> + *<br /> + * Copyright (C) 2008 The Android Ope=
n Source Project<br /> + *<br /> + * Licensed under the Apache License, Ver=
sion 2.0 (the "License");<br /> + * you may not use this file except in com=
pliance with the License.<br /> + * You may obtain a copy of the License at=
<br /> + *<br /> + *&nbsp; &nbsp; &nbsp; <a href=3D"http://www.apache.org/l=
icenses/LICENSE-2.0">http://www.apache.org/licenses/LICENSE-2.0</a><br /> +=
 *<br /> + * Unless required by applicable law or agreed to in writing, sof=
tware<br /> + * distributed under the License is distributed on an "AS IS" =
BASIS,<br /> + * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either expre=
ss or implied.<br /> + * See the License for the specific language governin=
g permissions and<br /> + * limitations under the License.<br /> + */<br />=
 +struct bootloader_message<br /> +{<br /> +&nbsp; char command[32];<br /> =
+&nbsp; char status[32];<br /> +&nbsp; char recovery[768];<br /> +&nbsp; //=
 The 'recovery' field used to be 1024 bytes.&nbsp; It has only ever<br /> +=
&nbsp; // been used to store the recovery command line, so 768 bytes<br /> =
+&nbsp; // should be plenty.&nbsp; We carve off the last 256 bytes to store=
 the<br /> +&nbsp; // stage string (for multistage packages) and possible f=
uture<br /> +&nbsp; // expansion.<br /> +&nbsp; char stage[32];<br /> +&nbs=
p; char slot_suffix[32];<br /> +&nbsp; char reserved[192];<br /> +} GRUB_PA=
CKED;<br /> +<br /> +struct bcb_state<br /> +{<br /> +&nbsp; grub_disk_t di=
sk;<br /> +&nbsp; char internal_write;<br /> +&nbsp; struct bootloader_mess=
age msg;<br /> +};<br /> +<br /> +static struct bcb_state state =3D { 0 };<=
br /> +<br /> +#define SET_FIELD(field) \<br /> +&nbsp; state.msg. field[si=
zeof state.msg. field - 1] =3D '\0'; \<br /> +&nbsp; grub_env_set ("android=
_bcb_" #field, state.msg. field)<br /> +<br /> +static void open_disk (cons=
t char *name) {<br /> +&nbsp; if (state.disk) {<br /> +&nbsp; &nbsp; grub_d=
isk_close (state.disk);<br /> +&nbsp; }<br /> +<br /> +&nbsp; state.disk =
=3D grub_disk_open (name);<br /> +&nbsp; if (state.disk) {<br /> +&nbsp; &n=
bsp; grub_err_t err =3D grub_disk_read (state.disk, 0, 0, sizeof state.msg,=
<br /> +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&amp;state=
=2Emsg);<br /> +&nbsp; &nbsp; if (err) {<br /> +&nbsp; &nbsp; &nbsp; grub_d=
isk_close (state.disk);<br /> +&nbsp; &nbsp; &nbsp; state.disk =3D 0;<br />=
 +&nbsp; &nbsp; } else {<br /> +&nbsp; &nbsp; &nbsp; state.internal_write =
=3D 1;<br /> +&nbsp; &nbsp; &nbsp; SET_FIELD (command);<br /> +&nbsp; &nbsp=
; &nbsp; SET_FIELD (status);<br /> +&nbsp; &nbsp; &nbsp; SET_FIELD (recover=
y);<br /> +&nbsp; &nbsp; &nbsp; SET_FIELD (stage);<br /> +&nbsp; &nbsp; &nb=
sp; SET_FIELD (slot_suffix);<br /> +&nbsp; &nbsp; &nbsp; state.internal_wri=
te =3D 0;<br /> +&nbsp; &nbsp; }<br /> +&nbsp; }<br /> +}<br /> +<br /> +#d=
efine MAYBE_UPDATE_FIELD(field) \<br /> +&nbsp; do { if (!grub_strcmp (var-=
&gt;name, "android_bcb_" #field)) \<br /> +&nbsp; &nbsp; { \<br /> +&nbsp; =
&nbsp; &nbsp; grub_memcpy (state.msg. field, val, sizeof state.msg. field -=
 1); \<br /> +&nbsp; &nbsp; &nbsp; state.msg. field[sizeof state.msg. field=
 - 1] =3D '\0'; \<br /> +&nbsp; &nbsp; &nbsp; grub_disk_write (state.disk, =
0, \<br /> +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; =
&nbsp; &nbsp; &nbsp;offsetof (struct bootloader_message, field), \<br /> +&=
nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;=
 &nbsp;sizeof state.msg. field, state.msg. field); \<br /> +&nbsp; &nbsp; }=
 } while (0)<br /> +<br /> +static char *handle_write (struct grub_env_var =
*var,<br /> +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;=
 &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;const char *val)<br /> +{<br /> +&nbsp; =
if (!grub_strcmp (var-&gt;name, "android_bcb_disk"))<br /> +&nbsp; &nbsp; {=
<br /> +&nbsp; &nbsp; &nbsp; open_disk (val);<br /> +&nbsp; &nbsp; &nbsp; i=
f (!state.disk)<br /> +&nbsp; &nbsp; &nbsp; &nbsp; grub_print_error ();<br =
/> +&nbsp; &nbsp; }<br /> +&nbsp; else if (state.disk &amp;&amp; !state.int=
ernal_write)<br /> +&nbsp; &nbsp; {<br /> +&nbsp; &nbsp; &nbsp; MAYBE_UPDAT=
E_FIELD (command);<br /> +&nbsp; &nbsp; &nbsp; MAYBE_UPDATE_FIELD (status);=
<br /> +&nbsp; &nbsp; &nbsp; MAYBE_UPDATE_FIELD (recovery);<br /> +&nbsp; &=
nbsp; &nbsp; MAYBE_UPDATE_FIELD (stage);<br /> +&nbsp; &nbsp; &nbsp; MAYBE_=
UPDATE_FIELD (slot_suffix);<br /> +&nbsp; &nbsp; }<br /> +<br /> +&nbsp; re=
turn grub_strdup (val);<br /> +}<br /> +<br /> +GRUB_MOD_INIT(android_bcb)<=
br /> +{<br /> +&nbsp; const char *disk =3D grub_env_get ("android_bcb_disk=
");<br /> +&nbsp; if (disk)<br /> +&nbsp; &nbsp; {<br /> +&nbsp; &nbsp; &nb=
sp; open_disk (disk);<br /> +&nbsp; &nbsp; &nbsp; if (!state.disk)<br /> +&=
nbsp; &nbsp; &nbsp; &nbsp; grub_print_error ();<br /> +&nbsp; &nbsp; }<br /=
> +<br /> +&nbsp; if (!grub_register_variable_hook ("android_bcb_disk", 0, =
handle_write))<br /> +&nbsp; &nbsp; grub_print_error ();<br /> +&nbsp; if (=
grub_register_variable_hook ("android_bcb_command", 0, handle_write))<br />=
 +&nbsp; &nbsp; grub_print_error ();<br /> +&nbsp; if (grub_register_variab=
le_hook ("android_bcb_status", 0, handle_write))<br /> +&nbsp; &nbsp; grub_=
print_error ();<br /> +&nbsp; if (grub_register_variable_hook ("android_bcb=
_recovery", 0, handle_write))<br /> +&nbsp; &nbsp; grub_print_error ();<br =
/> +&nbsp; if (grub_register_variable_hook ("android_bcb_stage", 0, handle_=
write))<br /> +&nbsp; &nbsp; grub_print_error ();<br /> +&nbsp; if (grub_re=
gister_variable_hook ("android_bcb_slot_suffix", 0, handle_write))<br /> +&=
nbsp; &nbsp; grub_print_error ();<br /> +}<br /> +<br /> +GRUB_MOD_FINI(and=
roid_bcb)<br /> +{<br /> +&nbsp; grub_register_variable_hook ("android_bcb_=
disk", 0, 0);<br /> +&nbsp; grub_register_variable_hook ("android_bcb_comma=
nd", 0, 0);<br /> +&nbsp; grub_register_variable_hook ("android_bcb_status"=
, 0, 0);<br /> +&nbsp; grub_register_variable_hook ("android_bcb_recovery",=
 0, 0);<br /> +&nbsp; grub_register_variable_hook ("android_bcb_stage", 0, =
0);<br /> +&nbsp; grub_register_variable_hook ("android_bcb_slot_suffix", 0=
, 0);<br /> +<br /> +&nbsp; if (state.disk)<br /> +&nbsp; &nbsp; grub_disk_=
close (state.disk);<br /> +}<br /> --<br /> 2.7.0<br /><br /><br /> _______=
________________________________________<br /> Grub-devel mailing list<br /=
><a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br /><a href=
=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.or=
g/mailman/listinfo/grub-devel</a></blockquote>
</div>
</blockquote>
<p>&nbsp;</p>
<div>&nbsp;</div>
</body></html>

--=_e76a187206e056442c5ac97c7ab03b0e--


