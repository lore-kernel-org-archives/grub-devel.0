Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h77BX-0008T3-R9
	for mharc-grub-devel@gnu.org; Thu, 21 Mar 2019 19:33:19 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33681)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h77BU-0008Pu-EE
	for grub-devel@gnu.org; Thu, 21 Mar 2019 19:33:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h772j-0003kT-PM
	for grub-devel@gnu.org; Thu, 21 Mar 2019 19:24:16 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:35542)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1h772j-0003dI-7B
	for grub-devel@gnu.org; Thu, 21 Mar 2019 19:24:13 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x2LNO4DL041534; Thu, 21 Mar 2019 23:24:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2018-07-02; bh=f/1HkKk5qTgOeqIWcGy0GyM80xIYCu1HS/nr8Wdi/pE=;
	b=clE/ATCjGJUdQF402ULzRbIhrwSA8NlPd5gDBnAz/4FpZWSmr1maYGWoaeOTRL576sIl
	1FT1egggTHkUAUy5z6EO7WZaxtK0P4K2AJA3NSaG6HEkVLBE9T4xMZSaaHjNSewYRGjy
	+eBWbgPIiuVOoeJ8tv4Y8FH7GWZiCKj0waw8IfbHHKTtuYDPYT0cIEs8Rxqohgi0VTHw
	IcVmgUXhlh9FHPjkm08pbH/9KumkjDNFqTdj9trzWPVzzEsYAIsjUqJ2d7etLygW85b9
	N6keXsIx5U1b8N3dcJpKI9zRGwbp5IZ60zJB1Rqn4d5FaIRMSk9NZZvG8hOzwX3m/x+r
	Wg== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp2130.oracle.com with ESMTP id 2r8rjv39ch-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 21 Mar 2019 23:24:07 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id x2LNO6Sd019366
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 21 Mar 2019 23:24:07 GMT
Received: from abhmp0022.oracle.com (abhmp0022.oracle.com [141.146.116.28])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x2LNO5ve001675;
	Thu, 21 Mar 2019 23:24:06 GMT
Received: from dhcp-10-65-149-216.vpn.oracle.com (/10.65.149.216)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 21 Mar 2019 16:24:05 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: [PATCH v3 2/2] Add new MSR modules (rdmsr/wrmsr)
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20190308002637.31530-3-jesusdf@gmail.com>
Date: Thu, 21 Mar 2019 17:23:58 -0600
Cc: =?utf-8?B?SmVzw7pzIERpw6lndWV6IEZlcm7DoW5kZXo=?= <jesusdf@gmail.com>,
	Daniel Kiper <dkiper@net-space.pl>
Content-Transfer-Encoding: quoted-printable
Message-Id: <94E704D1-69AE-4B1F-8F07-338918114FDC@oracle.com>
References: <20190308002637.31530-1-jesusdf@gmail.com>
	<20190308002637.31530-3-jesusdf@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9202
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=1 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903210161
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.86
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
X-List-Received-Date: Thu, 21 Mar 2019 23:33:19 -0000


