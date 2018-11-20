Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gP3rA-0004Zz-3n
	for mharc-grub-devel@gnu.org; Tue, 20 Nov 2018 06:06:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50633)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1gP3r7-0004XW-JI
	for grub-devel@gnu.org; Tue, 20 Nov 2018 06:06:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1gP3r3-0000jD-QA
	for grub-devel@gnu.org; Tue, 20 Nov 2018 06:06:09 -0500
Received: from foss.arm.com ([217.140.101.70]:54540)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1gP3r1-0000Yx-MI
	for grub-devel@gnu.org; Tue, 20 Nov 2018 06:06:05 -0500
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.72.51.249])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6665A15AB;
	Tue, 20 Nov 2018 03:06:01 -0800 (PST)
Received: from [10.1.196.50] (e108454-lin.cambridge.arm.com [10.1.196.50])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 775923F575;
	Tue, 20 Nov 2018 03:06:00 -0800 (PST)
Subject: =?UTF-8?Q?Re=3a_arm64/xen=3a_Fix_too_few_arguments_to_function_?=
	=?UTF-8?B?4oCYZ3J1Yl9maWxlX29wZW7igJk=?=
To: Lee Jones <lee.jones@linaro.org>, Daniel Kiper <dkiper@net-space.pl>
Cc: Fu Wei Fu <fu.wei@linaro.org>, Leif Lindholm <leif.lindholm@linaro.org>,
	The development of GNU GRUB <grub-devel@gnu.org>
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
	<CADyBb7uFY5dmc8buKtR9P530FxcNkAREB6RsouPRD5TYxz8TCg@mail.gmail.com>
	<20181116140737.wuox7v63y6lt2ymt@tomti.i.net-space.pl>
	<20181120104840.GO3513@dell>
From: Julien Grall <julien.grall@arm.com>
Message-ID: <2e0da53b-1730-b83a-2748-38d0c03a7ea5@arm.com>
Date: Tue, 20 Nov 2018 11:05:59 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.2.1
MIME-Version: 1.0
In-Reply-To: <20181120104840.GO3513@dell>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 217.140.101.70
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
X-List-Received-Date: Tue, 20 Nov 2018 11:06:10 -0000

Hi Lee,

On 20/11/2018 10:48, Lee Jones wrote:
> From: Lee Jones <lee.jones@linaro.org>
>=20
> arm64/xen: Fix too few arguments to function =E2=80=98grub_file_open=E2=
=80=99
>     =20
> Without this fix xen_boot.c omits:
>     =20
> loader/arm64/xen_boot.c: In function =E2=80=98grub_cmd_xen_module=E2=80=
=99:
> loader/arm64/xen_boot.c:424:10: error: too few arguments to function =E2=
=80=98grub_file_open=E2=80=99
>     file =3D grub_file_open (argv[0]);
>            ^~~~~~~~~~~~~~
> In file included from ../include/grub/cache.h:23:0,
>                   from loader/arm64/xen_boot.c:19:
> ../include/grub/file.h:204:25: note: declared here
>   grub_file_t EXPORT_FUNC(grub_file_open) (const char *name, enum grub_=
file_type type);
>                               ^
> ../include/grub/symbol.h:68:25: note: in definition of macro =E2=80=98E=
XPORT_FUNC=E2=80=99
>   # define EXPORT_FUNC(x) x
>                           ^
> loader/arm64/xen_boot.c: In function =E2=80=98grub_cmd_xen_hypervisor=E2=
=80=99:
> loader/arm64/xen_boot.c:456:10: error: too few arguments to function =E2=
=80=98grub_file_open=E2=80=99
>     file =3D grub_file_open (argv[0]);
>            ^~~~~~~~~~~~~~
>=20
> Signed-off-by: Lee Jones <lee.jones@linaro.org>
>=20
> diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64=
/xen_boot.c
> index 5820412e8..1f49e3278 100644
> --- a/grub-core/loader/arm64/xen_boot.c
> +++ b/grub-core/loader/arm64/xen_boot.c
> @@ -421,7 +421,7 @@ grub_cmd_xen_module (grub_command_t cmd __attribute=
__((unused)),
>  =20
>     grub_dprintf ("xen_loader", "Init module and node info\n");
>  =20
> -  file =3D grub_file_open (argv[0]);
> +  file =3D grub_file_open (argv[0], GRUB_FILE_TYPE_NONE);
>     if (!file)
>       goto fail;
>  =20
> @@ -453,7 +453,7 @@ grub_cmd_xen_hypervisor (grub_command_t cmd __attri=
bute__ ((unused)),
>         goto fail;
>       }
>  =20
> -  file =3D grub_file_open (argv[0]);
> +  file =3D grub_file_open (argv[0], GRUB_FILE_TYPE_NONE);

I would prefer if we try to keep the type similar to x86 Xen. In that cas=
e it=20
would be GRUB_FILE_TYPE_LINUX_KERNEL.

Cheers,

--=20
Julien Grall

