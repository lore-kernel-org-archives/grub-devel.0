Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1exdXz-0004aa-19
	for mharc-grub-devel@gnu.org; Sun, 18 Mar 2018 15:00:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60506)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1exdXw-0004aM-SK
	for grub-devel@gnu.org; Sun, 18 Mar 2018 15:00:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1exdXw-0005Lz-26
	for grub-devel@gnu.org; Sun, 18 Mar 2018 15:00:44 -0400
Received: from mail-pg0-x242.google.com ([2607:f8b0:400e:c05::242]:37764)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1exdXv-0005LM-RS
	for grub-devel@gnu.org; Sun, 18 Mar 2018 15:00:43 -0400
Received: by mail-pg0-x242.google.com with SMTP id n11so1332451pgp.4
	for <grub-devel@gnu.org>; Sun, 18 Mar 2018 12:00:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:cc:references:from:message-id:date:user-agent
	:mime-version:in-reply-to;
	bh=UqYsWp6M1Gc8hqPytUd5NnpfQ+HOnnvuP5ZYtOLGmp8=;
	b=mOI5/pj8TM3LIZDtlIXSg7nX0dNjnGE6hBcXe0VlR6atANSGFtETuNUeNFJaJ51mNP
	G7/+rU1CpTs8kVwr5QfzeQK76U+2E0pWAztnVH0KKx3XcmjFRLE2OFztlOmrW0FOhKll
	S+8p2TuAui//lk43R43f0oOAHPvA5PiCt1kKshKnVSxVWrRGGm5W1tFSsiptKMLq6uPJ
	ZvyqATo80H6FHl09EBT0oskMRCd7mWXyGQX2bVotWikqCTu0HW7Pf32pq1R0Jrm84wjn
	581YTgObSFuBKisSO5s6ISsFOYnlZH3y053dXh8r7G07izocNYVtu18kwQ0kHMcrShW0
	gxpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:cc:references:from:message-id:date
	:user-agent:mime-version:in-reply-to;
	bh=UqYsWp6M1Gc8hqPytUd5NnpfQ+HOnnvuP5ZYtOLGmp8=;
	b=EU/xk5zsiNVrSnL/IkH6vma+SqwPEH32+Zo+w1JlAbK7I8boDLP1xigB6IVsvtp17/
	IM+AGHc/+u2GwRTh/MnEC0Q0ZjtrPGcCjqYXySToCSw3NYGACJ7LNl+MtMlVwpb/exaZ
	vLcFlAAYHwf85hMW8Hx9ogOssM12gvfvY28bEYNj9AmGz2GuHx4IWKrwczOL1qeNLiX+
	VxBYYHQirvGr4u53uFBDyxxafq6rQD+Y9+asPag/YoeSVyGYdn/F9jtanstsLNgf5fNo
	HnK+wF53zC1WxHvWIDjSluiD8QdtCY1SIFZJuLCdtW0eHSq1qzarLx1ufAfMYUdZk0o4
	s0XQ==
X-Gm-Message-State: AElRT7G3FScrE6o9NsyCoZtxz+iKpwAKdql+oM+gKYjKEipkjH9fF3y2
	hNlMJYPCL2MLI6V4UOTgZxgk2A==
X-Google-Smtp-Source: AG47ELtfm/G36J4SCWAe3yra+P7XKwTqL8aXynqMvDy+mTveqFRexNgrGdM/UO5A72Maoon2A26u+A==
X-Received: by 10.99.62.193 with SMTP id l184mr6936944pga.87.1521399642379;
	Sun, 18 Mar 2018 12:00:42 -0700 (PDT)