> On Mar 7, 2019, at 5:26 PM, Jes=C3=BAs Di=C3=A9guez Fern=C3=A1ndez =
<jesusdf@gmail.com> wrote:
>=20
> In order to be able to read from and write to model-specific =
registers,
> two new modules are added. They are i386 specific, as the cpuid =
module.
>=20
> rdmsr module registers the command rdmsr that allows reading from a =
MSR.
> wrmsr module registers the command wrmsr that allows writing to a MSR.
>=20
> wrmsr module is disabled if UEFI secure boot is enabled.
>=20
> Please note that on SMP systems, interacting with a MSR that has a
> scope per hardware thread, implies that the value only applies to
> the particular cpu/core/thread that ran the command.
>=20
> Also, if you specify a reserved or unimplemented MSR address, it will
> cause a general protection exception (which is not currently being =
handled)
> and the system will reboot.
>=20
> Signed-off-by: Jes=C3=BAs Di=C3=A9guez Fern=C3=A1ndez =
<jesusdf@gmail.com>
> ---
> docs/grub.texi                     |  53 +++++++++++++--
> grub-core/Makefile.core.def        |  10 +++
> grub-core/commands/efi/shim_lock.c |   2 +-
> grub-core/commands/i386/rdmsr.c    | 101 +++++++++++++++++++++++++++++
> grub-core/commands/i386/wrmsr.c    |  92 ++++++++++++++++++++++++++
> include/grub/i386/rdmsr.h          |  34 ++++++++++
> include/grub/i386/wrmsr.h          |  32 +++++++++
> 7 files changed, 318 insertions(+), 6 deletions(-)
> create mode 100644 grub-core/commands/i386/rdmsr.c
> create mode 100644 grub-core/commands/i386/wrmsr.c
> create mode 100644 include/grub/i386/rdmsr.h
> create mode 100644 include/grub/i386/wrmsr.h
>=20
> diff --git a/docs/grub.texi b/docs/grub.texi
> index ecaba9d5c..4a636319f 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -3931,6 +3931,7 @@ you forget a command, you can run the command =
@command{help}
> * play::                        Play a tune
> * probe::                       Retrieve device info
> * pxe_unload::                  Unload the PXE environment
> +* rdmsr::                       Read values from model-specific =
registers
> * read::                        Read user input
> * reboot::                      Reboot your computer
> * regexp::                      Test if regular expression matches =
string
> @@ -3953,6 +3954,7 @@ you forget a command, you can run the command =
@command{help}
> * verify_detached::             Verify detached digital signature
> * videoinfo::                   List available video modes
> @comment * xen_*::              Xen boot commands for AArch64
> +* wrmsr::                       Write values to model-specific =
registers
> * xen_hypervisor::              Load xen hypervisor binary (only on =
AArch64)
> * xen_module::                  Load xen modules for xen hypervisor =
(only on AArch64)
> @end menu
> @@ -4785,6 +4787,24 @@ This command is only available on PC BIOS =
systems.
> @end deffn
>=20
>=20
> +@node rdmsr
> +@subsection rdmsr
> +
> +@deffn Command: rdmsr 0xADDR [-v VARNAME]
> +Read a model-specific register at address 0xADDR. If the parameter
> +@option{-v} is used and an environment variable @var{VARNAME} is=20
> +given, set that environment variable to the value that was read.
> +
> +Please note that on SMP systems, reading from a MSR that has a
> +scope per hardware thread, implies that the value that is returned
> +only applies to the particular cpu/core/thread that runs the command.
> +
> +Also, if you specify a reserved or unimplemented MSR address, it will=20=

> +cause a general protection exception (which is not currently being =
handled)
> +and the system will reboot.
> +@end deffn
> +
> +
> @node read
> @subsection read
>=20
> @@ -5223,6 +5243,21 @@ successfully.  If validation fails, it is set =
to a non-zero value.
> List available video modes. If resolution is given, show only matching =
modes.
> @end deffn
>=20
> +@node wrmsr
> +@subsection wrmsr
> +
> +@deffn Command: wrmsr 0xADDR 0xVALUE
> +Write a 0xVALUE to a model-specific register at address 0xADDR.
> +
> +Please note that on SMP systems, writing to a MSR that has a scope=20
> +per hardware thread, implies that the value that is written
> +only applies to the particular cpu/core/thread that runs the command.
> +
> +Also, if you specify a reserved or unimplemented MSR address, it will=20=

> +cause a general protection exception (which is not currently being =
handled)
> +and the system will reboot.
> +@end deffn
> +
> @node xen_hypervisor
> @subsection xen_hypervisor
>=20
> @@ -5716,11 +5751,11 @@ boot and the shim. This functionality is =
provided by the shim_lock module. It
> is recommend to build in this and other required modules into the =
@file{core.img}.
> All modules not stored in the @file{core.img} and the ACPI tables for =
the
> @command{acpi} command have to be signed, e.g. using PGP. =
Additionally, the
> -@command{iorw} and the @command{memrw} commands are prohibited if the =
UEFI
> -secure boot is enabled. This is done due to security reasons. All =
above
> -mentioned requirements are enforced by the shim_lock module. And =
itself it
> -is a persistent module which means that it cannot be unloaded if it =
was
> -loaded into the memory.
> +@command{iorw}, the @command{memrw} and the @command{wrmsr} commands =
are=20
> +prohibited if the UEFI secure boot is enabled.  This is done due to=20=

> +security reasons.  All above mentioned requirements are enforced by =
the=20
> +shim_lock module. And itself it is a persistent module which means =
that=20
> +it cannot be unloaded if it was loaded into the memory.
>=20
> @node Measured Boot
> @section Measuring boot components
> @@ -5831,6 +5866,8 @@ to install to is specified, UUID is used instead =
as well.
> @item USB                @tab yes     @tab yes      @tab yes          =
@tab yes
> @item chainloader        @tab local   @tab yes      @tab yes          =
@tab no
> @item cpuid              @tab partial @tab partial  @tab partial      =
@tab partial
> +@item rdmsr              @tab partial @tab partial  @tab partial      =
@tab partial
> +@item wrmsr              @tab partial @tab partial  @tab partial      =
@tab partial
> @item hints              @tab guess   @tab guess    @tab guess        =
@tab guess
> @item PCI                @tab yes     @tab yes      @tab yes          =
@tab yes
> @item badram             @tab yes     @tab yes      @tab yes          =
@tab yes
> @@ -5850,6 +5887,8 @@ to install to is specified, UUID is used instead =
as well.
> @item USB                @tab yes         @tab yes       @tab yes      =
     @tab no
