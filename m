Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cJQn7-0005s9-L8
	for mharc-grub-devel@gnu.org; Tue, 20 Dec 2016 15:13:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47630)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <raj.khem@gmail.com>) id 1cJQn5-0005s3-0U
	for grub-devel@gnu.org; Tue, 20 Dec 2016 15:13:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <raj.khem@gmail.com>) id 1cJQn3-0005cq-1P
	for grub-devel@gnu.org; Tue, 20 Dec 2016 15:13:38 -0500
Received: from mail-pf0-x244.google.com ([2607:f8b0:400e:c00::244]:34401)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <raj.khem@gmail.com>) id 1cJQn2-0005cW-SY
	for grub-devel@gnu.org; Tue, 20 Dec 2016 15:13:36 -0500
Received: by mail-pf0-x244.google.com with SMTP id y68so9623850pfb.1
	for <grub-devel@gnu.org>; Tue, 20 Dec 2016 12:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:subject:from:in-reply-to:date:cc
	:content-transfer-encoding:message-id:references:to;
	bh=RqBbER6Quy+R46/S0IrKaPoNgFG9y6Hp9Ems0MMC9Yk=;
	b=eWxpvbs1L+tbwkfVcwR4GDoS7Z1xgNhBYRsMD4YbAY+RQXDHhOeDuP5TTwy7eIyiG5
	hAY2/L/OlYFRXmZ1yhmCOLNaNFtk9akAjAo8hSER2KwuY1xh18m0FDj+dhS+ujC9yfad
	P5mqzg9iSCXXlvKXRATNdgrJnvL9HUBVQwNjx64fsihlrqww80kqf1zPoqBfvn6fS0x5
	UFDQMvy4+mjCpd6fo2jxNJl9ELGDLFZwBtM8s9uIDNH2nl48dxl4Yjpf65gLMj7vA2b2
	UWqmUa0qSs6/shm64QCUwFoYpRNeOkmJOQnmJbb8/2bvsT3JlJjm8yuy/Ya+D+458kzF
	JT3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:subject:from:in-reply-to:date:cc
	:content-transfer-encoding:message-id:references:to;
	bh=RqBbER6Quy+R46/S0IrKaPoNgFG9y6Hp9Ems0MMC9Yk=;
	b=QRFANtj03/cjvk8jNuvNjS9XAAo1YCy/vJd/lEh2YGu+uAHbIgVq5ReJW/DdusThe8
	sQrgfQq480SBB5/ukXdReq8Jm3ZnV+S4E/2lscw2TNRDFxz3+7V+PIToaj906NE42geE
	i7Xyp8qrfVa3T2L5I7la2F38Wir1mlN+A0YmMXjblDtciO5cR39rM19CctmeQry5KOop
	q1vDoIArXK4JVNKyYQrIwof3u17YIeTnpTY35qDmJ5Mm+hk5QMWGhQe4ZVO7HJAcOJiF
	kLtDLNAhLPIA/s+1mofFmSteMnmQSjXKEkrd7Z8G3msAdOZUB6OSzYMMsHebA8e1IkcK
	8leQ==
X-Gm-Message-State: AIkVDXJ4zakgjNvVoAEXxeCiWPQAM4XuUzEeE0eyGl3GtQPtHsrEiQ7O/VtCCa44cvgjpQ==
X-Received: by 10.84.167.168 with SMTP id d37mr1847071plb.71.1482264814409;
	Tue, 20 Dec 2016 12:13:34 -0800 (PST)
Received: from ?IPv6:2601:647:4c00:23ec:d91a:25a3:ce34:6bad?
	([2601:647:4c00:23ec:d91a:25a3:ce34:6bad])
	by smtp.gmail.com with ESMTPSA id
	y29sm41100852pfd.63.2016.12.20.12.13.33
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 20 Dec 2016 12:13:33 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 10.2 \(3259\))
Subject: Re: [PATCH] include sys/sysmacros.h for getting major() definition
From: Khem Raj <raj.khem@gmail.com>
In-Reply-To: <5399704f-3d0e-0151-a02f-bbb7c605159d@gmail.com>
Date: Tue, 20 Dec 2016 12:13:32 -0800
Cc: floppym@gentoo.org,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <386ABE6E-4EF5-4A07-8B8F-B463941DCE42@gmail.com>
References: <1482090557-15453-1-git-send-email-raj.khem@gmail.com>
	<7403132d-12f4-a41f-7259-d2004c01350f@gmail.com>
	<9DE3275F-0D26-4757-A74B-9FA574376DBE@gmail.com>
	<e7397ee7-4b73-db17-fde0-fb88b4a4cbcd@gmail.com>
	<E81FE129-9809-4569-A636-C85FDE2A1C07@gmail.com>
	<c2f3a5ec-f28c-086c-666b-5cf76030c2ab@gmail.com>
	<8C5E42F1-65CC-4DD1-8558-6BBD9B2EEB70@gmail.com>
	<5399704f-3d0e-0151-a02f-bbb7c605159d@gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
X-Mailer: Apple Mail (2.3259)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400e:c00::244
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
X-List-Received-Date: Tue, 20 Dec 2016 20:13:40 -0000


> On Dec 19, 2016, at 8:39 AM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>=20
> 19.12.2016 03:12, Khem Raj =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>=20
>>> On Dec 18, 2016, at 12:57 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>>>=20
>>> 18.12.2016 23:44, Khem Raj =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>>=20
>>>>> On Dec 18, 2016, at 12:41 PM, Andrei Borzenkov =
<arvidjaar@gmail.com> wrote:
>>>>>=20
>>>>> 18.12.2016 23:38, Khem Raj =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>>>>=20
>>>>>> Thanks for your review. On further investigation the issue seems =
to be autoconf related
>>>>>> with commit
>>>>>> =
http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D7a5b301e3adb8e05428=
8518a325135a1883c1c6c =
<http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D7a5b301e3adb8e0542=
88518a325135a1883c1c6c>
>>>>>>=20
>>>>>> grub is using AC_HEADER_MAJOR to find this out, however the check =
is failing
>>>>>=20
>>>>> Please attach config.log.
>>>>>=20
>>>>>=20
>>>=20
>>> This should be fixed in autoconf commit
>>> e17a30e987d7ee695fb4294a82d987ec3dc9b974 which will be in 2.70. I do =
not
>>> know what plans there are to release it. Can you test if using =
current
>>> autoconf GIT fixes this? You will need to rebuild configure using
>>> updated autoconf.
>>=20
>> I backported that patch into 2.69 and this fixed the issue. This =
patch can be dropped since its not needed with 2.70+
>> and with the above back port for older autoconf.
>>=20
>=20
> We cannot really force everyone to use bleeding edge that is not even
> released. Could you please test attached patch with plain autoconf =
2.69
> or below?
> <glibc-2.25-header_major.patch>

This seemed to work in my environment.=

