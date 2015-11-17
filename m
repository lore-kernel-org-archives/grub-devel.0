Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZyekI-0006lm-5M
	for mharc-grub-devel@gnu.org; Tue, 17 Nov 2015 06:48:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42445)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1ZyekF-0006ku-0k
	for grub-devel@gnu.org; Tue, 17 Nov 2015 06:48:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1ZyekD-00028E-5o
	for grub-devel@gnu.org; Tue, 17 Nov 2015 06:48:18 -0500
Received: from mail-yk0-x231.google.com ([2607:f8b0:4002:c07::231]:33463)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1ZyekC-00027m-WC
	for grub-devel@gnu.org; Tue, 17 Nov 2015 06:48:17 -0500
Received: by ykdv3 with SMTP id v3so6022820ykd.0
	for <grub-devel@gnu.org>; Tue, 17 Nov 2015 03:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=uz0+9R6B0sFHHcwd5WABeOYM8dJyvpXrHOt0ckVgUPA=;
	b=W+b+SUrdnmla9rFPrON2Ch0PJU1T/kmT2ypFvlX9xbKB4fYxWKkuGb2f+DICXW3Q4K
	lphNhlMx23U3rm3BPrpIuN+c3CLICeD7x2rBkacOItTDSnIOPMIxMK2CQ6O8UvSYgQS1
	Lcbx56caAjM68xvXb34FOWc0OPFnF8zX76Mn8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=uz0+9R6B0sFHHcwd5WABeOYM8dJyvpXrHOt0ckVgUPA=;
	b=VoJE15zeIiJRrk4Lr0SWymp+ukW1Yvx1LetES+qIKoR+0Zz218xEsrp+Cf2PdHmA9J
	IDf2+kZRHUd6l0hZHwSSTHfKtCw/S5Geo5Q2E8YxaI2Y3fWdQboysBP6RIJ5cWeYiViv
	Vr5iMFEynxMNrMItpu05cZN7MfujicwdN02s6FII6iJ1Kr4/xoGejNEgPQgxk6DMKwmS
	ox6+kWZDebs42ECCpojHb2l4oHWq8pFgan9md6d/pI9Oh5zPyv2O+winOL1GN576q+dB
	O9+wmFrv4kRLZxJBM06bvnPzob7M1YK0/b3P3uSXxwhadUnC6fG1VX6VZI8dt3hJvBgL
	9jjg==
X-Gm-Message-State: ALoCoQm0MjZZRTOIYcM34IpIg1NNl/L/o7AoVtGYNOtKxQ7SfdA7esO5E7mVsP7QSRKtpR9dqtKO
MIME-Version: 1.0
X-Received: by 10.129.107.2 with SMTP id g2mr20899535ywc.200.1447760895874;
	Tue, 17 Nov 2015 03:48:15 -0800 (PST)
Received: by 10.129.97.137 with HTTP; Tue, 17 Nov 2015 03:48:15 -0800 (PST)
In-Reply-To: <5646B275.5040707@gmail.com>
References: <CAA0a8nXjwS-uRZnTsVL4_-k_N=_USkJ+_19SJrv8Wic6HdmWvg@mail.gmail.com>
	<CAKCeAn8DGnLv41=06=mQ7kA0wp=E7_nRWKq9TK7Hf16PB4M_iA@mail.gmail.com>
	<CAA0a8nUtS1TQBPpY2qaRfz3KmrwSFWZJDCWBCu9rAXn424E4oQ@mail.gmail.com>
	<563999B9.7020108@gmail.com>
	<CAKCeAn-6deosYohUDGnwR6JimC7YWhOzFJi=ovyJ=14GJn2QeA@mail.gmail.com>
	<CALrw=nFgzf9Ymbrm2S7LHy2R_2h+xP2X8pibc9CjGZ=VSnd+fw@mail.gmail.com>
	<5643845E.9060204@gmail.com>
	<CALrw=nHa3ZHLeeNd0FzYRAqFDLgD8_R0GQsspTnB-CFHjdDNMQ@mail.gmail.com>
	<CALrw=nE39PP7D1N-E=FceMdKy7K7Z=kfgG2Trcfjg-CQw6DP5A@mail.gmail.com>
	<5646B275.5040707@gmail.com>