> @item chainloader        @tab local       @tab local     @tab no       =
     @tab local
> @item cpuid              @tab partial     @tab partial   @tab partial  =
     @tab no
> +@item rdmsr              @tab partial     @tab partial   @tab partial =
      @tab no
> +@item wrmsr              @tab partial     @tab partial   @tab partial =
      @tab no
> @item hints              @tab guess       @tab guess     @tab good     =
     @tab guess
> @item PCI                @tab yes         @tab yes       @tab yes      =
     @tab no
> @item badram             @tab yes         @tab yes       @tab no       =
     @tab yes
> @@ -5869,6 +5908,8 @@ to install to is specified, UUID is used instead =
as well.
> @item USB                @tab yes         @tab no      @tab no      =
@tab no
> @item chainloader        @tab yes         @tab no      @tab no      =
@tab no
> @item cpuid              @tab no          @tab no      @tab no      =
@tab no
> +@item rdmsr              @tab no          @tab no      @tab no      =
@tab no
> +@item wrmsr              @tab no          @tab no      @tab no      =
@tab no
> @item hints              @tab good        @tab good    @tab good    =
@tab no
> @item PCI                @tab yes         @tab no      @tab no      =
@tab no
> @item badram             @tab yes (*)     @tab no      @tab no      =
@tab no
> @@ -5888,6 +5929,8 @@ to install to is specified, UUID is used instead =
as well.
> @item USB                @tab N/A       @tab yes         @tab no
> @item chainloader        @tab yes       @tab no          @tab yes
> @item cpuid              @tab no        @tab no          @tab yes
> +@item rdmsr              @tab no        @tab no          @tab yes
> +@item wrmsr              @tab no        @tab no          @tab yes
> @item hints              @tab guess     @tab no          @tab no
> @item PCI                @tab no        @tab no          @tab no
> @item badram             @tab yes (*)   @tab no          @tab no
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 58df4ab07..dbc7eb3a5 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -2484,3 +2484,13 @@ module =3D {
>   common =3D loader/i386/xen_file64.c;
>   extra_dist =3D loader/i386/xen_fileXX.c;
> };
> +module =3D {
> +  name =3D rdmsr;
> +  common =3D commands/i386/rdmsr.c;
> +  enable =3D x86;
> +};
> +module =3D {
> +  name =3D wrmsr;
> +  common =3D commands/i386/wrmsr.c;
> +  enable =3D x86;
> +};
> diff --git a/grub-core/commands/efi/shim_lock.c =
b/grub-core/commands/efi/shim_lock.c
> index 83568cb2b..764098cfc 100644
> --- a/grub-core/commands/efi/shim_lock.c
> +++ b/grub-core/commands/efi/shim_lock.c
> @@ -43,7 +43,7 @@ static grub_efi_guid_t shim_lock_guid =3D =
GRUB_EFI_SHIM_LOCK_GUID;
> static grub_efi_shim_lock_protocol_t *sl;
>=20
> /* List of modules which cannot be loaded if UEFI secure boot mode is =
enabled. */
> -static const char * const disabled_mods[] =3D {"iorw", "memrw", =
NULL};
> +static const char * const disabled_mods[] =3D {"iorw", "memrw", =
"wrmsr", NULL};
>=20
> static grub_err_t
> shim_lock_init (grub_file_t io, enum grub_file_type type,
> diff --git a/grub-core/commands/i386/rdmsr.c =
b/grub-core/commands/i386/rdmsr.c
> new file mode 100644
> index 000000000..0ec91e2e5
> --- /dev/null
> +++ b/grub-core/commands/i386/rdmsr.c
> @@ -0,0 +1,101 @@
> +/* rdmsr.c - Read CPU model-specific registers */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2019  Free Software Foundation, Inc.
> + *  Based on gcc/gcc/config/i386/driver-i386.c
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published =
by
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
> +#include <grub/dl.h>
> +#include <grub/misc.h>
> +#include <grub/mm.h>
> +#include <grub/env.h>
> +#include <grub/command.h>
> +#include <grub/extcmd.h>
> +#include <grub/i386/rdmsr.h>
> +#include <grub/i18n.h>
> +#include <grub/cpu/cpuid.h>
> +
> +GRUB_MOD_LICENSE("GPLv3+");
> +
> +static grub_extcmd_t cmd_read;
> +
> +static const struct grub_arg_option options[] =3D
> +{
> +    {0, 'v', 0, N_("Save read value into variable VARNAME."),
> +    N_("VARNAME"), ARG_TYPE_STRING},
> +    {0, 0, 0, 0, 0, 0}
> +};
> +
> +static grub_err_t
> +grub_cmd_msr_read (grub_extcmd_context_t ctxt, int argc, char **argv)
> +{
> +    grub_uint32_t manufacturer[3], max_cpuid, a, b, c, features, =
addr;
> +    grub_uint64_t value;
> +    char *ptr;
> +    char buf[sizeof("1122334455667788")];
> +
> +    /* The CPUID instruction should be used to determine whether MSRs=20=

> +       are supported. (CPUID.01H:EDX[5] =3D 1) */
> +    if (! grub_cpu_is_cpuid_supported ())
> +        return grub_error (GRUB_ERR_BUG, N_("unsupported =
instruction"));
> +
> +    grub_cpuid (0, max_cpuid, manufacturer[0], manufacturer[2], =
manufacturer[1]);
> +
> +    if (max_cpuid < 1)
> +        return grub_error (GRUB_ERR_BUG, N_("unsupported =
instruction"));
> +
> +    grub_cpuid (1, a, b, c, features);
> +
> +    if (! (features & (1 << 5)))
> +        return grub_error (GRUB_ERR_BUG, N_("unsupported =
instruction"));
> +
> +    if (argc !=3D 1)
> +        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("one argument =
expected"));
> +
> +    grub_errno =3D GRUB_ERR_NONE;
> +    ptr =3D argv[0];
> +    addr =3D grub_strtoul (ptr, &ptr, 0);
> +
> +    if (grub_errno !=3D GRUB_ERR_NONE)
> +        return grub_errno;
> +    if (*ptr !=3D '\0')
> +        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid =
argument"));
> +
> +    value =3D grub_msr_read (addr);
> +
> +    if (ctxt->state[0].set)
> +    {
> +        grub_snprintf (buf, sizeof(buf), "%llx", value);
> +        grub_env_set (ctxt->state[0].arg, buf);
> +    }
> +    else
> +        grub_printf ("0x%llx\n", value);
> +
> +    return GRUB_ERR_NONE;
> +}
> +
> +GRUB_MOD_INIT(rdmsr)
> +{
> +    cmd_read =3D grub_register_extcmd ("rdmsr", grub_cmd_msr_read, 0,
> +                                    N_("ADDR"),
> +                                    N_("Read a CPU model specific =
register."),
> +                                    options);
> +}
> +
> +GRUB_MOD_FINI(rdmsr)
> +{
> +    grub_unregister_extcmd (cmd_read);
> +}
> diff --git a/grub-core/commands/i386/wrmsr.c =
b/grub-core/commands/i386/wrmsr.c
> new file mode 100644
> index 000000000..8ebc21150
> --- /dev/null
> +++ b/grub-core/commands/i386/wrmsr.c
> @@ -0,0 +1,92 @@
> +/* wrmsr.c - Write CPU model-specific registers */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2019  Free Software Foundation, Inc.
> + *  Based on gcc/gcc/config/i386/driver-i386.c
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published =
by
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
> +#include <grub/dl.h>
> +#include <grub/misc.h>
> +#include <grub/mm.h>
> +#include <grub/env.h>
> +#include <grub/command.h>
> +#include <grub/extcmd.h>
> +#include <grub/i386/wrmsr.h>
> +#include <grub/i18n.h>
> +#include <grub/cpu/cpuid.h>
> +
> +GRUB_MOD_LICENSE("GPLv3+");
> +
> +static grub_command_t cmd_write;
> +
> +static grub_err_t
> +grub_cmd_msr_write (grub_command_t cmd, int argc, char **argv)
> +{
> +    grub_uint32_t manufacturer[3], max_cpuid, a, b, c, features, =
addr;
> +    grub_uint64_t value;
> +    char *ptr;
> +
> +    /* The CPUID instruction should be used to determine whether MSRs=20=

> +       are supported. (CPUID.01H:EDX[5] =3D 1) */
> +    if (! grub_cpu_is_cpuid_supported ())
> +        return grub_error (GRUB_ERR_BUG, N_("unsupported =
instruction"));
> +
> +    grub_cpuid (0, max_cpuid, manufacturer[0], manufacturer[2], =
manufacturer[1]);
> +
> +    if (max_cpuid < 1)
> +        return grub_error (GRUB_ERR_BUG, N_("unsupported =
instruction"));
> +
> +    grub_cpuid (1, a, b, c, features);
> +
> +    if (! (features & (1 << 5)))
> +        return grub_error (GRUB_ERR_BUG, N_("unsupported =
instruction"));
> +
> +    if (argc !=3D 2)
> +        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("two arguments =
expected"));
> +
> +    grub_errno =3D GRUB_ERR_NONE;
> +    ptr =3D argv[0];
> +    addr =3D grub_strtoul (ptr, &ptr, 0);
> +
> +    if (grub_errno !=3D GRUB_ERR_NONE)
> +        return grub_errno;
> +    if (*ptr !=3D '\0')
> +        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid =
argument"));
> +
> +    ptr =3D argv[1];
> +    value =3D grub_strtoull (ptr, &ptr, 0);
> +
> +    if (grub_errno !=3D GRUB_ERR_NONE)
> +        return grub_errno;
> +    if (*ptr !=3D '\0')
> +        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid =
argument"));
> +
> +    grub_msr_write (addr, value);
> +
> +    return GRUB_ERR_NONE;
> +}
> +
> +GRUB_MOD_INIT(wrmsr)
> +{
> +    cmd_write =3D grub_register_command ("wrmsr", grub_cmd_msr_write,
> +                                      N_("ADDR VALUE"),
> +                                      N_("Write a value to a CPU =
model specific register."));
> +}
> +
> +GRUB_MOD_FINI(wrmsr)
> +{
> +    grub_unregister_command (cmd_write);
> +}
> diff --git a/include/grub/i386/rdmsr.h b/include/grub/i386/rdmsr.h
> new file mode 100644
> index 000000000..f6d7b72ca
> --- /dev/null
> +++ b/include/grub/i386/rdmsr.h
> @@ -0,0 +1,34 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2019  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published =
by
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
> +#ifndef GRUB_RDMSR_H
> +#define GRUB_RDMSR_H 1
> +
> +/* TODO: Add a general protection exception handler.
> +         Accessing a reserved or unimplemented MSR address results in =
a GP#. */
> +
> +extern __inline grub_uint64_t grub_msr_read (grub_uint32_t msr_id)

I=E2=80=99m seeing a compile error with this patch:

In file included from commands/i386/rdmsr.c:29:0:
../include/grub/i386/rdmsr.h:27:29: error: no previous prototype for =
_grub_msr_read_ [-Werror=3Dmissing-prototypes]
 extern inline grub_uint64_t grub_msr_read (grub_uint32_t msr_id)
                             ^
cc1: all warnings being treated as errors

> +{
> +    grub_uint32_t low, high;
> +
> +    asm volatile ( "rdmsr"  : "=3Da"(low), "=3Dd"(high) : "c"(msr_id) =
);
> +
> +    return ((grub_uint64_t)high << 32) | low;
> +}
> +
> +#endif /* GRUB_RDMSR_H */
> diff --git a/include/grub/i386/wrmsr.h b/include/grub/i386/wrmsr.h
> new file mode 100644
> index 000000000..f20f5fdf2
> --- /dev/null
> +++ b/include/grub/i386/wrmsr.h
> @@ -0,0 +1,32 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2019  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published =
by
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
> +#ifndef GRUB_WRMSR_H
> +#define GRUB_WRMSR_H 1
> +
> +/* TODO: Add a general protection exception handler.
> +         Accessing a reserved or unimplemented MSR address results in =
a GP#. */
> +
> +extern __inline void grub_msr_write(grub_uint32_t msr_id, =
grub_uint64_t msr_value)

Also here:

In file included from commands/i386/wrmsr.c:29:0:
../include/grub/i386/wrmsr.h:27:20: error: no previous prototype for =
_grub_msr_write_ [-Werror=3Dmissing-prototypes]
 extern inline void grub_msr_write(grub_uint32_t msr_id, grub_uint64_t =
msr_value)
                    ^
cc1: all warnings being treated as errors

I believe it would be best to either provide a global definition for the =
function, or declare the functions as static inline, or move them into =
the c file, since neither is used elsewhere. If you would like me to fix =
it, let me know the approach you would like to see done.

> +{
> +    grub_uint32_t low =3D msr_value, high =3D msr_value >> 32;
> +
> +    asm volatile ( "wrmsr" : : "c"(msr_id), "a"(low), "d"(high) );
> +}
> +
> +#endif /* GRUB_WRMSR_H */
> --=20
> 2.17.1
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


