Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vl4KM-0000F3-KF
	for mharc-grub-devel@gnu.org; Mon, 25 Nov 2013 17:08:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49855)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vl4KG-0000En-Hz
	for grub-devel@gnu.org; Mon, 25 Nov 2013 17:08:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vl4KA-0003Nt-Uq
	for grub-devel@gnu.org; Mon, 25 Nov 2013 17:08:16 -0500
Received: from mail-ea0-x22c.google.com ([2a00:1450:4013:c01::22c]:63633)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vl4KA-0003Nc-Jg
	for grub-devel@gnu.org; Mon, 25 Nov 2013 17:08:10 -0500
Received: by mail-ea0-f172.google.com with SMTP id q10so2937815ead.3
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 14:08:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=8rUOeKcs0BTjSOBnIHJ3B07k5ohOkPB88XAYB6GxICc=;
	b=MKPY4Y1wpAOl4f/+zuspfWZRlP2Tqo331mDj84yn0Adr06pQNJRqkmPkoUIGfBJNib
	9jdML3G7lQQZgHulK1ujZkkO7gK0q0DnQrorTQP8Wlvzwp+GsK/F//jIzU0NvYg9q7FB
	DxOM0xurMP68FXoeCkdbVWjQbm0B4jzM/kd68MaEjHDcum1orJwTNU4DZc9sdMChFWbW
	EIxnrUAifjUSxLDc1HH79+cZxMhlbIB4BnbHmhYtsSRKdGfNndBGrrnjth1Thxd2zhe3
	XTFpKxftPlTVg+MgE3lPo5ZbpBEFT//WhbpQiWawuWqsMaWx/Nbg8pCwbQcBtLdDrl3+
	f4gg==
X-Received: by 10.15.82.8 with SMTP id z8mr15570877eey.25.1385417289734;
	Mon, 25 Nov 2013 14:08:09 -0800 (PST)
Received: from [192.168.1.121] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id z1sm2852230eeo.14.2013.11.25.14.08.08
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 25 Nov 2013 14:08:08 -0800 (PST)
Message-ID: <5293CA3A.7090702@gmail.com>
Date: Mon, 25 Nov 2013 23:07:54 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: PATCH: added GRUB command to get and set (U)EFI firmware variables
References: <5293C281.4080601@gmail.com>
	<CAEaD8JOM7tdyZToFAWem6WE7TTd5_q2o-0angiYSmVnokYWZrw@mail.gmail.com>
	<5293C927.8080208@gmail.com>
In-Reply-To: <5293C927.8080208@gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2MJRWUDIRDXCQJRNPPAUH"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22c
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
X-List-Received-Date: Mon, 25 Nov 2013 22:08:22 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2MJRWUDIRDXCQJRNPPAUH
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 25.11.2013 23:03, SevenBits wrote:
>=20
> Thanks for your quick reply.
>=20
> I just have a couple of questions. How do you prefer I allow the user t=
o
> specify the vendor UUID? By typing it in via the keyboard? And secondly=
,
> by saying it needs "readable aliases for known types" do you mean that
> there should be a function to set an integer, one to set a boolean, etc=
?
>=20
I meant for UUIDs. E.g. one alias "efi" for shared space, "apple" for
apple and so on.
But type of variable is also an issue and there should be at least
following available:
hex - transform all in hex
utf16 - decode utf16 into utf8
Probably more, didn't really look into issue
> Regarding the patch format, I'll tidy that up and send a proper one.
>=20
> -- SevenBits
>=20
> On 11/25/2013 04:41 PM, Vladimir 'phcoder' Serbinenko wrote:
>> please resend as proper and not as reverse patch. Anotjer issie that c=
an be
>> seen from description alone is that you don't allow to specify vendor
> uuid.
>> it would be needed and slso it needs readable aliases for known types
>> On Nov 25, 2013 10:35 PM, "SevenBits" <sevenbitstech@gmail.com> wrote:=

>=20
>>> Hello everyone,
>>>
>>> This patch adds two GRUB two commands to allow the user to get and se=
t
>>> the values of (U)EFI firmware variables. When dealing with (U)EFI
>>> firmware with GRUB I decided this would be a useful tool to have for
>>> both developers and end-users.
>>>
>>> The first command, setefivariable, takes two parameters: the name of =
the
>>> variable to set and its value. The second, getefivariable, also takes=

>>> two parameters: the name of the variable to retrieve and the name of =
the
>>> GRUB environment variable in which you want to store the result. This=

>>> can then be checked using GRUB's built in 'if' statement and scriptin=
g
>>> capability to allow unique booting capabilities based on whether, for=

