Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gP3xR-000209-N9
	for mharc-grub-devel@gnu.org; Tue, 20 Nov 2018 06:12:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52589)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1gP3xP-0001xd-D2
	for grub-devel@gnu.org; Tue, 20 Nov 2018 06:12:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1gP3xL-0008LV-Qo
	for grub-devel@gnu.org; Tue, 20 Nov 2018 06:12:39 -0500
Received: from foss.arm.com ([217.140.101.70]:54640)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1gP3xL-0008Iv-Kr
	for grub-devel@gnu.org; Tue, 20 Nov 2018 06:12:35 -0500
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.72.51.249])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BB02F15BE;
	Tue, 20 Nov 2018 03:12:34 -0800 (PST)
Received: from [10.1.196.50] (e108454-lin.cambridge.arm.com [10.1.196.50])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CE4A53F575;
	Tue, 20 Nov 2018 03:12:33 -0800 (PST)
Subject: =?UTF-8?Q?Re=3a_arm64/xen=3a_Fix_too_few_arguments_to_function_?=
	=?UTF-8?B?4oCYZ3J1Yl9jcmVhdGVfbG9hZGVyX2NtZGxpbmXigJk=?=
To: Lee Jones <lee.jones@linaro.org>, Daniel Kiper <dkiper@net-space.pl>
Cc: Fu Wei Fu <fu.wei@linaro.org>, Leif Lindholm <leif.lindholm@linaro.org>,
	The development of GNU GRUB <grub-devel@gnu.org>
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
	<CADyBb7uFY5dmc8buKtR9P530FxcNkAREB6RsouPRD5TYxz8TCg@mail.gmail.com>
	<20181116140737.wuox7v63y6lt2ymt@tomti.i.net-space.pl>
	<20181120104504.GM3513@dell>
From: Julien Grall <julien.grall@arm.com>
Message-ID: <f44c5a42-f427-5b85-28ab-aaecff850b72@arm.com>
Date: Tue, 20 Nov 2018 11:12:32 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.2.1
MIME-Version: 1.0
In-Reply-To: <20181120104504.GM3513@dell>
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
X-List-Received-Date: Tue, 20 Nov 2018 11:12:40 -0000



On 20/11/2018 10:45, Lee Jones wrote:
> From: Lee Jones <lee.jones@linaro.org>
>=20
> arm64/xen: Fix too few arguments to function =E2=80=98grub_create_loade=
r_cmdline=E2=80=99
>     =20
> Without this fix, building xen_boot.c omits:
>     =20
> loader/arm64/xen_boot.c: In function =E2=80=98xen_boot_binary_load=E2=80=
=99:
> loader/arm64/xen_boot.c:370:7: error: too few arguments to function =E2=
=80=98grub_create_loader_cmdline=E2=80=99
>         grub_create_loader_cmdline (argc - 1, argv + 1, binary->cmdline=
,
>         ^~~~~~~~~~~~~~~~~~~~~~~~~~
> In file included from loader/arm64/xen_boot.c:36:0:
> ../include/grub/lib/cmdline.h:29:12: note: declared here
>   grub_err_t grub_create_loader_cmdline (int argc, char *argv[], char *=
buf,
>=20
> Signed-off-by: Lee Jones <lee.jones@linaro.org>

Reviewed-by: Julien Grall <julien.grall@arm.com>

Cheers,

>=20
> diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64=
/xen_boot.c
> index 1003a0b99..33a855df4 100644
> --- a/grub-core/loader/arm64/xen_boot.c
> +++ b/grub-core/loader/arm64/xen_boot.c
> @@ -368,7 +368,8 @@ xen_boot_binary_load (struct xen_boot_binary *binar=
y, grub_file_t file,
>            return;
>          }
>         grub_create_loader_cmdline (argc - 1, argv + 1, binary->cmdline=
,
> -                                 binary->cmdline_size);
> +                                 binary->cmdline_size,
> +                                 GRUB_VERIFY_KERNEL_CMDLINE);
>         grub_dprintf ("xen_loader",
>                      "Xen_boot cmdline @ %p %s, size: %d\n",
>                      binary->cmdline, binary->cmdline, binary->cmdline_=
size);
>=20

--=20
Julien Grall

