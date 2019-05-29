Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hVwas-00010q-Sg
	for mharc-grub-devel@gnu.org; Wed, 29 May 2019 07:18:06 -0400
Received: from eggs.gnu.org ([209.51.188.92]:44333)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hVwaq-0000yJ-68
	for grub-devel@gnu.org; Wed, 29 May 2019 07:18:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hVwap-0008Mf-44
	for grub-devel@gnu.org; Wed, 29 May 2019 07:18:04 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:55417)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hVwao-0008JU-Nl
	for grub-devel@gnu.org; Wed, 29 May 2019 07:18:03 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44470 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000503AbfE2LR5 convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Wed, 29 May 2019 13:17:57 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 29 May 2019 13:17:51 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: grub-devel@gnu.org, Michael Chang <mchang@suse.com>,
	neil@nmacleod.com
Subject: Re: [PATCH] f2fs: Disable gcc9 -Waddress-of-packed-member
Message-ID: <20190529111751.2kdragltox7dbzjw@tomti.i.net-space.pl>
References: <20190529063454.32016-1-glaubitz@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <20190529063454.32016-1-glaubitz@physik.fu-berlin.de>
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
X-List-Received-Date: Wed, 29 May 2019 11:18:05 -0000

Neil, could you test this patch?

On Wed, May 29, 2019 at 08:34:55AM +0200, John Paul Adrian Glaubitz wro=
te:
> Disable the -Wadress-of-packaed-member diagnostic for the grub_f2fs_l=
abel
> function since the result is found to be false postive.
>
> A pointer to the 'volume_name' member of 'struct grub_f2fs_superblock=
' is
> guaranteed to be aligned as the offset of 'volume_name' within the st=
ruct
> is dividable by the natural alignment on both 32- and 64-bit targets.
>
> grub-core/fs/f2fs.c: In function =E2=80=98grub_f2fs_label=E2=80=99:
> grub-core/fs/f2fs.c:1253:60: error: taking address of packed member o=
f =E2=80=98struct grub_f2fs_superblock=E2=80=99 may result in an unalig=
ned pointer value [-Werror=3Daddress-of-packed-member]
>  1253 |     *label =3D (char *) grub_f2fs_utf16_to_utf8 (data->sblock=
=2Evolume_name);
>       |                                                ~~~~~~~~~~~~^~=
~~~~~~~~~~
> cc1: all warnings being treated as errors
>
> Signed-off-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.d=
e>
> ---
>  grub-core/fs/f2fs.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/grub-core/fs/f2fs.c b/grub-core/fs/f2fs.c
> index bb28b291b..8a9992ca9 100644
> --- a/grub-core/fs/f2fs.c
> +++ b/grub-core/fs/f2fs.c
> @@ -1240,6 +1240,11 @@ grub_f2fs_utf16_to_utf8 (grub_uint16_t *in_buf=
_le)
>    return out_buf;
>  }
>
> +#if __GNUC__ >=3D 9
> +#pragma GCC diagnostic push
> +#pragma GCC diagnostic ignored "-Waddress-of-packed-member"
> +#endif
> +
>  static grub_err_t
>  grub_f2fs_label (grub_device_t device, char **label)
>  {
> @@ -1260,6 +1265,10 @@ grub_f2fs_label (grub_device_t device, char **=
label)
>    return grub_errno;
>  }
>
> +#if __GNUC__ >=3D 9
> +#pragma GCC diagnostic pop
> +#endif
> +
>  static grub_err_t
>  grub_f2fs_uuid (grub_device_t device, char **uuid)
>  {
> --
> 2.20.1

