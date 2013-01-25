Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TybkN-0003Wq-IN
	for mharc-grub-devel@gnu.org; Fri, 25 Jan 2013 00:22:39 -0500
Received: from eggs.gnu.org ([208.118.235.92]:45464)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1TybkI-0003W8-9P
	for grub-devel@gnu.org; Fri, 25 Jan 2013 00:22:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1TybkC-00010u-Te
	for grub-devel@gnu.org; Fri, 25 Jan 2013 00:22:34 -0500
Received: from mail-wg0-f47.google.com ([74.125.82.47]:51605)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1TybkC-00010q-KE
	for grub-devel@gnu.org; Fri, 25 Jan 2013 00:22:28 -0500
Received: by mail-wg0-f47.google.com with SMTP id dr13so421945wgb.14
	for <grub-devel@gnu.org>; Thu, 24 Jan 2013 21:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:in-reply-to:references:date:message-id
	:subject:from:to:content-type:content-transfer-encoding;
	bh=QNqd4p2EH8o/BOokCqDqiYav1CkPqhpEF8UHiefkKk4=;
	b=pgivD6XZcGEsPil91Kv1a1Z0B2SNWOFm7N7XLmCeOhFocDQwNLQbf0h3EGVO9ZwrLM
	jYRyeR91I/Pz1HK3fIQVCiJqniA7wwzmMG0FXdISCRM/wpFzviD/TuLJ0ay8nW36iXFK
	uCEhBdQjsGBqtVFU/MfrtCVps+nf6NQiOmCAzxsVMa8sEVs6MU8Wa2lrSh69B3tuw4rB
	BAqDJ/t3VUM2VKE52gvWhs9YYbG9yQANeEEtv+E5KxYQlImYNNAkjku9/1s46uZ4JDX0
	hZH6a8kiINGqB82Cd+KLm+vaTjcSJ8uQVEf3sTigvQuJi1I7PFNnUt08cIindw25MdA6
	QjdQ==
MIME-Version: 1.0
X-Received: by 10.181.13.75 with SMTP id ew11mr6602333wid.9.1359091345871;
	Thu, 24 Jan 2013 21:22:25 -0800 (PST)
Received: by 10.216.203.133 with HTTP; Thu, 24 Jan 2013 21:22:25 -0800 (PST)
In-Reply-To: <20130125051241.GP27908@earth.li>
References: <20120927214211.GS2289@earth.li> <20121011002145.GV2289@earth.li>
	<20121012221805.GB2289@earth.li> <50FC6F50.9040507@gmail.com>
	<20130125051241.GP27908@earth.li>
Date: Fri, 25 Jan 2013 09:22:25 +0400
Message-ID: <CAA91j0V=JZ54bmo8XDWBb4wN7dbzXOG9SRJHZenFV2Mm0s91LA@mail.gmail.com>
Subject: Re: [PATCH] Add testpci command (v4)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.82.47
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
X-List-Received-Date: Fri, 25 Jan 2013 05:22:38 -0000

Does not "testpci" without parameters always return TRUE?

