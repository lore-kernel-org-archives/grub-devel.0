Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ezDDd-0003Tz-7A
	for mharc-grub-devel@gnu.org; Thu, 22 Mar 2018 23:18:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51798)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1ezDDa-0003To-HT
	for grub-devel@gnu.org; Thu, 22 Mar 2018 23:18:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1ezDDZ-00064i-LI
	for grub-devel@gnu.org; Thu, 22 Mar 2018 23:18:14 -0400
Received: from mail-pl0-x243.google.com ([2607:f8b0:400e:c01::243]:34712)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1ezDDZ-00064L-EQ
	for grub-devel@gnu.org; Thu, 22 Mar 2018 23:18:13 -0400
Received: by mail-pl0-x243.google.com with SMTP id u11-v6so6674749plq.1
	for <grub-devel@gnu.org>; Thu, 22 Mar 2018 20:18:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:cc:references:from:message-id:date:user-agent
	:mime-version:in-reply-to;
	bh=STV9ydURovPkqe9IU6WbffUpJnHwalmP/rQru0Qgpew=;
	b=JydXogxRYOLv2d3tg9eCXIx3ZM08VOShqc5muhkq1gwJ0TLU8IBDXIMA0JmQIj4Sx/
	Ai7+vDagHnRZWM7bm8JIIXm/ZRe8KaJqWHRc9KEgqbFWS2zojLn33XiMKOOeqCQ9x976
	nWQTlLxbWw0hGAz5oLYA5lIzJ/n7UhpYg0RApGkXg+fnaogLbUDT8KGjzc+KinYn9OXf
	xqaTnJOm0A9Uiu65lKYz83bUOjzfudoJtlYb5gwQ8SoEXY0XJOmTHV0a1DuKMe2Ym3/E
	e673tkzQ3Qx91W/DIIHML1vhU8doqEXmS/DKHNIANIDuKKF0To99NCNZYyeuUShijra/
	3JDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:cc:references:from:message-id:date
	:user-agent:mime-version:in-reply-to;
	bh=STV9ydURovPkqe9IU6WbffUpJnHwalmP/rQru0Qgpew=;
	b=JOc3DQyQtOrdO0oN6AV4b+Xxm2rCZpIjUQomLKbAVv4nnbFNgufOntRJfUlDVFzsb0
	i0fK0E+NNvzg7dqa24bgGb2pbZ4TqYM1A659VayCu8pOl6x7V7L5W8iS9RLORuYv2R3x
	VAOXN83KWBfgf5tS0azhn8l43WECOFHM0F6IHPjGRfT3iouv9/mU+Vn9t7ojs1mfI3H/
	hThbQCfSW2uwmvbK5nLOKMFeSE4t2tZ6naPAQV/gaMHfqFqgWWwIOEkra5TCkqD5n35q
	olNCqam8oQ4M7t6qCYY+3XRQR9wL/PwIGi1fC6jThSVkn3lqqEesywOFNzjbe5uOxFdZ
	akwA==
X-Gm-Message-State: AElRT7FBR3lmjKuFe9sf7rXDDoQywakrdSgYlInp5xsFGiNvmVgtgvAm
	heXZQyQzj4EC19GODooLfQ2xmQ==
X-Google-Smtp-Source: AG47ELtlAcVHNWAaPu3CmSj2ZtKBgB8xYUquhKC1+a36CyBWndGPeIoIIFKk1Kog+i24z8CfenIC1g==
X-Received: by 2002:a17:902:d886:: with SMTP id
	b6-v6mr22682007plz.70.1521775091534; 
	Thu, 22 Mar 2018 20:18:11 -0700 (PDT)
