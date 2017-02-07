Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cb4Nh-0001Bg-Ak
	for mharc-grub-devel@gnu.org; Tue, 07 Feb 2017 06:56:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58934)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cb4Nb-00018j-Uw
	for grub-devel@gnu.org; Tue, 07 Feb 2017 06:56:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cb4NY-0004NG-TP
	for grub-devel@gnu.org; Tue, 07 Feb 2017 06:56:16 -0500
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:33352)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cb4NY-0004MH-Ms
	for grub-devel@gnu.org; Tue, 07 Feb 2017 06:56:12 -0500
Received: by mail-wm0-x236.google.com with SMTP id t18so41964844wmt.0
	for <grub-devel@gnu.org>; Tue, 07 Feb 2017 03:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:content-transfer-encoding:mime-version:date:subject:message-id
	:references:in-reply-to:to;
	bh=XWyQTiFr8E3E2GKL3wM3AAVJSivO4WDNovRFCnkZzb4=;
	b=l7hkOCH4VLtZItcOUwIeJgGh2qp7dBA3X4XDDH6nu2Xk8Nx0zyedESF1klwNFgJ+JW
	YfhVANmi/54NYarbiV2LNb+dAZ4mERALj+6UZpoc9uD2rmDKmLW7mZhFw2SLZAGdjDkG
	Ffw5qQ66vFh68kj7JN2XgXXBb3TGQ9NUpnAR6IocjT+GrVE/h6oafcz7vwcK+kXau5Kx
	dutQdXln1Oop64eO1A9enEZ4BjdNMjLYs86CkVsX91y3IebCukCHXhG3m7eEx73URQm3
	u9E9RM70ojJxRoUUXhEogZ/eAF1rQfEBfx5RUWM4hem9NEAjf573OxsE2fwt+LsAMdwg
	MRqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:content-transfer-encoding:mime-version:date
	:subject:message-id:references:in-reply-to:to;
	bh=XWyQTiFr8E3E2GKL3wM3AAVJSivO4WDNovRFCnkZzb4=;
	b=lEHMZPPSOEoYMqz430SGRG4UtKMqvqytbA/+Jyhwfk8rW1j3ByGWDoGN3XsEP7a6gz
	sDtKJEhZfwtsUVK+c5vGTH2d0Od9VTeeaHz4LYOoBXsyyz6aIeElDiuxPCauwb7sorx/
	XuCNbYHasF/36bD7wVhkoLN27BpL3jI9y2D7t5DPGwnlvFqdh4X1Cutj/+WKy7jZlmEX
	tph/iaDGtOgnLHRzNbvmJ0OFSk39TJldeF1k3FdcEppsBscf9CM0sDCYHqOL7/bbupG9
	VreeRsW791HguboeHuH900RGoX9id5oK3tkLH9RDJG+OuTL5jGKa3NzA5tiZMAifnQW0
	Z6Qg==
X-Gm-Message-State: AMke39mf5/kSyQlDMkmuh+Rlv2UGVXrF2Xe6mFXEthH+efb4HAFdBoQUweiwTRQ5/4DESg==
X-Received: by 10.28.218.4 with SMTP id r4mr12158088wmg.105.1486468569919;
	Tue, 07 Feb 2017 03:56:09 -0800 (PST)
Received: from [192.168.80.223] (mail.ictgmbh.net. [93.159.254.98])
	by smtp.gmail.com with ESMTPSA id
	u198sm18385239wmf.9.2017.02.07.03.56.09 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 07 Feb 2017 03:56:09 -0800 (PST)
From: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain;
	charset=koi8-r
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (1.0)
Date: Tue, 7 Feb 2017 12:56:08 +0100
Subject: Re: xen: Fix parsing of XZ kernel.
Message-Id: <398787D1-350B-4E21-92A6-696E23259F9C@gmail.com>
References: <CAEaD8JPwUY5epqJ+=Qsmjx4C=aXJvAV2m6Ru7p1z_ndCQSpsAw@mail.gmail.com>
In-Reply-To: <CAEaD8JPwUY5epqJ+=Qsmjx4C=aXJvAV2m6Ru7p1z_ndCQSpsAw@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: iPhone Mail (14D27)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::236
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
X-List-Received-Date: Tue, 07 Feb 2017 11:56:20 -0000



=EF=D4=D0=D2=C1=D7=CC=C5=CE=CF =D3 iPhone

> 7 =C6=C5=D7=D2. 2017 =C7., =D7 0:51, Vladimir 'phcoder' Serbinenko <phcode=
r@gmail.com> =CE=C1=D0=C9=D3=C1=CC(=C1):
>=20
> In case of xz, the uncompressed size is appended to xz data which confuses=

> our xz decompressor. Trim it.
>=20
> Daniel, Andrei, Alexander, do you agree that this should go into 2.02?
> ---
>  grub-core/loader/i386/xen_file.c | 30 ++++++++++++++++++++++++------
>  1 file changed, 24 insertions(+), 6 deletions(-)
>=20
> diff --git a/grub-core/loader/i386/xen_file.c b/grub-core/loader/i386/xen_=
file.c
> index 37f9ad8..eabaf8f 100644
> --- a/grub-core/loader/i386/xen_file.c
> +++ b/grub-core/loader/i386/xen_file.c
> @@ -26,6 +26,8 @@ grub_xen_file (grub_file_t file)
>    grub_elf_t elf;
>    struct linux_kernel_header lh;
>    grub_file_t off_file;
> +  grub_uint32_t payload_offset, payload_length;
> +  grub_uint8_t magic[6];
> =20
>    elf =3D grub_elf_file (file, file->name);
>    if (elf)
> @@ -46,20 +48,36 @@ grub_xen_file (grub_file_t file)
>        return NULL;
>      }
> =20
> -  if (lh.payload_length < 4)
> +  payload_length =3D lh.payload_length;
> +  payload_offset =3D (lh.setup_sects + 1) * 512
> +    + lh.payload_offset;
> +
> +  if (payload_length < sizeof (magic))
>      {
>        grub_error (GRUB_ERR_BAD_OS, "payload too short");
>        return NULL;
>      }
> =20
>    grub_dprintf ("xen", "found bzimage payload 0x%llx-0x%llx\n",
> -		(unsigned long long) (lh.setup_sects + 1) * 512
> -		+ lh.payload_offset,
> +		(unsigned long long) payload_offset,
>  		(unsigned long long) lh.payload_length);
> =20
> -  off_file =3D grub_file_offset_open (file, (lh.setup_sects + 1) * 512
> -				    + lh.payload_offset,
> -				    lh.payload_length);
> +  grub_file_seek (file, payload_offset);
> +
> +  if (grub_file_read (file, &magic, sizeof (magic)) !=3D sizeof (magic))
> +    {
> +      if (!grub_errno)
> +	grub_error (GRUB_ERR_BAD_OS, N_("premature end of file %s"),
> +		    file->name);
> +      goto fail;
> +    }
> +
> +  /* Kernel suffixes xz payload with their uncompressed size.
> +     Trim it.  */
> +  if (grub_memcmp (magic, "\3757zXZ\0", 6) =3D=3D 0)

s/6/sizeof (magic)/ and magic string should better be defined (do not we use=
 it already somewhere?)

ok otherwise=20

> +    payload_length -=3D 4;
> +  off_file =3D grub_file_offset_open (file, payload_offset,
> +				    payload_length);
>    if (!off_file)
>      goto fail;
> =20
> --=20
> 2.9.3
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

