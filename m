Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cIiKO-0001Dq-1Z
	for mharc-grub-devel@gnu.org; Sun, 18 Dec 2016 15:45:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54639)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <raj.khem@gmail.com>) id 1cIiKL-0001Dc-To
	for grub-devel@gnu.org; Sun, 18 Dec 2016 15:45:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <raj.khem@gmail.com>) id 1cIiKK-0000v9-Tj
	for grub-devel@gnu.org; Sun, 18 Dec 2016 15:45:02 -0500
Received: from mail-pg0-x236.google.com ([2607:f8b0:400e:c05::236]:33949)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <raj.khem@gmail.com>) id 1cIiKK-0000v1-Nv
	for grub-devel@gnu.org; Sun, 18 Dec 2016 15:45:00 -0500
Received: by mail-pg0-x236.google.com with SMTP id y62so392677pgy.1
	for <grub-devel@gnu.org>; Sun, 18 Dec 2016 12:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:message-id:mime-version:subject:date:in-reply-to:cc:to
	:references; bh=pUgQQPJiL2AtL5pt6N+qNuavq6kV2rTX6rrF1RcrXak=;
	b=iAyT9fO9LZAEcnotHkd24UiSt4ExajLC9fdTkHXEsN+f0NygbSxP6GrhiAspbpdssu
	ZTS4czop42BsOtHoU8B4ZViMoTJYBXICZoiYvjiqUmc9Qp5zI+hXgSbOOCOnUkr4j2HR
	Y8RtHG6Cy2XMy6v6owZhXtwrkpxnIGXX5X+vZvA+0OaNMuqVZyKGQlmyRD3b5Yc6BxaP
	Ochg5nN/ZeoH7BJSfzBKIkVDacCiwQYlzjSPXTeRFcA9v25t0eq5wSN7Qt+ERpUc0Zn3
	UvbcD/1CLOhk+trfPq+6w5iw7ixXKOtfPG0u0reU18W4NAinS9MXs5sH7negoqNq3hUD
	H+6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:message-id:mime-version:subject:date
	:in-reply-to:cc:to:references;
	bh=pUgQQPJiL2AtL5pt6N+qNuavq6kV2rTX6rrF1RcrXak=;
	b=AyWxlhDP1F0o7WZ7jxXumogRFssbR9ZopMSZ6Z9k+hclc+KGWhY6XVzK0It/a4zXp2
	lJy8Wjh59pzzNmPzZeDNmqMj5vBHYjlVMmLWXWsL5grMRYwSywqlpYrhZ1irl+P0rpsW
	io6i0dPeVc3m3ew9D0nTthG6xoZMtl1YGsr+AMix9KP8Rxxj5wMi58muywmDl70XGaJA
	3DO50ZwF2AVyQ3TUBnxLJH32VLRQ1EeUdBUzRWd4iBWBsvSsXEQElU845cE/0U7mUgyy
	N3aXCuDZV3neuCNAnq752q7ABxGKzaw+9iF8jEVtbj0/J5P8rdKGC3uFY3esLOJROgEK
	f93A==
X-Gm-Message-State: AKaTC03c78A72KYv4JA9HTudd7Wr1FRZGrZy6Rgqv27V//N1iLxhjMNwP+gozn2TJWe+xg==
X-Received: by 10.84.148.203 with SMTP id y11mr28202410plg.29.1482093899683;
	Sun, 18 Dec 2016 12:44:59 -0800 (PST)
Received: from ?IPv6:2601:646:8882:b8c:b0a7:7837:b4d7:2ed0?
	([2601:646:8882:b8c:b0a7:7837:b4d7:2ed0])
	by smtp.gmail.com with ESMTPSA id
	b126sm25963368pfg.52.2016.12.18.12.44.58
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 18 Dec 2016 12:44:59 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
Message-Id: <E81FE129-9809-4569-A636-C85FDE2A1C07@gmail.com>
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_5FB2D4AE-C9AB-4ED2-930B-8671808D6F43"
Mime-Version: 1.0 (Mac OS X Mail 10.2 \(3259\))
Subject: Re: [PATCH] include sys/sysmacros.h for getting major() definition
Date: Sun, 18 Dec 2016 12:44:58 -0800
In-Reply-To: <e7397ee7-4b73-db17-fde0-fb88b4a4cbcd@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
To: Andrei Borzenkov <arvidjaar@gmail.com>
References: <1482090557-15453-1-git-send-email-raj.khem@gmail.com>
	<7403132d-12f4-a41f-7259-d2004c01350f@gmail.com>
	<9DE3275F-0D26-4757-A74B-9FA574376DBE@gmail.com>
	<e7397ee7-4b73-db17-fde0-fb88b4a4cbcd@gmail.com>
X-Mailer: Apple Mail (2.3259)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400e:c05::236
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
X-List-Received-Date: Sun, 18 Dec 2016 20:45:02 -0000


--Apple-Mail=_5FB2D4AE-C9AB-4ED2-930B-8671808D6F43
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8


> On Dec 18, 2016, at 12:41 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>=20
> 18.12.2016 23:38, Khem Raj =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>=20
>> Thanks for your review. On further investigation the issue seems to =
be autoconf related
>> with commit
>> =
http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D7a5b301e3adb8e05428=
8518a325135a1883c1c6c =
<http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D7a5b301e3adb8e0542=
88518a325135a1883c1c6c>
>>=20
>> grub is using AC_HEADER_MAJOR to find this out, however the check is =
failing
>=20
> Please attach config.log.
>=20
>=20

Its big so instead I pasted it here
http://sprunge.us/DFBP <http://sprunge.us/DFBP>



--Apple-Mail=_5FB2D4AE-C9AB-4ED2-930B-8671808D6F43
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"Content-Type" content=3D"text/html =
charset=3Dutf-8"></head><body style=3D"word-wrap: break-word; =
-webkit-nbsp-mode: space; -webkit-line-break: after-white-space;" =
class=3D""><br class=3D""><div><blockquote type=3D"cite" class=3D""><div =
class=3D"">On Dec 18, 2016, at 12:41 PM, Andrei Borzenkov &lt;<a =
href=3D"mailto:arvidjaar@gmail.com" class=3D"">arvidjaar@gmail.com</a>&gt;=
 wrote:</div><br class=3D"Apple-interchange-newline"><div class=3D""><div =
class=3D"">18.12.2016 23:38, Khem Raj =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br =
class=3D""><blockquote type=3D"cite" class=3D""><br class=3D"">Thanks =
for your review. On further investigation the issue seems to be autoconf =
related<br class=3D"">with commit<br class=3D""><a =
href=3D"http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D7a5b301e3ad=
b8e054288518a325135a1883c1c6c" =
class=3D"">http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D7a5b301e=
3adb8e054288518a325135a1883c1c6c</a> &lt;<a =
href=3D"http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D7a5b301e3ad=
b8e054288518a325135a1883c1c6c" =
class=3D"">http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D7a5b301e=
3adb8e054288518a325135a1883c1c6c</a>&gt;<br class=3D""><br class=3D"">grub=
 is using AC_HEADER_MAJOR to find this out, however the check is =
failing<br class=3D""></blockquote><br class=3D"">Please attach =
config.log.<br class=3D""><br class=3D""><br =
class=3D""></div></div></blockquote><br class=3D""></div><div>Its big so =
instead I pasted it here</div><div><a href=3D"http://sprunge.us/DFBP" =
class=3D"">http://sprunge.us/DFBP</a></div><div><br class=3D""></div><br =
class=3D""></body></html>=

--Apple-Mail=_5FB2D4AE-C9AB-4ED2-930B-8671808D6F43--

