Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cb63R-0003iX-It
	for mharc-grub-devel@gnu.org; Tue, 07 Feb 2017 08:43:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56618)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cb63M-0003iI-D9
	for grub-devel@gnu.org; Tue, 07 Feb 2017 08:43:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cb63H-0002dq-IG
	for grub-devel@gnu.org; Tue, 07 Feb 2017 08:43:28 -0500
Received: from mail-wm0-x233.google.com ([2a00:1450:400c:c09::233]:36324)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cb63H-0002dT-Bv
	for grub-devel@gnu.org; Tue, 07 Feb 2017 08:43:23 -0500
Received: by mail-wm0-x233.google.com with SMTP id c85so161512452wmi.1
	for <grub-devel@gnu.org>; Tue, 07 Feb 2017 05:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:content-transfer-encoding:mime-version:date:subject:message-id
	:references:in-reply-to:to;
	bh=IerHPerKJaveWyt6yfesG6NoBi2S5n9uMV03CSzd+xE=;
	b=nXkaBdwTnTMqd9imaODhbgASQCnC1xQB5JLmDhT9H9sNV3HSXwR4cuhN46owReFM1L
	w8IVuVkhPTKVUm7+M83Ki7Tk+n359oLi6em7oQMTXrh0kLZhIlShR/6DZHZXgLZO5IMz
	7p4ESDwN0FD4srCbrMIXMgQ79ol7IE8/D06IgHhKW706aopZ6S0sRDHLNbGbbBypERs5
	KaSSmYXD42zrJ9yQXv6GV3LGlAVpSSwgub86WwnzsyCn2wzthqtUCD3VEskAucBPwrzO
	IEZo4oVL6OJ/OokDHN81p4+6flTuMwalZOUx3Z9SGMMB7tl3183ca6MTLvBMv0uLx9JS
	OLXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:content-transfer-encoding:mime-version:date
	:subject:message-id:references:in-reply-to:to;
	bh=IerHPerKJaveWyt6yfesG6NoBi2S5n9uMV03CSzd+xE=;
	b=apk9eUZH3o7ypXpuCpVV9XL49dl7IM+oZ4+I1AcPQMFvXAHqdGNcQT6/PV8diLUuCV
	RCi1LOQ0mVDn20quO5We4BywgV8zEAlnjiA4xbssARVtKiuW3++E95nLSEEssM6eagX3
	R+uV97fS2+hFuKfIksuruoz/Rg+rAlqhlfMLPLXDFNEMz/3eB0/Myt7YNh2X1Lw41JVu
	K/kvA/m5G5aa71WPSn86vDpaPeFrPWkAn+OpwmIXIOV5YVr1KgrOCB6r2qvzhB33Qfn1
	VUComsUrGxIv/7FOKg/GpjJrAAPmqDSP4CgJSSul3Jmnq5hYGstyQhvzfhINJEcovIOe
	KLBw==
X-Gm-Message-State: AIkVDXLlFztu7v9+9wHr4rHnS4/+dfaFXbi5SvnEWrCdBsxOyda6EYCASG/SgSdpyxx8/w==
X-Received: by 10.223.150.84 with SMTP id c20mr14238688wra.178.1486475001917; 
	Tue, 07 Feb 2017 05:43:21 -0800 (PST)
Received: from [192.168.80.223] (mail.ictgmbh.net. [93.159.254.98])
	by smtp.gmail.com with ESMTPSA id
	198sm18909829wmn.11.2017.02.07.05.43.21 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 07 Feb 2017 05:43:21 -0800 (PST)
From: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain;
	charset=koi8-r
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (1.0)
Date: Tue, 7 Feb 2017 14:43:20 +0100
Subject: Re: xen: Fix handling of GRUB chainloading.
Message-Id: <F3BF1CE2-82B0-46C3-8AF2-6F46C8A7FFED@gmail.com>
References: <CAEaD8JNzCMQuLAKKR+rUFiJTr7dB3vPkOcOTFcaa0y6Bgxj_fQ@mail.gmail.com>
In-Reply-To: <CAEaD8JNzCMQuLAKKR+rUFiJTr7dB3vPkOcOTFcaa0y6Bgxj_fQ@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: iPhone Mail (14D27)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::233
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
X-List-Received-Date: Tue, 07 Feb 2017 13:43:32 -0000

I'm not familiar with code, so go ahead if you are sure it is bug fix.

=EF=D4=D0=D2=C1=D7=CC=C5=CE=CF =D3 iPhone

> 7 =C6=C5=D7=D2. 2017 =C7., =D7 0:50, Vladimir 'phcoder' Serbinenko <phcode=
r@gmail.com> =CE=C1=D0=C9=D3=C1=CC(=C1):
>=20
> In case of GRUB we put remapper after domain pages and not at 0x0.
> In this case we use max_addr to put remapper. Unfortunately we increment
> max_addr as well in this case resulting in virt mapping mapping page
> at old max_addr and trying to boot using new max_addr.
>=20
> Daniel, Andrei, Alexander, do you agree that it should go into 2.02?
>=20
> Closes 46014.
> ---
>  grub-core/loader/i386/xen.c | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
>=20
> diff --git a/grub-core/loader/i386/xen.c b/grub-core/loader/i386/xen.c
> index 51d1ddd..3073f64 100644
> --- a/grub-core/loader/i386/xen.c
> +++ b/grub-core/loader/i386/xen.c
> @@ -419,8 +419,6 @@ grub_xen_pt_alloc (void)
>        try_virt_end =3D ALIGN_UP (xen_state.xen_inf.virt_base +
>  			       page2offset (nr_need_pages) +
>  			       ADDITIONAL_SIZE + STACK_SIZE, ALIGN_SIZE);
> -      if (!xen_state.xen_inf.virt_base)
> -	try_virt_end +=3D PAGE_SIZE;
> =20
>        err =3D get_pgtable_size (xen_state.xen_inf.virt_base, try_virt_end=
,
>  			      nr_info_pages);
> @@ -433,7 +431,7 @@ grub_xen_pt_alloc (void)
>        if (xen_state.xen_inf.virt_base)
>  	err =3D get_pgtable_size (0, PAGE_SIZE, nr_need_pages);
>        else
> -	err =3D get_pgtable_size (try_virt_end - PAGE_SIZE, try_virt_end,
> +	err =3D get_pgtable_size (try_virt_end, try_virt_end + PAGE_SIZE,
>  				nr_need_pages);
>        if (err)
>  	return err;
> --=20
> 2.9.3
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