On Fri, Jan 25, 2013 at 9:12 AM, Jonathan McDowell <noodles@earth.li> wrote=
:
> On Sun, Jan 20, 2013 at 11:27:28PM +0100, Vladimir '=CF=86-coder/phcoder'
> Serbinenko wrote:
>> On 13.10.2012 00:18, Jonathan McDowell wrote:
> (some code)
>> ARG_TYPE_INT means that the argument is decimal integer but it's not the
>> case here.
>
>> Please follow indent style.
>
>> You need to check grub_errno to catch any error in number parsing.
>> Also you need to update a little bit because of recent callback changes.
>> Other than this the patch is fine.
>
> Ok, I've updated against latest bzr and made the changes as above.
> Here's v4.
>
> Signed-off-by: Jonathan McDowell <noodles@earth.li>
>
> -----
> =3D=3D=3D modified file 'docs/grub.texi'
> --- docs/grub.texi      2013-01-21 16:53:41 +0000
> +++ docs/grub.texi      2013-01-23 01:35:32 +0000
> @@ -3366,6 +3366,7 @@
>  * sendkey::                     Emulate keystrokes
>  * set::                         Set an environment variable
>  * source::                      Read a configuration file in same contex=
t
> +* testpci::                     Test for the existence of a PCI device
>  * true::                        Do nothing, successfully
>  * unset::                       Unset an environment variable
>  * uppermem::                    Set the upper memory size
> @@ -4147,6 +4148,18 @@
>  @end deffn
>
>
> +@node testpci
> +@subsection testpci
> +
> +@deffn Command testpci [@option{--vendor=3DVENDORID}] @
> +  [@option{--product=3DPRODUCTID}] [@option{--subvendor VENDORID}] @
> +  [@option{--subproduct PRODUCTID}]
> +Test for the existence of a given PCI device. Returns true if a device
> +matching the specified vendor/product and/or subvendor/subproduct inform=
ation
> +is found.
> +@end deffn
> +
> +
>  @node true
>  @subsection true
>
>
> =3D=3D=3D modified file 'grub-core/Makefile.core.def'
> --- grub-core/Makefile.core.def 2013-01-16 19:44:11 +0000
> +++ grub-core/Makefile.core.def 2013-01-23 01:34:44 +0000
> @@ -862,6 +862,12 @@
>  };
>
>  module =3D {
> +  name =3D testpci;
> +  common =3D commands/testpci.c;
> +  enable =3D pci;
> +};
> +
> +module =3D {
>    name =3D true;
>    common =3D commands/true.c;
>  };
>
> =3D=3D=3D added file 'grub-core/commands/testpci.c'
> --- grub-core/commands/testpci.c        1970-01-01 00:00:00 +0000
> +++ grub-core/commands/testpci.c        2013-01-23 22:21:11 +0000
> @@ -0,0 +1,128 @@
> +/* testpci.c - Test for PCI device existence.  */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2013 Free Software Foundation, Inc.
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
> +#include <grub/pci.h>
> +#include <grub/dl.h>
> +#include <grub/extcmd.h>
> +#include <grub/misc.h>
> +#include <grub/i18n.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +static const struct grub_arg_option options[] =3D
> +  {
> +    {"vendor", 'v' , 0, N_("PCI vendor ID to look for"), 0, ARG_TYPE_STR=
ING},
> +    {"product", 'p' , 0, N_("PCI product ID to look for"), 0, ARG_TYPE_S=
TRING},
> +    {"subvendor", 's' , 0, N_("PCI subsystem vendor ID to look for"), 0,=
 ARG_TYPE_STRING},
> +    {"subproduct", 't' , 0, N_("PCI subsystem product ID to look for"), =
0, ARG_TYPE_STRING},
> +    {0, 0, 0, 0, 0, 0}
> +  };
> +
> +static grub_uint32_t pcimask, pcisubmask;
> +static grub_pci_id_t pcisearch;
> +static grub_pci_id_t pcisubsearch;
> +
> +static int
> +grub_testpci_iter (grub_pci_device_t dev __attribute__ ((unused)),
> +                  grub_pci_id_t pciid,
> +                  void *data)
> +{
> +  grub_pci_address_t addr;
> +  grub_uint32_t subsystem;
> +  int *found =3D data;
> +
> +  if ((pciid & pcimask) !=3D pcisearch) {
> +    return 0;
> +  }
> +
> +  if (pcisubmask !=3D 0) {
> +    addr =3D grub_pci_make_address (dev, GRUB_PCI_REG_SUBVENDOR);
> +    subsystem =3D grub_pci_read (addr);
> +    if ((subsystem & pcisubmask) !=3D pcisubsearch) {
> +      return 0;
> +    }
> +  }
> +
> +  *found =3D 1;
> +  return 1;
> +}
> +
> +static grub_err_t
> +grub_cmd_testpci (grub_extcmd_context_t ctxt,
> +                 int argc __attribute__ ((unused)),
> +                 char **args __attribute__ ((unused)))
> +{
> +  struct grub_arg_list *state =3D ctxt->state;
> +  int found =3D 0;
> +
> +  pcimask =3D pcisubmask =3D pcisearch =3D pcisubsearch =3D 0;
> +
> +  if (state[0].set) {
> +    pcisearch |=3D grub_strtoull (state[0].arg, 0, 16);
> +    if (grub_errno !=3D GRUB_ERR_NONE) {
> +      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Couldn't parse PCI v=
endor ID"));
> +    }
> +    pcimask |=3D 0xFFFF;
> +  }
> +
> +  if (state[1].set) {
> +    pcisearch |=3D (grub_strtoull (state[1].arg, 0, 16) << 16);
> +    if (grub_errno !=3D GRUB_ERR_NONE) {
> +      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Couldn't parse PCI p=
roduct ID"));
> +    }
> +    pcimask |=3D 0xFFFF0000;
> +  }
> +
> +  if (state[2].set) {
> +    pcisubsearch |=3D grub_strtoull (state[2].arg, 0, 16);
> +    if (grub_errno !=3D GRUB_ERR_NONE) {
> +      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Couldn't parse PCI s=
ubsystem vendor ID"));
> +    }
> +    pcisubmask |=3D 0xFFFF;
> +  }
> +
> +  if (state[3].set) {
> +    pcisubsearch |=3D (grub_strtoull (state[3].arg, 0, 16) << 16);
> +    if (grub_errno !=3D GRUB_ERR_NONE) {
> +      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Couldn't parse PCI s=
ubsystem product ID"));
> +    }
> +    pcisubmask |=3D 0xFFFF0000;
> +  }
> +
> +  grub_pci_iterate (grub_testpci_iter, &found);
> +
> +  return found ? GRUB_ERR_NONE : grub_error (GRUB_ERR_TEST_FAILURE, "fal=
se");
> +}
> +
> +static grub_extcmd_t cmd;
> +
> +GRUB_MOD_INIT(testpci)
> +{
> +  cmd =3D grub_register_extcmd ("testpci", grub_cmd_testpci, 0,
> +                             N_("[--vendor=3DVENDORID] [--product=3DPROD=
UCTID] "
> +                                "[--subvendor=3DVENDORID] "
> +                                "[--subproduct=3DPRODUCTID]"),
> +                             N_("Test for PCI device existence."),
> +                             options);
> +}
> +
> +GRUB_MOD_FINI(testpci)
> +{
> +  grub_unregister_extcmd (cmd);
> +}
>
> -----
>
> J.
>
> --
> "Basically, if you're allowed to own it, you're probably allowed to
> burn it." -- Stephen Gower, ox.general
>
> -----BEGIN PGP SIGNATURE-----
> Version: GnuPG v1.4.10 (GNU/Linux)
>
> iQIcBAEBCAAGBQJRAhRJAAoJEP8WL8XPP7rRtKsP/jubezexP4PNc6VDQSYyYjD+
> GUDQ6W84rFJu3UhoWUFBBBCHHyw9d/bBzzi/52kVmskrMw/KxP8pEe+fz70//4rq
> rlIlgCWvgvL3c32cHQrBlBIk1eiNKby9Go1j/u+kqa+bDE03XHyY6yy6pWKQ7wuO
> 1Kx0EPYSarLSE5Ds1q8vdoljdQgBBq/B/aZb579HHC5a4W635ZtkSid+RPNuSylO
> kxjdTdHoJzw73FW9XUCd1DjBSXMhSp5QCbDfYeCtbhpIv8mis6mgWrcp1+EwgSWL
> Viv52Xm4OIjwXK8r3uKmf2jHp5PO4iJmmYP3cER0RPIHORKjGM1nszqtgSBj1gK/
> upgWPD/D1COu0r1Bgs9wlNXq/MESzwQaAqp+I1wpZUSlGWV7kuymIros3/Y16wgV
> n1glHfh4SlAlORo0VzhDv5r4hwZAjgWtlhT2pFR3ikWml5TzJkX1QHAlQxoeNL7Z
> fUiWJ4lgdfi6uqrMGzJ4OGYuMBWOGhUMaxkBwS4vRgEen5BB3/dLxaYKJ8Be1d6U
> K49dAYnf2dccpKRerECkTYCkrMS+FJPgYIamfHFVwd4me1zj9WyXwUbaH/ROYHF6
> TAkxl4s5W8lj7M15v76qA1o+yhY2cDoTJq+kPD+0HksDaxRqjoWMmhEUdHJtx8K5
> zdtgmocVpi54pwhPBxn8
> =3Dwf4i
> -----END PGP SIGNATURE-----
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

