Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Piwil-0005Jj-TO
	for mharc-grub-devel@gnu.org; Fri, 28 Jan 2011 17:23:11 -0500
Received: from [140.186.70.92] (port=44239 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Piwii-0005Ii-3f
	for grub-devel@gnu.org; Fri, 28 Jan 2011 17:23:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Piwig-0004HS-Th
	for grub-devel@gnu.org; Fri, 28 Jan 2011 17:23:07 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:52025)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Piwig-0004H9-Eb
	for grub-devel@gnu.org; Fri, 28 Jan 2011 17:23:06 -0500
Received: by wyj26 with SMTP id 26so3962775wyj.0
	for <grub-devel@gnu.org>; Fri, 28 Jan 2011 14:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=Qge5nPif/fHC3VD0jMWACdKdwLIlSH3V7OPXMM4YNM8=;
	b=UukIPqj+DbTyt2nAjJjxFTnAPZt2LsPMxeYuc26VLD2yEg4XGiF5D+O6BJD6Un9Uiv
	zS7RVDxvV6w4XUV2c97wnamyixebDZUHD4Qjt0KaJ+7BlvkI8TGsK0+8f1qbfFOBSNfl
	UNcV673RiPSLf1Tix6Mgoj4+gA5pmIdOinWD4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=SGuwzY7eovWjlFy0dXzjWQXg3QR5CoMjvhnFqaul9rs+zgG6vp8dGkpuQI+YwJ2JAm
	8M+6fnGMR4WqDox5/9AZNX7iuezmXFk+KpG5BQofBFOJoxIN3oZ51cPKzGyTcSiAnJhh
	tUihdLVL0Iku5yFG1XLorCDl3dRsheAkVak3Y=
Received: by 10.227.133.10 with SMTP id d10mr3354074wbt.82.1296253385261;
	Fri, 28 Jan 2011 14:23:05 -0800 (PST)
