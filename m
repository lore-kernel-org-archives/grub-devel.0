Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gPU8S-0004if-53
	for mharc-grub-devel@gnu.org; Wed, 21 Nov 2018 10:09:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44716)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPU8Q-0004iZ-W5
	for grub-devel@gnu.org; Wed, 21 Nov 2018 10:09:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPU8M-0000Ht-67
	for grub-devel@gnu.org; Wed, 21 Nov 2018 10:09:46 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:56198)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gPU8L-0000EU-Ko
	for grub-devel@gnu.org; Wed, 21 Nov 2018 10:09:42 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57640 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1881542AbeKUO5v convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Wed, 21 Nov 2018 15:57:51 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 21 Nov 2018 15:57:49 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Lee Jones <lee.jones@linaro.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Julien Grall <julien.grall@arm.com>,
	Leif Lindholm <leif.lindholm@linaro.org>, Fu Wei Fu <fu.wei@linaro.org>
Subject: Re: [PATCH v2] arm64/xen: Fix =?utf-8?Q?to?=
	=?utf-8?Q?o_few_arguments_to_function_=E2=80=98grub=5Ffile=5Fopen?=
	=?utf-8?B?4oCZ?=
Message-ID: <20181121145749.r3ryawpenzpmqgfv@tomti.i.net-space.pl>
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
	<CADyBb7uFY5dmc8buKtR9P530FxcNkAREB6RsouPRD5TYxz8TCg@mail.gmail.com>
	<20181116140737.wuox7v63y6lt2ymt@tomti.i.net-space.pl>
	<20181120104840.GO3513@dell> <20181120113942.GT3513@dell>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <20181120113942.GT3513@dell>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 21 Nov 2018 15:09:47 -0000

On Tue, Nov 20, 2018 at 11:39:42AM +0000, Lee Jones wrote:
> From: Lee Jones <lee.jones@linaro.org>
>
> arm64/xen: Fix too few arguments to function =E2=80=98grub_file_open=E2=
=80=99
>
> Without this fix xen_boot.c omits:
>
> loader/arm64/xen_boot.c: In function =E2=80=98grub_cmd_xen_module=E2=80=
=99:
> loader/arm64/xen_boot.c:424:10: error: too few arguments to function =
=E2=80=98grub_file_open=E2=80=99
>    file =3D grub_file_open (argv[0]);
>           ^~~~~~~~~~~~~~
> In file included from ../include/grub/cache.h:23:0,
>                  from loader/arm64/xen_boot.c:19:
> ../include/grub/file.h:204:25: note: declared here
>  grub_file_t EXPORT_FUNC(grub_file_open) (const char *name, enum grub=
_file_type type);
>                          ^
> ../include/grub/symbol.h:68:25: note: in definition of macro =E2=80=98=
EXPORT_FUNC=E2=80=99
>  # define EXPORT_FUNC(x) x
>                          ^
> loader/arm64/xen_boot.c: In function =E2=80=98grub_cmd_xen_hypervisor=
=E2=80=99:
> loader/arm64/xen_boot.c:456:10: error: too few arguments to function =
=E2=80=98grub_file_open=E2=80=99
>    file =3D grub_file_open (argv[0]);
>           ^~~~~~~~~~~~~~
>
> Signed-off-by: Lee Jones <lee.jones@linaro.org>
>
> diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm=
64/xen_boot.c
> index 117293fb9..1b1dd8c65 100644
> --- a/grub-core/loader/arm64/xen_boot.c
> +++ b/grub-core/loader/arm64/xen_boot.c
> @@ -427,7 +427,7 @@ grub_cmd_xen_module (grub_command_t cmd __attribu=
te__((unused)),
>
>    grub_dprintf ("xen_loader", "Init module and node info\n");
>
> -  file =3D grub_file_open (argv[0]);
> +  file =3D grub_file_open (argv[0], GRUB_FILE_TYPE_LINUX_KERNEL);
>    if (!file)
>      goto fail;
>
> @@ -459,7 +459,7 @@ grub_cmd_xen_hypervisor (grub_command_t cmd __att=
ribute__ ((unused)),
>        goto fail;
>      }
>
> -  file =3D grub_file_open (argv[0]);
> +  file =3D grub_file_open (argv[0], GRUB_FILE_TYPE_LINUX_KERNEL);

Please introduce GRUB_FILE_TYPE_XEN_HYPERVISOR and GRUB_FILE_TYPE_XEN_M=
ODULE.
You can put both of them behind GRUB_FILE_TYPE_MULTIBOOT_MODULE.

Daniel

