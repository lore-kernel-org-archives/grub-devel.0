Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZuWKe-0008Bo-87
	for mharc-grub-devel@gnu.org; Thu, 05 Nov 2015 21:00:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55742)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1ZuWKX-0008Az-Gr
	for grub-devel@gnu.org; Thu, 05 Nov 2015 21:00:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1ZuWKV-0007nY-Bl
	for grub-devel@gnu.org; Thu, 05 Nov 2015 21:00:41 -0500
Received: from mail-yk0-x231.google.com ([2607:f8b0:4002:c07::231]:36436)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1ZuWKV-0007nU-0t
	for grub-devel@gnu.org; Thu, 05 Nov 2015 21:00:39 -0500
Received: by ykba4 with SMTP id a4so165710752ykb.3
	for <grub-devel@gnu.org>; Thu, 05 Nov 2015 18:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=kV7ucqkf+sD9zmiI1GhrHLtlNIeSyzxXjsP9QIVIEck=;
	b=e/wn08ApnW7Qokabx4sAtVE4GrRX/Jou4NQNIMCxIJImBpjencu9uPHXs4kcy68QzJ
	zZGMqjC3rUiCkKu/gBwJKXKaXNEg1O0PSPecJoF5T6gBdw+IQX5KGLIF78cPRozormz4
	4O2h0bI4BSdVwC+DHB0f6gtah9Qvh4lc/WrNs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=kV7ucqkf+sD9zmiI1GhrHLtlNIeSyzxXjsP9QIVIEck=;
	b=dvoR02lIVgFMIZUCAC3xXmiMcv62JbpYDIGksWylT+fI4bVikTJ1el2ucgjicjtMPw
	+kCrqHg8SxhgnG3xbU6q4LF/R8YXaQKP5T2wMeP3/PiBeYQ0TDfgZhq/Xa7vL02ulyhV
	//pM5iaoNXpiHmYXj2IunWGqHKYgFc3f5Z7IxWDtWaciABwqr/RXBBAdJw1U5ZZNmTly
	Qw91HoDFNzOtwn16F+jhdFWI3y/oVXIdXnIgyzV5ubTHGQ3U/HTMyBknYnLA41YvLekD
	394Kr8B+zOaiC3LnLcB671krvq3195jQ+0tub68qkjfLI9POwLV+9G9cRGRuJNTupzIO
	zFJg==
X-Gm-Message-State: ALoCoQkknlTm933QcrHmOiIjw50ctS9AaVsXTJAt2prFFtUz2nv79tssmckeLLBwWb/6kb7FXgem
MIME-Version: 1.0
X-Received: by 10.129.72.151 with SMTP id v145mr10657719ywa.330.1446775238158; 
	Thu, 05 Nov 2015 18:00:38 -0800 (PST)
Received: by 10.129.113.84 with HTTP; Thu, 5 Nov 2015 18:00:38 -0800 (PST)
In-Reply-To: <CAKCeAn-6deosYohUDGnwR6JimC7YWhOzFJi=ovyJ=14GJn2QeA@mail.gmail.com>
References: <CAA0a8nXjwS-uRZnTsVL4_-k_N=_USkJ+_19SJrv8Wic6HdmWvg@mail.gmail.com>
	<CAKCeAn8DGnLv41=06=mQ7kA0wp=E7_nRWKq9TK7Hf16PB4M_iA@mail.gmail.com>
	<CAA0a8nUtS1TQBPpY2qaRfz3KmrwSFWZJDCWBCu9rAXn424E4oQ@mail.gmail.com>
	<563999B9.7020108@gmail.com>
	<CAKCeAn-6deosYohUDGnwR6JimC7YWhOzFJi=ovyJ=14GJn2QeA@mail.gmail.com>
Date: Thu, 5 Nov 2015 18:00:38 -0800
Message-ID: <CALrw=nFgzf9Ymbrm2S7LHy2R_2h+xP2X8pibc9CjGZ=VSnd+fw@mail.gmail.com>
Subject: Re: Grub get and set efi variables
From: Ignat Korchagin <ignat@cloudflare.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c07::231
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
X-List-Received-Date: Fri, 06 Nov 2015 02:00:46 -0000

Actually, I submitted similar patch recently as well. It provides read
function for variables and accepts a hint on how to process them. The
original patch is here:
https://lists.gnu.org/archive/html/grub-devel/2015-09/msg00043.html.