>>> example, secure boot is enabled or the (U)EFI firmware is in setup mo=
de.
>>>
>>> Have a look and let me know what you think! The patch follows.
>>>
>>> -- SevenBits
>>>
>>> diff --git a/grub/grub-core/Makefile.core.def
>>> b/grub-orig/grub-core/Makefile.core.def
>>> index 177d6d6..5cd84b1 100644
>>> --- a/grub/grub-core/Makefile.core.def
>>> +++ b/grub-orig/grub-core/Makefile.core.def
>>> @@ -1004,13 +1004,6 @@ module =3D {
>>>  };
>>>
>>>  module =3D {
>>> -  name =3D setvariable;
>>> -  common =3D commands/efi/setvariable.c;
>>> -  enable =3D i386_efi;
>>> -  enable =3D x86_64_efi;
>>> -};
>>> -
>>> -module =3D {
>>>    name =3D pcidump;
>>>    common =3D commands/pcidump.c;
>>>    enable =3D pci;
>>> diff --git a/grub/grub-core/commands/efi/setvariable.c
>>> b/grub/grub-core/commands/efi/setvariable.c
>>> deleted file mode 100644
>>> index b0d0967..0000000
>>> --- a/grub/grub-core/commands/efi/setvariable.c
>>> +++ /dev/null
>>> @@ -1,96 +0,0 @@
>>> -/* setvariable.c - get and set efi firmware variables */
>>> -/*
>>> - *  GRUB  --  GRand Unified Bootloader
>>> - *  Copyright (C) 2013  Free Software Foundation, Inc.
>>> - *
>>> - *  GRUB is free software: you can redistribute it and/or modify
>>> - *  it under the terms of the GNU General Public License as publishe=
d by
>>> - *  the Free Software Foundation, either version 3 of the License, o=
r
>>> - *  (at your option) any later version.
>>> - *
>>> - *  GRUB is distributed in the hope that it will be useful,
>>> - *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>>> - *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>>> - *  GNU General Public License for more details.
>>> - *
>>> - *  You should have received a copy of the GNU General Public Licens=
e
>>> - *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>>> - */
>>> -
>>> -#include <grub/env.h>
>>> -#include <grub/dl.h>
>>> -#include <grub/misc.h>
>>> -#include <grub/file.h>
>>> -#include <grub/efi/efi.h>
>>> -#include <grub/pci.h>
>>> -#include <grub/command.h>
>>> -#include <grub/i18n.h>
>>> -
>>> -GRUB_MOD_LICENSE ("GPLv3+");
>>> -
>>> -static grub_err_t
>>> -grub_cmd_setefivariable (grub_command_t cmd __attribute__ ((unused))=
,
>>> -           int argc, char *argv[])
>>> -{
>>> -    grub_efi_guid_t global =3D GRUB_EFI_GLOBAL_VARIABLE_GUID;
>>> -    if (argc =3D=3D 0)
>>> -        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("efi variable n=
ame
>>> expected"));
>>> -    else if (argc =3D=3D 1)
>>> -        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("efi variable n=
ame
>>> value expected"));
>>> -
>>> -    grub_err_t status;
>>> -    grub_size_t arg_size =3D (grub_strlen(argv[1]) + 1) * sizeof(cha=
r);
>>> -
>>> -    status =3D grub_efi_set_variable (argv[0], &global, argv[1],
> arg_size);
>>> -    if (status !=3D GRUB_ERR_NONE)
>>> -    {
>>> -        grub_printf ("couldn't set efi variable");
>>> -        return status;
>>> -    }
>>> -    return 0;
>>> -}
>>> -
>>> -static grub_err_t
>>> -grub_cmd_getefivariable (grub_command_t cmd __attribute__ ((unused))=
,
>>> -                 int argc, char *argv[])
>>> -{
>>> -    grub_efi_guid_t global =3D GRUB_EFI_GLOBAL_VARIABLE_GUID;
>>> -    if (argc =3D=3D 0)
>>> -        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("efi variable n=
ame
>>> expected"));
>>> -    else if (argc =3D=3D 1)
>>> -        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("efi variable n=
ame
>>> value expected"));
>>> -
>>> -    grub_size_t var_size;
>>> -    grub_err_t status;
>>> -    char *value =3D (char*)grub_efi_get_variable (argv[0], &global,
>>> &var_size);
>>> -    status =3D grub_env_set (argv[1], value);
>>> -    if (status !=3D GRUB_ERR_NONE)
>>> -    {
>>> -        grub_printf ("couldn't set environment variable");
>>> -        return status;
>>> -    }
>>> -    return 0;
>>> -}
>>> -
>>> -static grub_command_t cmd_setefivariable, cmd_getefivariable;
>>> -
>>> -GRUB_MOD_INIT(loadbios)
>>> -{
>>> -  cmd_setefivariable =3D grub_register_command ("setefivariable",
>>> grub_cmd_setefivariable,
>>> -                    N_("NAME VALUE"),
>>> -                    N_("Set an EFI firmware variable "
>>> -                          "which can be stored and retrieved "
>>> -                          "from between sessions."));
>>> -
>>> -  cmd_getefivariable =3D grub_register_command ("getefivariable",
>>> grub_cmd_getefivariable,
>>> -                    N_("NAME ENV_VARIABLE"),
>>> -                    N_("Gets an EFI firmware variable "
>>> -                          "and stores it as a GRUB environment "
>>> -                          "variable named ENV_VARIABLE."));
>>> -}
>>> -
>>> -GRUB_MOD_FINI(loadbios)
>>> -{
>>> -  grub_unregister_command (cmd_setefivariable);
>>> -  grub_unregister_command (cmd_getefivariable);
>>> -}
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>=20
>=20
>=20
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2MJRWUDIRDXCQJRNPPAUH
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKTykcACgkQmBXlbbo5nOuBDgD+Id7WcXv7krVeWzYA2FrU3Rnb
B3hqR777ZD2dFWEHCCsBAIu7Wdg5IaDSFMwhMdvW/H1k+AYAsBP7nPQ2CuxXJn3C
=vvk2
-----END PGP SIGNATURE-----

------enig2MJRWUDIRDXCQJRNPPAUH--

