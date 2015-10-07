Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zk6HJ-0003XX-9l
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2015 04:10:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57581)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zjxjc-0005Pw-At
	for grub-devel@gnu.org; Wed, 07 Oct 2015 19:02:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zjxjb-0005JX-9z
	for grub-devel@gnu.org; Wed, 07 Oct 2015 19:02:56 -0400
Received: from mail-wi0-x231.google.com ([2a00:1450:400c:c05::231]:33681)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zjxjb-0005JL-4I
	for grub-devel@gnu.org; Wed, 07 Oct 2015 19:02:55 -0400
Received: by wiclk2 with SMTP id lk2so4548428wic.0
	for <grub-devel@gnu.org>; Wed, 07 Oct 2015 16:02:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type;
	bh=oiks+DDdHSvrmvN8rD1RWVT18yx0ELzEIhpw7YOr2L0=;
	b=0r2sr+ncnpYrnuqLfLmYfZYQpIhHLWIluBkXb2AEg1YxK7kEovrniMbc7z11kDMqo8
	pL6cK4Z9GnI4gJpPrcmAd+cnDdH1HdpzNRLeJ8QU9U4n9x99wLmnD9bhM0RVeVaea3K2
	2JaF5Y+8C//Z4rMdPLAcouGcJhrcuv7dqZc7gXtHLDmhvFdNDNHDWvcYADbz/qrcJag+
	B6CotyjX00/xQVEnDuzSXctGh+mtdLKWow8oUqNxvUhf8T3hRp3+KNP0edIHrvEUi25g
	zIEjYtFgJMoAIubYBtg3RUUQTtXSU6NJFOX29p3Y2An9ps4nxCQagzlGoOIj1sToTfMQ
	5ClQ==
X-Received: by 10.180.93.131 with SMTP id cu3mr228895wib.8.1444258974467;
	Wed, 07 Oct 2015 16:02:54 -0700 (PDT)
Received: from ?IPv6:2a02:1205:34c8:dc00:863a:4bff:fe50:abc4?
	([2a02:1205:34c8:dc00:863a:4bff:fe50:abc4])
	by smtp.gmail.com with ESMTPSA id
	wj4sm42132798wjb.10.2015.10.07.16.02.52 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 07 Oct 2015 16:02:53 -0700 (PDT)
Subject: Re: GNU GRUB maintenance
To: grub-devel@gnu.org
References: <56158B2B.6040205@gmail.com>
	<CAKCeAn99_1P6=PX_MjUGmfJmDgk_2_RB4BELeFDMsc75aNZH6Q@mail.gmail.com>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
X-Enigmail-Draft-Status: N1110
Message-ID: <5615A494.1050901@gmail.com>
Date: Thu, 8 Oct 2015 01:02:44 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.2.0
MIME-Version: 1.0
In-Reply-To: <CAKCeAn99_1P6=PX_MjUGmfJmDgk_2_RB4BELeFDMsc75aNZH6Q@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="bsJL0nGtLiQ5tKIQJcaQP7nE4vJqf57Nq"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::231
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 07 Oct 2015 23:02:57 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--bsJL0nGtLiQ5tKIQJcaQP7nE4vJqf57Nq
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 07.10.2015 23:36, SevenBits wrote:
>=20
>=20
> On Wednesday, October 7, 2015, Vladimir '=CF=86-coder/phcoder' Serbinen=
ko
> <phcoder@gmail.com <mailto:phcoder@gmail.com>> wrote:
>=20
>     Hello, all. I'm sorry for not being available to do enough maintena=
nce
>     for GRUB in last time but I was overbooked. Yet there is a good new=
s. At
>     Google there is a 20% project and GRUB has been approved as 20% pro=
ject
>     for me. The goal is to have 2.02 released before the end of this ye=
ar.
>     Other than the raw lack of time there is another issue which makes
>     maintenance difficult: inefficient VCS. It requires me or someone w=
ith
>     privileges manually copy the patch. What other systems would be ok?=
 It
>     obviously has to be a free software and hosted on free software-fri=
endly
>     hosting. It also has to have an efficient 1-click merge (so that so=
meone
>     with privileges can get any patch submitted to the system merged in=

>     couple of clicks).
>=20
>=20
>=20
> I know that git is pretty popular...=20
>=20
Git integration is a plus. Like gerrit: git based with a review system
on top of it.
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--bsJL0nGtLiQ5tKIQJcaQP7nE4vJqf57Nq
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlYVpJQACgkQmBXlbbo5nOscQwD+L5lgphGWSYONU+uvPDjc/fBr
rQo81CFWJY0u/UtzXzMA/A2iLtA6IgYG4C43hb4VAElwFRS2ZTdiTqNmBEPXyRGo
=dz0D
-----END PGP SIGNATURE-----

--bsJL0nGtLiQ5tKIQJcaQP7nE4vJqf57Nq--