Received: from ?IPv6:2601:602:9c01:e86a:2ec2:3a19:cd81:76ab?
	([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	t16sm16964126pfm.69.2018.03.22.20.18.07
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 22 Mar 2018 20:18:09 -0700 (PDT)
Subject: Re: [GRUB PARTUUID PATCH V6 4/4] Update grub script template files
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
References: <cover.1521398887.git.nvinson234@gmail.com>
	<5924a868861ba81b76bf71b4e39503669e8d7dad.1521398887.git.nvinson234@gmail.com>
	<20180322135620.GE7226@router-fw-old.local.net-space.pl>
From: Nick Vinson <nvinson234@gmail.com>
Message-ID: <fbc8e686-3dd1-c4b8-e9cb-e5665d593efc@gmail.com>
Date: Thu, 22 Mar 2018 20:17:53 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <20180322135620.GE7226@router-fw-old.local.net-space.pl>
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="4hMLTzZxOb1R4iVj3Xorf0qnT5eI6zIMZ"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c01::243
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
X-List-Received-Date: Fri, 23 Mar 2018 03:18:15 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--4hMLTzZxOb1R4iVj3Xorf0qnT5eI6zIMZ
Content-Type: multipart/mixed; boundary="ODWuMZF5NJH12UO75APBpitApNu4gaqSw";
 protected-headers="v1"
From: Nick Vinson <nvinson234@gmail.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Message-ID: <fbc8e686-3dd1-c4b8-e9cb-e5665d593efc@gmail.com>
Subject: Re: [GRUB PARTUUID PATCH V6 4/4] Update grub script template files
References: <cover.1521398887.git.nvinson234@gmail.com>
 <5924a868861ba81b76bf71b4e39503669e8d7dad.1521398887.git.nvinson234@gmail.com>
 <20180322135620.GE7226@router-fw-old.local.net-space.pl>
In-Reply-To: <20180322135620.GE7226@router-fw-old.local.net-space.pl>

--ODWuMZF5NJH12UO75APBpitApNu4gaqSw
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

On 03/22/2018 06:56 AM, Daniel Kiper wrote:
> On Sun, Mar 18, 2018 at 12:06:03PM -0700, Nicholas Vinson wrote:
>> Update grub-mkconfig.in and 10_linux.in to support grub-probe's new
>> partuuid target.  Update grub.texi documenation.
>>
>> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
>> ---
>>  docs/grub.texi          |  9 +++++++++
>>  util/grub-mkconfig.in   |  3 +++
>>  util/grub.d/10_linux.in | 12 +++++++++---
>>  3 files changed, 21 insertions(+), 3 deletions(-)
>>
>> diff --git a/docs/grub.texi b/docs/grub.texi
>> index 65b4bbeda..b6a44eb6b 100644
>> --- a/docs/grub.texi
>> +++ b/docs/grub.texi
>> @@ -1424,6 +1424,15 @@ the Linux kernel, using a @samp{root=3DUUID=3D.=
=2E.} kernel parameter.  This is
>>  usually more reliable, but in some cases it may not be appropriate.  =
To
>>  disable the use of UUIDs, set this option to @samp{true}.
>>
>> +@item GRUB_ENABLE_LINUX_PARTUUID
>> +Setting this option to @samp{true} changes the behavior of
>> +@command{grub-mkconfig} so that it identifies the device containing t=
he root
>> +filesystem by the partition UUID via the @samp{root=3DPARTUUID=3D...}=
 kernel
>> +parameter.  This is desirable for Linux systems where identifying the=
 root
>> +filesystem by its filesystem UUID or device name is imappropriate.  H=
owever,
>=20
> s/imappropriate/inappropriate/

fixed

>=20
>> +this option is only supported in Linux kernel versions least 2.6.37 (=
3.10 for
>=20
> s/least/at least/?

I think s/least// would sound better than s/least/at least/.  Thoughts?

Thanks,
Nicholas Vinson

>=20
> Otherwise LGTM.
>=20
> Daniel
>=20


--ODWuMZF5NJH12UO75APBpitApNu4gaqSw--

--4hMLTzZxOb1R4iVj3Xorf0qnT5eI6zIMZ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE18QFYzlwGKI8bhHQAGpoeGzkaOIFAlq0ceoACgkQAGpoeGzk
aOKhDA/9G4O43+Fk2j6khQIJmbpI50xdOaCbUW/bTeyuMsta6AANDk30q9278zLV
u+bKgytFijMuaP3hFZF6M1mlXk2Dx9ItjYHALilJ/NrQSbRpPHqI/WydLYbSxQxB
fO7ybXl3KvRYO5HxaXbOFNB6qanCSizlw2Z9Be3bZGYNn6VBf53EHkO9SpHgv4ID
/rhi27vS6P+0H07AwQ2WH5uWSDoiQZGy+bchJk9CJeQ4ZqVhDOirj0VDGT8k7vXC
EttX3ETj7AJUVzWH+eFRxnlQTe4MtwDjAZopJvr0YWzdoRVBKEj67C3sI0FAGw4R
1FFhVx/089L0sjRuFrfVPGQjhesBbXlxw+Luz6MPeIo1pEe6mD881r8mAtZSmCQR
8KD3JNXhlLY8+2z9OAdgaXmhOPLxXwoJzPShno9dhAJstwRfpt2ahuoI4CaHaNo4
JdCSodd29peZszELJil7QLRYAlZT4hxP6zlN1zxLP2VYAZ5Z4ZOTECB8erlGelZj
4a7MzcP/E+HW754vG45sdvgINYUxs43HWivW6YU4fRISvAVXLSY+ua1oP2hkpJ5D
Sf9ZQNzFNagHjSFrkD52UQl5mkpG+wy7FoRlAQts6DX1R0wp5wDFLO+IJFLTiMzW
UcyxpOYrzwKY9NP8uCv5L6TsxpZLMsSdB3tmK8gY66tFGvMepgQ=
=3fVV
-----END PGP SIGNATURE-----

--4hMLTzZxOb1R4iVj3Xorf0qnT5eI6zIMZ--

