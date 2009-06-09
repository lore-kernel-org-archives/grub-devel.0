Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ME6gq-0005Ex-2v
	for mharc-grub-devel@gnu.org; Tue, 09 Jun 2009 15:08:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ME6go-0005D6-Hj
	for grub-devel@gnu.org; Tue, 09 Jun 2009 15:08:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ME6gj-00056B-Jh
	for grub-devel@gnu.org; Tue, 09 Jun 2009 15:08:54 -0400
Received: from [199.232.76.173] (port=40673 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ME6gj-00055f-Bg
	for grub-devel@gnu.org; Tue, 09 Jun 2009 15:08:49 -0400
Received: from mail-ew0-f225.google.com ([209.85.219.225]:46610)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1ME6gi-0006Cr-FF
	for grub-devel@gnu.org; Tue, 09 Jun 2009 15:08:49 -0400
Received: by mail-ew0-f225.google.com with SMTP id 25so245851ewy.42
	for <grub-devel@gnu.org>; Tue, 09 Jun 2009 12:08:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=dZEdXf16QJxH2tyR/il0NuIXlvQ+mme5BHhMI4Qv9Os=;
	b=XyMdYSazrRQoZyyxiPdaxBGFbaL48GmVICotA8irQWHtAYSNaM9GFcVOUZnqoBnOPd
	wIBowJmOiDa2r8gWkKppcZf+vjh6PBvtANi6gHEQLabXEMhRLiGQy6DQHkVSppgJqClw
	fVdT0AantbODG4ZZTSZ6sk2ksil4XHqebtb00=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=v/xm6a/8Xq5ldQuHd2KeVZ9oeA1ek2TWJwzYZxXe9JuyYo9Cy6+sotmpuS/NtUf5F1
	LYHIQ99hUoBZzNX5zWi78J0Eu/VU+JsUN/ZeyEzm3bRvXEJVvtYjn+13w2U8QE5EVUho
	J1fsBBkPXf3HmVRstR+sNXFA6NL2J/nQ+dWj0=
MIME-Version: 1.0
Received: by 10.210.87.14 with SMTP id k14mr6145746ebb.98.1244574527942; Tue, 
	09 Jun 2009 12:08:47 -0700 (PDT)
In-Reply-To: <49FAFA82.8000003@gmail.com>
References: <49FAFA82.8000003@gmail.com>
Date: Tue, 9 Jun 2009 21:08:47 +0200
Message-ID: <d7ead6de0906091208v3be1ecb7k6283a982b3ee4576@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [Fwd: [PATCH] Some pxe fixes.]
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 09 Jun 2009 19:08:54 -0000

Hello. Sorry that this mail was overlooked

On Fri, May 1, 2009 at 3:34 PM, Michel Hermier<michel.hermier@gmail.com> wr=
ote:
> Hi,
>
> I was toying with pxe and noticed some errors in the code small errors
> in the code. In the file read method it is possible to return error
> codes instead of amount read. This patch fix that by setting the error
> and returning -1 instead.
Comitted this part. Thank you for noticing this bug
> It also fix some coding style by removing tabs
> and use UNUSED macro.
grub2 equally uses the both approaches. Unless it creates problems
with compilers I don't see any urge to make it uniform
>
> Michel
>
>
> Index: ChangeLog
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- ChangeLog =A0 (r=E9vision 2154)
> +++ ChangeLog =A0 (copie de travail)
> @@ -1,3 +1,9 @@
> +2009-05-01 =A0Michel Hermier =A0<michel.hermier@gmail.com>
> +
> + =A0 =A0 =A0 * fs/i386/pc/pxe.c (grub_pxefs_read): Fix returned values.
> + =A0 =A0 =A0 Returning error codes as grub_size_t is a bad idea. Fixing
> + =A0 =A0 =A0 indent style and use UNUSED macro while at it.
> +
> =A02009-04-30 =A0David S. Miller =A0<davem@davemloft.net>
>
> =A0 =A0 =A0 =A0* util/hostdisk.c (device_is_wholedisk): New function.
> Index: fs/i386/pc/pxe.c
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- fs/i386/pc/pxe.c =A0 =A0(r=E9vision 2154)
> +++ fs/i386/pc/pxe.c =A0 =A0(copie de travail)
> @@ -72,24 +72,24 @@
> =A0}
>
> =A0static void
> -grub_pxe_close (grub_disk_t disk __attribute((unused)))
> +grub_pxe_close (grub_disk_t disk UNUSED)
> =A0{
> =A0}
>
> =A0static grub_err_t
> -grub_pxe_read (grub_disk_t disk __attribute((unused)),
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 grub_disk_addr_t sector __attribute((unused=
)),
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 grub_size_t size __attribute((unused)),
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 char *buf __attribute((unused)))
> +grub_pxe_read (grub_disk_t disk UNUSED,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 grub_disk_addr_t sector UNUSED,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 grub_size_t size UNUSED,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 char *buf UNUSED)
> =A0{
> =A0 return GRUB_ERR_OUT_OF_RANGE;
> =A0}
>
> =A0static grub_err_t
> -grub_pxe_write (grub_disk_t disk __attribute((unused)),
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_disk_addr_t sector __attribute((unu=
sed)),
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_size_t size __attribute((unused)),
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0const char *buf __attribute((unused)))
> +grub_pxe_write (grub_disk_t disk UNUSED,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_disk_addr_t sector UNUSED,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_size_t size UNUSED,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0const char *buf UNUSED)
> =A0{
> =A0 return GRUB_ERR_OUT_OF_RANGE;
> =A0}
> @@ -108,8 +108,8 @@
>
> =A0static grub_err_t
> =A0grub_pxefs_dir (grub_device_t device UNUSED, const char *path UNUSED,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 int (*hook) (const char *filename,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0const struct gru=
b_dirhook_info *info) UNUSED)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0int (*hook) (const char *filename,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 const struct gr=
ub_dirhook_info *info) UNUSED)
> =A0{
> =A0 return GRUB_ERR_NONE;
> =A0}
> @@ -189,8 +189,11 @@
>
> =A0 pn =3D grub_divmod64 (file->offset, data->block_size, &r);
> =A0 if (r)
> - =A0 =A0return grub_error (GRUB_ERR_BAD_FS,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 "read access must be aligne=
d to packet size");
> + =A0 =A0{
> + =A0 =A0 =A0grub_error (GRUB_ERR_BAD_FS,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0"read access must be aligned to pack=
et size");
> + =A0 =A0 =A0return -1;
> + =A0 =A0}
>
> =A0 if ((curr_file !=3D file) || (data->packet_number > pn))
> =A0 =A0 {
> @@ -206,7 +209,10 @@
> =A0 =A0 =A0 o.packet_size =3D data->block_size;
> =A0 =A0 =A0 grub_pxe_call (GRUB_PXENV_TFTP_OPEN, &o);
> =A0 =A0 =A0 if (o.status)
> - =A0 =A0 =A0 =A0return grub_error (GRUB_ERR_BAD_FS, "open fails");
> + =A0 =A0 =A0 =A0{
> + =A0 =A0 =A0 =A0 =A0grub_error (GRUB_ERR_BAD_FS, "open fails");
> + =A0 =A0 =A0 =A0 =A0return -1;
> + =A0 =A0 =A0 =A0}
> =A0 =A0 =A0 data->packet_number =3D 0;
> =A0 =A0 =A0 curr_file =3D file;
> =A0 =A0 }
> @@ -246,8 +252,8 @@
> =A0}
>
> =A0static grub_err_t
> -grub_pxefs_label (grub_device_t device __attribute ((unused)),
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0char **label __attribute ((unused)))
> +grub_pxefs_label (grub_device_t device UNUSED,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0char **label UNUSED)
> =A0{
> =A0 *label =3D 0;
> =A0 return GRUB_ERR_NONE;
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko


