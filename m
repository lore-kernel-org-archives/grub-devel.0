Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gP3mA-0002PA-OL
	for mharc-grub-devel@gnu.org; Tue, 20 Nov 2018 06:01:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49255)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1gP3m3-0002Of-Gn
	for grub-devel@gnu.org; Tue, 20 Nov 2018 06:01:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1gP3m0-00006o-Bm
	for grub-devel@gnu.org; Tue, 20 Nov 2018 06:00:55 -0500
Received: from foss.arm.com ([217.140.101.70]:54438)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1gP3m0-00005D-4E
	for grub-devel@gnu.org; Tue, 20 Nov 2018 06:00:52 -0500
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.72.51.249])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 187D880D;
	Tue, 20 Nov 2018 03:00:50 -0800 (PST)
Received: from [10.1.196.50] (e108454-lin.cambridge.arm.com [10.1.196.50])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2B2FF3F575;
	Tue, 20 Nov 2018 03:00:49 -0800 (PST)
Subject: =?UTF-8?Q?Re=3a_arm64/xen=3a_Fix_implicit_declaration_of_function_?=
	=?UTF-8?B?4oCYZ3J1Yl9maWxlX2ZpbHRlcl9kaXNhYmxlX2NvbXByZXNzaW9u?=
To: Lee Jones <lee.jones@linaro.org>, Daniel Kiper <dkiper@net-space.pl>
Cc: Fu Wei Fu <fu.wei@linaro.org>, Leif Lindholm <leif.lindholm@linaro.org>,
	The development of GNU GRUB <grub-devel@gnu.org>
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
	<CADyBb7uFY5dmc8buKtR9P530FxcNkAREB6RsouPRD5TYxz8TCg@mail.gmail.com>
	<20181116140737.wuox7v63y6lt2ymt@tomti.i.net-space.pl>
	<20181120104656.GN3513@dell>
From: Julien Grall <julien.grall@arm.com>
Message-ID: <d5cfe1c1-c333-2a14-3201-fda0a41399da@arm.com>
Date: Tue, 20 Nov 2018 11:00:47 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.2.1
MIME-Version: 1.0
In-Reply-To: <20181120104656.GN3513@dell>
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
X-List-Received-Date: Tue, 20 Nov 2018 11:01:01 -0000

Hi,

On 20/11/2018 10:46, Lee Jones wrote:
> From: Lee Jones <lee.jones@linaro.org>
>=20
> arm64/xen: Fix implicit declaration of function =E2=80=98grub_file_filt=
er_disable_compression

This patch seems to drop support for --nounzip. Can you explain why?

Note that the option added on Arm64 to keep the compatibility with x86 mu=
ltiboot=20
loading.

Cheers,

>     =20
> Without this fix, building xen_boot.c omits:
>     =20
> loader/arm64/xen_boot.c:433:5: error: implicit declaration of function =
=E2=80=98grub_file_filter_disable_compression=E2=80=99; did you mean =E2=80=
=98grub_file_filter_unregister=E2=80=99? [-Werror=3Dimplicit-function-dec=
laration]
>       grub_file_filter_disable_compression ();
>       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>       grub_file_filter_unregister
> loader/arm64/xen_boot.c:433:5: error: nested extern declaration of =E2=80=
=98grub_file_filter_disable_compression=E2=80=99 [-Werror=3Dnested-extern=
s]
>=20
> Signed-off-by: Lee Jones <lee.jones@linaro.org>
>=20
> diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64=
/xen_boot.c
> index 33a855df4..5820412e8 100644
> --- a/grub-core/loader/arm64/xen_boot.c
> +++ b/grub-core/loader/arm64/xen_boot.c
> @@ -391,7 +391,6 @@ grub_cmd_xen_module (grub_command_t cmd __attribute=
__((unused)),
>  =20
>     struct xen_boot_binary *module =3D NULL;
>     grub_file_t file =3D 0;
> -  int nounzip =3D 0;
>  =20
>     if (!argc)
>       {
> @@ -399,13 +398,6 @@ grub_cmd_xen_module (grub_command_t cmd __attribut=
e__((unused)),
>         goto fail;
>       }
>  =20
> -  if (grub_strcmp (argv[0], "--nounzip") =3D=3D 0)
> -    {
> -      argv++;
> -      argc--;
> -      nounzip =3D 1;
> -    }
> -
>     if (!argc)
>       {
>         grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
> @@ -429,8 +421,6 @@ grub_cmd_xen_module (grub_command_t cmd __attribute=
__((unused)),
>  =20
>     grub_dprintf ("xen_loader", "Init module and node info\n");
>  =20
> -  if (nounzip)
> -    grub_file_filter_disable_compression ();
>     file =3D grub_file_open (argv[0]);
>     if (!file)
>       goto fail;
> diff --git a/grub-core/osdep/generic/blocklist.c b/grub-core/osdep/gene=
ric/blocklist.c
> index 74024fd06..63e0aed35 100644
> --- a/grub-core/osdep/generic/blocklist.c
> +++ b/grub-core/osdep/generic/blocklist.c
> @@ -59,7 +59,6 @@ grub_install_get_blocklist (grub_device_t root_dev,
>  =20
>         grub_disk_cache_invalidate_all ();
>  =20
> -      grub_file_filter_disable_compression ();
>         file =3D grub_file_open (core_path_dev);
>         if (file)
>   	{
> @@ -117,7 +116,6 @@ grub_install_get_blocklist (grub_device_t root_dev,
>  =20
>     grub_file_t file;
>     /* Now read the core image to determine where the sectors are.  */
> -  grub_file_filter_disable_compression ();
>     file =3D grub_file_open (core_path_dev);
>     if (! file)
>       grub_util_error ("%s", grub_errmsg);
>=20

--=20
Julien Grall