Date: Tue, 17 Nov 2015 11:48:15 +0000
Message-ID: <CALrw=nFQdHLfgyD3WAHfujwZzTdgaMPOCRur0zfOEswhAr8gqQ@mail.gmail.com>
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
X-List-Received-Date: Tue, 17 Nov 2015 11:48:20 -0000

Please, see updated patch below. I tried to reuse GRUB hexdump
function, so as a result dump will not work with setting vatiables -
just dumping to stdout. But it doesn't make sense to assign dump to a
variable anyway.

diff --git a/grub-core/commands/efi/efivar.c b/grub-core/commands/efi/efiva=
r.c
new file mode 100644
index 0000000..3ffd5ca
--- /dev/null
+++ b/grub-core/commands/efi/efivar.c
@@ -0,0 +1,253 @@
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
+#include <grub/lib/hexdump.h>
+
+GRUB_MOD_LICENSE ("GPLv3+");
+
+static const struct grub_arg_option options[] =3D {
+  {"format", 'f', GRUB_ARG_OPTION_OPTIONAL, N_("Parse EFI_VAR in
specific format (hex, uint8, ascii, raw, dump). Default: hex."),
N_("FORMAT"), ARG_TYPE_STRING},
+  {"set", 's', GRUB_ARG_OPTION_OPTIONAL, N_("Save parsed result to
environment variable (does not work with dump)."), N_("ENV_VAR"),
ARG_TYPE_STRING},
+  {0, 0, 0, 0, 0, 0}
+};
+
+enum efi_var_type
+  {
+    EFI_VAR_ASCII =3D 0,
+    EFI_VAR_RAW,
+    EFI_VAR_UINT8,
+    EFI_VAR_HEX,
+    EFI_VAR_DUMP,
+    EFI_VAR_INVALID =3D -1
+  };
+
+static enum efi_var_type
+parse_efi_var_type (const char *type)
+{
+  if (!grub_strncmp (type, "ascii", sizeof("ascii")))
+    return EFI_VAR_ASCII;
+
+  if (!grub_strncmp (type, "raw", sizeof("raw")))
+    return EFI_VAR_ASCII;
+
+  if (!grub_strncmp (type, "uint8", sizeof("uint8")))
+    return EFI_VAR_UINT8;
+
+  if (!grub_strncmp (type, "hex", sizeof("hex")))
+    return EFI_VAR_HEX;
+
+  if (!grub_strncmp (type, "dump", sizeof("dump")))
+    return EFI_VAR_DUMP;
+
+  return EFI_VAR_INVALID;
+}
+
+static int
+grub_print_ascii (char *str, char c)
+{
+  if (grub_iscntrl (c))
+  {
+    switch (c)
+      {
+        case '\0':
+          str[0] =3D '\\';
+          str[1] =3D '0';
+          return 2;
+
+        case '\a':
+          str[0] =3D '\\';
+          str[1] =3D 'a';
+          return 2;
+
+        case '\b':
+          str[0] =3D '\\';
+          str[1] =3D 'b';
+          return 2;
+
+        case '\f':
+          str[0] =3D '\\';
+          str[1] =3D 'f';
+          return 2;
+
+        case '\n':
+          str[0] =3D '\\';
+          str[1] =3D 'n';
+          return 2;
+
+        case '\r':
+          str[0] =3D '\\';
+          str[1] =3D 'r';
+          return 2;
+
+        case '\t':
+          str[0] =3D '\\';
+          str[1] =3D 't';
+          return 2;
+
+        case '\v':
+          str[0] =3D '\\';
+          str[1] =3D 'v';
+          return 2;
+
+        default:
+          str[0] =3D '.'; /* as in hexdump -C */
+          return 1;
+      }
+  }
+
+  str[0] =3D c;
+  return 1;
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
+  char *ptr;
+
+  if (1 !=3D argc)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("two arguments expected")=
);
+
+  if (state[0].set)
+    efi_type =3D parse_efi_var_type (state[0].arg);
+
+  if (EFI_VAR_INVALID =3D=3D efi_type)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid format specifier=
"));
+
+  efi_var =3D grub_efi_get_variable (args[0], &global, &efi_var_size);
+  if (!efi_var || !efi_var_size)
+    {
+      status =3D grub_error (GRUB_ERR_READ_ERROR, N_("cannot read variable=
"));
+      goto err;
+    }
+
+  switch (efi_type)
+  {
+    case EFI_VAR_ASCII:
+      env_var =3D grub_malloc (efi_var_size * 2 + 1);
+      if (!env_var)
+        {
+          status =3D grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory=
"));
+          break;
+        }
+
+      ptr =3D env_var;
+
+      for (i =3D 0; i < efi_var_size; i++)
+        ptr +=3D grub_print_ascii (ptr, ((const char *)efi_var)[i]);
+      *ptr =3D '\0';
+      break;
+
+    case EFI_VAR_RAW:
+      env_var =3D grub_malloc (efi_var_size + 1);
+      if (!env_var)
+        {
+          status =3D grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory=
"));
+          break;
+        }
+      grub_memcpy (env_var, efi_var, efi_var_size);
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
+    case EFI_VAR_DUMP:
+      if (state[1].set)
+        status =3D grub_error (GRUB_ERR_BAD_ARGUMENT, N_("cannot set
variable with dump format specifier"));
+      else
+        {
+          hexdump (0, (char *)efi_var, efi_var_size);
+          status =3D GRUB_ERR_NONE;
+        }
+      break;
+
+    default:
+      status =3D grub_error (GRUB_ERR_BUG, N_("should not happen (bug
in module?)"));
+  }
+
+  if (efi_type !=3D EFI_VAR_DUMP)
+    {
+      if (state[1].set)
+        status =3D grub_env_set (state[1].arg, env_var);
+      else
+        {
+          grub_printf ("%s\n", (const char *)env_var);
+          status =3D GRUB_ERR_NONE;
+        }
+    }
+
+err:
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
N_("[-f FORMAT] [-s ENV_VAR] EFI_VAR"),
+ N_("Read EFI variable and print it or save its contents to
environment variable."), options);
+}
+
+GRUB_MOD_FINI (efivar)
+{
+  if (cmd)
+    grub_unregister_extcmd (cmd);
+}
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index a6101de..2c8f023 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -728,6 +728,12 @@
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

On Sat, Nov 14, 2015 at 4:03 AM, Andrei Borzenkov <arvidjaar@gmail.com> wro=
te:
> 13.11.2015 22:42, Ignat Korchagin =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>>>
>>>>> +static enum efi_var_type
>>>>> +parse_efi_var_type (const char *type)
>>>>> +{
>>>>> +  if (!grub_strncmp (type, "string", sizeof("string")))
>>>>> +    return EFI_VAR_STRING;
>>>>> +
>>>>
>>>>
>>>>
>>>> I think this should be "ascii" or "utf8". "string" is too ambiguous in
>>>> UEFI
>>>> environment, it can also mean sequence of UCS-2 characters.
>>>
>>> I'm still not sure how exactly GRUB + UEFI interprets "raw buffers"
>>> when printing. Maybe, to avoid confusion, it might be better to
>>> completely remove this option. Basically, you do not want to interpret
>>> raw buffers as strings. For best compatibility "hex" mode should be
>>> promoted, I guess. What do you think?
>>
>> Checked again the UEFI spec. For globally defined variables which are
>> strings they specify ASCII. So if we leave this option, ascii is the
>> best name.
>>
>
> What about
>
>   - ascii - print ASCII characters verbatim, escape non-ASCII in usual wa=
y
> (similar to "od -c")
>
>   - raw - simply put raw variable without any interpretation.
>
> This is better aligned with argument describing output formatting rather
> than attempting to "type" variable.
>
> Alternative (or in addition to) ascii - dump which prints usual pretty he=
x
> dump of content (hexdump -C). This is handy to interactively look at
> variable content.
>
> Or, and change name from --type to --format :)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