Received: from ?IPv6:2601:602:9c01:e86a:2ec2:3a19:cd81:76ab?
	([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	f82sm28237063pfd.175.2018.03.18.12.00.39
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 18 Mar 2018 12:00:41 -0700 (PDT)
Subject: Re: [GRUB PARTUUID PATCH V5 3/3] Update grub script template files
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
References: <20180204194737.22662-1-nvinson234@gmail.com>
	<20180204194737.22662-4-nvinson234@gmail.com>
	<20180220174551.GH29532@router-fw-old.local.net-space.pl>
From: Nick Vinson <nvinson234@gmail.com>
Message-ID: <15ad94b0-f98a-9551-8e23-184e8300af20@gmail.com>
Date: Sun, 18 Mar 2018 12:00:37 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <20180220174551.GH29532@router-fw-old.local.net-space.pl>
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="HwB704QhqxBNRWqnvC6cQeVvDqill0zjT"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c05::242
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
X-List-Received-Date: Sun, 18 Mar 2018 19:00:45 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--HwB704QhqxBNRWqnvC6cQeVvDqill0zjT
Content-Type: multipart/mixed; boundary="eMGGIaxaFxyB3gaeNn6eTW9jTyORbVQ2x";
 protected-headers="v1"
From: Nick Vinson <nvinson234@gmail.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Message-ID: <15ad94b0-f98a-9551-8e23-184e8300af20@gmail.com>
Subject: Re: [GRUB PARTUUID PATCH V5 3/3] Update grub script template files
References: <20180204194737.22662-1-nvinson234@gmail.com>
 <20180204194737.22662-4-nvinson234@gmail.com>
 <20180220174551.GH29532@router-fw-old.local.net-space.pl>
In-Reply-To: <20180220174551.GH29532@router-fw-old.local.net-space.pl>

--eMGGIaxaFxyB3gaeNn6eTW9jTyORbVQ2x
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

On 02/20/2018 09:45 AM, Daniel Kiper wrote:
> On Sun, Feb 04, 2018 at 11:47:37AM -0800, Nicholas Vinson wrote:
>> Update grub-mkconfig.in and 10_linux.in to support grub-probe's new
>> partuuid target.  Update grub.texi documenation.
>=20
> As earlier lack of SOB. Otherwise LGTM.

Will be added in V6.

Thanks,
Nicholas Vinson
>=20
> Daniel
>=20


--eMGGIaxaFxyB3gaeNn6eTW9jTyORbVQ2x--

--HwB704QhqxBNRWqnvC6cQeVvDqill0zjT
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE18QFYzlwGKI8bhHQAGpoeGzkaOIFAlqut1UACgkQAGpoeGzk
aOIMNw//ahrARIpx11jz0It1vYuK6Sr9xuBsdambpPrhwB+AcuKry/SAEKEVncHd
FfoZv2T7WiqjVoIXlna4LJg3maRtYCG/JSeXwQNMP3d3CIi6H8LyHuLtV6okiThx
YS5IFmg77TYP07rMalV13vBvfztTZSPcc0XDt4qqkXXAJmdRvikb8/ZsMy0AZKD0
cONOT0wqz9ep51AUO9e5+kr4IHv3zZ0NgEU+n2J3uXxKJcLKyRhm+Q0W1yVf/9wL
D5cj1DEQsbtIEx57sgl/huR2R9B6iGRZhrLhLkR/ssnPilpNljwaraK6lxaQK5uV
64x9e4IAfJgt/XDjN4xkSUmGVeQXw6J8FUjcCx8pqPGrv+ZMyVRWm9umlbqU/duw
xI+z5PwmvBzHfjlPA3UW6jT3uhDHiBTyTQQN3YdnSYxU2l4XrySmqfYsmpdtkCGR
4q7rcf/8WlstN4bpUfBUTPGa/y47MXMJfPObhLOsg4QfpiHiTkWuhZGfS7hJ5Oa4
g47JjTOeN+oduKpHla1K6Ldqz+QFypDtMkYUUdawxQ8Msz4vDhlAbjmc+ECLN/JA
NvocZdonfuGf/FlvGNGIRAFBVBPCfksysi85m9cXJM8EfLXkh+/aepyHFuivwZRf
II4/qOuuE7rw/TXTluW9kKw8/FnVBb7BapRwwK+U+7WX7WdL6w0=
=/9gZ
-----END PGP SIGNATURE-----

--HwB704QhqxBNRWqnvC6cQeVvDqill0zjT--