Received: from debian.x201.phnet (vpn-global-dhcp3-080.ethz.ch
	[129.132.210.80])
	by mx.google.com with ESMTPS id u9sm2953355wbg.12.2011.01.28.14.22.04
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 28 Jan 2011 14:23:04 -0800 (PST)
Message-ID: <4D43418B.1040102@gmail.com>
Date: Sat, 29 Jan 2011 01:22:03 +0300
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <Pine.LNX.4.64.1101282233550.2966@boston.corp.fedex.com>
In-Reply-To: <Pine.LNX.4.64.1101282233550.2966@boston.corp.fedex.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig9F79DA18C5915501CABFD73D"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
Subject: Re: grub2 vga problem with [revno: 3054]
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 28 Jan 2011 22:23:09 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig9F79DA18C5915501CABFD73D
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/28/2011 05:35 PM, Jeff Chua wrote:
>
> It seems after revno: 3504 is applied, booting linux with
> terminal_output gfxterm and background_image caused the screen to
> hang. Reverting the patch solves the problem.
>
Have you tried
gfxpayloadforcelfb=3Dy
?
>
> Thanks,
> Jeff
>
> ------------------------------------------------------------
> revno: 3054
> committer: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
> branch nick: grub
> timestamp: Tue 2011-01-11 00:02:01 +0100
> message:
>         Pass more appropriate video id to Linux.
>
>         * grub-core/loader/i386/linux.c (grub_linux_setup_video): Use
>         grub_video_get_driver_id and variable gfxpayloadforcelfb to
>         fill have_vga.
>         (grub_linux_boot): Rely on grub_linux_setup_video to fill
> have_vga and
>         shift params->lfb_size.
>         * include/grub/i386/linux.h: Make an enume out of have_vga
> values.
> ------------------------------------------------------------
>
>
> --- grub2/grub-core/loader/i386/linux.c    2011-01-11
> 08:59:20.000000000 +0800
> +++ grub2/grub-core/loader/i386/linux.c    2011-01-28
> 16:23:45.000000000 +0800
> @@ -310,6 +310,13 @@
>    struct grub_video_mode_info mode_info;
>    void *framebuffer;
>    grub_err_t err;
> +  grub_video_driver_id_t driver_id;
> +  char *gfxlfbvar =3D grub_env_get ("gfxpayloadforcelfb");
> +
> +  driver_id =3D grub_video_get_driver_id ();
> +
> +  if (driver_id =3D=3D GRUB_VIDEO_DRIVER_NONE)
> +    return 1;
>
>    err =3D grub_video_get_info_and_fini (&mode_info, &framebuffer);
>
> @@ -336,12 +343,40 @@
>    params->reserved_mask_size =3D mode_info.reserved_mask_size;
>    params->reserved_field_pos =3D mode_info.reserved_field_pos;
>
> +  if (gfxlfbvar && (gfxlfbvar[0] =3D=3D '1' || gfxlfbvar[0] =3D=3D 'y'=
))
> +    params->have_vga =3D GRUB_VIDEO_LINUX_TYPE_SIMPLE;
> +  else
> +    {
> +      switch (driver_id)
> +    {
> +    case GRUB_VIDEO_DRIVER_VBE:
> +      params->lfb_size >>=3D 16;
> +      params->have_vga =3D GRUB_VIDEO_LINUX_TYPE_VESA;
> +      break;
> + +    case GRUB_VIDEO_DRIVER_EFI_UGA:
> +    case GRUB_VIDEO_DRIVER_EFI_GOP:
> +      params->have_vga =3D GRUB_VIDEO_LINUX_TYPE_EFIFB;
> +      break;
> +
> +      /* FIXME: check if better id is available.  */
> +    case GRUB_VIDEO_DRIVER_SM712:
> +    case GRUB_VIDEO_DRIVER_VGA:
> +    case GRUB_VIDEO_DRIVER_CIRRUS:
> +    case GRUB_VIDEO_DRIVER_BOCHS:
> +      /* Make gcc happy. */
> +    case GRUB_VIDEO_DRIVER_SDL:
> +    case GRUB_VIDEO_DRIVER_NONE:
> +      params->have_vga =3D GRUB_VIDEO_LINUX_TYPE_SIMPLE;
> +      break;
> +    }
> +    }
>
>  #ifdef GRUB_MACHINE_PCBIOS
>    /* VESA packed modes may come with zeroed mask sizes, which need
>       to be set here according to DAC Palette width.  If we don't,
>       this results in Linux displaying a black screen.  */
> -  if (mode_info.bpp <=3D 8)
> +  if (driver_id =3D=3D GRUB_VIDEO_DRIVER_VBE && mode_info.bpp <=3D 8)
>      {
>        struct grub_vbe_info_block controller_info;
>        int status;
> @@ -454,15 +489,7 @@
>        grub_errno =3D GRUB_ERR_NONE;
>      }
>
> -  if (! grub_linux_setup_video (params))
> -    {
> -      /* Use generic framebuffer unless VESA is known to be
> supported.  */
> -      if (params->have_vga !=3D GRUB_VIDEO_LINUX_TYPE_VESA)
> -    params->have_vga =3D GRUB_VIDEO_LINUX_TYPE_SIMPLE;
> -      else
> -    params->lfb_size >>=3D 16;
> -    }
> -  else
> +  if (grub_linux_setup_video (params))
>      {
>  #if defined (GRUB_MACHINE_PCBIOS) || defined (GRUB_MACHINE_COREBOOT)
> || defined (GRUB_MACHINE_QEMU)
>        params->have_vga =3D GRUB_VIDEO_LINUX_TYPE_TEXT;
> @@ -768,10 +795,6 @@
>          break;
>            }
>
> -        /* We can't detect VESA, but user is implicitly telling us
> that it
> -           is built-in because `vga=3D' parameter was used.  */
> -        params->have_vga =3D GRUB_VIDEO_LINUX_TYPE_VESA;
> -
>          linux_mode =3D &grub_vesa_mode_table[vid_mode
>                             - GRUB_VESA_MODE_TABLE_START];
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig9F79DA18C5915501CABFD73D
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk1DQYsACgkQNak7dOguQgnVGQD/YIHBmx6xsqhL9pnOGJ2EOX8d
ctig5gSai4nFuqu75CkA/3OK09fTfHVbr9En58SVIZaxOkhTXGcTuHA3uw0T2vuD
=2Wqw
-----END PGP SIGNATURE-----

--------------enig9F79DA18C5915501CABFD73D--