Probably, I forgot to enable plain-text mode, so it got there as a
binary attachment. I will repeat it here for convenience.

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 9764cd2..49fa3ec 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -728,6 +728,12 @@ module =3D {
 };

 module =3D {
+  name =3D efivar;
+  efi =3D commands/efi/efivar.c;
+  enable =3D efi;
+};
+
+module =3D {
   name =3D blocklist;
   common =3D commands/blocklist.c;
 };
diff --git a/grub-core/commands/efi/efivar.c b/grub-core/commands/efi/efiva=
r.c
new file mode 100644
index 0000000..ca206eb
--- /dev/null
+++ b/grub-core/commands/efi/efivar.c
@@ -0,0 +1,146 @@
+/* efivar.c - Read EFI global variables. */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2015 Free Software Foundation, Inc.
+ *  Copyright (C) 2015 CloudFlare, Inc.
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
+#include <grub/mm.h>
+#include <grub/misc.h>
+#include <grub/efi/api.h>
+#include <grub/efi/efi.h>
+#include <grub/extcmd.h>
+#include <grub/env.h>
+
+GRUB_MOD_LICENSE ("GPLv3+");
+
+static const struct grub_arg_option options[] =3D {
+  {"type", 't', GRUB_ARG_OPTION_OPTIONAL, N_("Parse EFI_VAR as
specific type (hex, uint8, string). Default: hex."), N_("TYPE"),
ARG_TYPE_STRING},
+  {0, 0, 0, 0, 0, 0}
+};
+
+enum efi_var_type
+  {
+    EFI_VAR_STRING =3D 0,
+    EFI_VAR_UINT8,
+    EFI_VAR_HEX,
+    EFI_VAR_INVALID =3D -1
+  };
+
+static enum efi_var_type
+parse_efi_var_type (const char *type)
+{
+  if (!grub_strncmp (type, "string", sizeof("string")))
+    return EFI_VAR_STRING;
+
+  if (!grub_strncmp (type, "uint8", sizeof("uint8")))
+    return EFI_VAR_UINT8;
+
+  if (!grub_strncmp (type, "hex", sizeof("hex")))
+    return EFI_VAR_HEX;
+
+  return EFI_VAR_INVALID;
+}
+
+static grub_err_t
+grub_cmd_get_efi_var (struct grub_extcmd_context *ctxt,
+  int argc, char **args)
+{
+  struct grub_arg_list *state =3D ctxt->state;
+  grub_err_t status;
+  void *efi_var =3D NULL;
+  grub_size_t efi_var_size =3D 0;
+  enum efi_var_type efi_type =3D EFI_VAR_HEX;
+  grub_efi_guid_t global =3D GRUB_EFI_GLOBAL_VARIABLE_GUID;
+  char *env_var =3D NULL;
+  grub_size_t i;
+
+  if (2 !=3D argc)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("two arguments expected")=
);
+
+  if (state[0].set)
+    efi_type =3D parse_efi_var_type (state[0].arg);
+
+  if (EFI_VAR_INVALID =3D=3D efi_type)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid EFI variable typ=
e"));
+
+  efi_var =3D grub_efi_get_variable (args[0], &global, &efi_var_size);
+  if (!efi_var || !efi_var_size)
+    status =3D grub_error (GRUB_ERR_READ_ERROR, N_("cannot read variable")=
);
+
+  switch (efi_type)
+  {
+    case EFI_VAR_STRING:
+      env_var =3D grub_malloc (efi_var_size + 1);
+      if (!env_var)
+        {
+          status =3D grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory=
"));
+          break;
+        }
+      grub_memcpy(env_var, efi_var, efi_var_size);
+      env_var[efi_var_size] =3D '\0';
+      break;
+
+    case EFI_VAR_UINT8:
+      env_var =3D grub_malloc (4);
+      if (!env_var)
+        {
+          status =3D grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory=
"));
+          break;
+        }
+      grub_snprintf (env_var, 4, "%u", *((grub_uint8_t *)efi_var));
+      break;
+
+    case EFI_VAR_HEX:
+      env_var =3D grub_malloc (efi_var_size * 2 + 1);
+      if (!env_var)
+        {
+          status =3D grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory=
"));
+          break;
+        }
+      for (i =3D 0; i < efi_var_size; i++)
+        grub_snprintf (env_var + (i * 2), 3, "%02x", ((grub_uint8_t
*)efi_var)[i]);
+      break;
+
+    default:
+      status =3D grub_error (GRUB_ERR_BUG, N_("should not happen (bug
in module?)"));
+  }
+
+  status =3D grub_env_set (args[1], env_var);
+
+  if (env_var)
+    grub_free (env_var);
+
+  if (efi_var)
+    grub_free (efi_var);
+
+  return status;
+}
+
+static grub_extcmd_t cmd =3D NULL;
+
+GRUB_MOD_INIT (efivar)
+{
+  cmd =3D grub_register_extcmd ("get_efivar", grub_cmd_get_efi_var, 0,
N_("[-t TYPE] EFI_VAR ENV_VAR"),
+ N_("Read EFI variable and put its contents in environment
variable."), options);
+}
+
+GRUB_MOD_FINI (efivar)
+{
+  if (cmd)
+    grub_unregister_extcmd (cmd);
+}


On Thu, Nov 5, 2015 at 10:25 AM, SevenBits <sevenbitstech@gmail.com> wrote:
> On Wednesday, November 4, 2015, Andrei Borzenkov <arvidjaar@gmail.com>
> wrote:
>>
>> 04.11.2015 02:05, Mat Troi =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>
>>> Hi SevenBits,
>>>
>>> Thanks for letting me know.  Out of curiosity, any particular reason wh=
y
>>> this patch did not get merged?  It looks to be a useful feature.
>>>
>>
>> First, this patch was reverse patch :)
>
>
> Yeah, I think I had accidentally passed the arguments to the diff command=
 in
> the wrong order.
>
>>
>>
>> I am not convinced making it easy to set EFI variable from within GRUB i=
s
>> good thing, because there are known reports about systems rendered
>> unbootable by writing too much into EFI flash. What is your use case tha=
t
>> absolutely requires setting EFI variables? How are you going to implemen=
t it
>> on other platforms?
>
>
> I should probably note that I wrote this patch for a specific project of
> mine which required the ability to read UEFI variables. I added in write
> functionality for good measure because I could. But I agree, this would o=
nly
> encourage tinkering and users messing with their systems and potentially
> bricking it, which would of course be blamed on GRUB.
>
>>
>>
>> Reading does not harm and may be useful, but then it should provide
>> generic interface to access arbitrary vendor namespace, not only EFI glo=
bal
>> variables, and handle arbitrary binary data, even if initial implementat=
ion
>> handles only subset of them. Once someone starts to use it changing it w=
ill
>> be much more difficult.
>>
>> Maybe it should take hints how to interpret variable values, or have
>> format option akin to printf.
>
>
> I would be happy to resume work on this, and debase it on the current cod=
e,
> if GRUB has a clear need for such functionality. I would prefer to have i=
t
> be clear what the patch should consist of, though.
>
> A key question would be how to e.g. handle arbitrary data stored in
> variables if it is not something easily represent able like a string. Rig=
ht
> now, the patch stores it's value into an environment variable specified b=
y
> the user. Unless the powers that be think otherwise, I think this is the
> best way to go.
>
>>
>>
>>> Thanks,
>>> Mat
>>>
>>> On Tue, Nov 3, 2015 at 12:12 PM, SevenBits <sevenbitstech@gmail.com>
>>> wrote:
>>>
>>>> On Tuesday, November 3, 2015, Mat Troi <mattroisang@gmail.com> wrote:
>>>>
>>>>> Hi,
>>>>>
>>>>> Searching through google, I see there was an email thread to add a
>>>>> patch
>>>>> for getting and setting efi variable in GRUB2.
>>>>> https://lists.gnu.org/archive/html/grub-devel/2013-11/msg00328.html
>>>>>
>>>>> However, looking at the tree, it doesn't look like this patch was
>>>>> added,
>>>>> am I missing something?  Does anyone know if we have command to get/s=
et
>>>>> efi
>>>>> variables in GRUB2?
>>>>>
>>>>>
>>>>>
>>>>> http://git.savannah.gnu.org/gitweb/?p=3Dgrub.git;a=3Dtree;f=3Dgrub-co=
re/commands/efi;h=3D005fd2efc9a2eede2a1eb1cab8081c360219107b;hb=3DHEAD
>>>>>
>>>>>
>>>> I'm the author of that patch. No, it was never merged into the tree. A=
s
>>>> far as I know, there is no equivalent functionality; GRUB does not
>>>> support
>>>> this feature.
>>>>
>>>>
>>>>> Thanks,
>>>>> Mat
>>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>>
>>>
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

