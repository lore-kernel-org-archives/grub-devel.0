Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aO8un-0008JZ-J1
	for mharc-grub-devel@gnu.org; Tue, 26 Jan 2016 14:04:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36023)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aO8ul-0008JS-DB
	for grub-devel@gnu.org; Tue, 26 Jan 2016 14:04:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aO8uf-0000QC-Jn
	for grub-devel@gnu.org; Tue, 26 Jan 2016 14:04:31 -0500
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:34217)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aO8uf-0000Pd-8s
	for grub-devel@gnu.org; Tue, 26 Jan 2016 14:04:25 -0500
Received: by mail-wm0-x235.google.com with SMTP id u188so119500797wmu.1
	for <grub-devel@gnu.org>; Tue, 26 Jan 2016 11:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc:content-type;
	bh=ku2NU29PfmAqxHBsFOGjtH1oQMokaOoXN+sW4vK4K28=;
	b=ucC3cs2X1ZtERaL86BmYoe63QPZXvStbB6kliIlChLRBl+R3+91J/VPXprQ5cIv5KR
	0P7SxwWGhHvYzY5QIuq2SDxPx8QS7hXC0CgcYu2j+saYiRnULJl+Dk0bvZsLuVo/AwPi
	Kd4m2oIALSah1Ub8chGCzNpKso5QxjBW07eoqT/drhWjUss5/8IKonkJoOysa+vhLwBc
	RLXJtvIjK77ko1eDklDEednBDYl96VVcWJEhSt2Q/dgRc3RjWzo/brMNK+NkOhh4a6lk
	8aX78AVarjkOBH7bK4z650cCUON44EQ4DIafjfCHHe8zSWYkWGuA7h3zCuwbOOz+XoCL
	X9WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc:content-type;
	bh=ku2NU29PfmAqxHBsFOGjtH1oQMokaOoXN+sW4vK4K28=;
	b=b2JqPdFE5QrG2JSpL/b/6b3VfTQD4LRB1cxSUfzxv+WNvCr/mjqADBmuqZoILR8t0g
	Zt1Yt8aQXVK/tgOm7AhJgh4KaOxWsqxXSkPH/vBH+xMD+CFlSn7bAnS158dFEola8WTE
	qSCJ0PkReuv3OQRaDtE79mNbez/6iFFugr5vzP0ijQEZocoXB87WojZslExLKu0TUYK0
	BWVzcU6BJDkaNGSRohJBZujYT5ixv3btPZbSu9EOAV4xBS6/PZwyc73bB7Unb/JcFw5/
	CdbrJEEj3mU/I3WrnJxWxSeFwAiivimZWK3/BiM/xD8N6sRnh+dJa+D74Uyffqe1mpjh
	vvTg==
X-Gm-Message-State: AG10YOQjrkGtCwxdbOFS+jYJXbMrUbeY6vxx0b4I0by0NP8NoEI5t/qmJ8C0nFUzwoNTWR9K9znEZGZxYpklYg==
X-Received: by 10.28.7.72 with SMTP id 69mr27021085wmh.50.1453835064341; Tue,
	26 Jan 2016 11:04:24 -0800 (PST)
MIME-Version: 1.0
References: <1453834282-28691-1-git-send-email-shea@shealevy.com>
In-Reply-To: <1453834282-28691-1-git-send-email-shea@shealevy.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 26 Jan 2016 19:04:14 +0000
Message-ID: <CAEaD8JMFbLLaM4q5-aJHR+QX8Cov0+COUeJD5xAouTCicSWH8w@mail.gmail.com>
Subject: Re: [PATCH 0/7] Add driver for android bootimg filesystem
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11443a3a927d30052a415acd
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::235
Cc: Shea Levy <shea@shealevy.com>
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
X-List-Received-Date: Tue, 26 Jan 2016 19:04:32 -0000

--001a11443a3a927d30052a415acd
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

We don't care about the history of a single file. You can basically merge
all patches in a single one.
You took code from AOSP. It's license compatible but you need to keep
Google copyright lines.
We don't use ChangeLog file anymore. Please just provide git commit message

=D0=B2=D1=82, 26 =D1=8F=D0=BD=D0=B2. 2016, 19:51, Shea Levy <shea@shealevy.=
com>:

> Adds support for the android bootimg filesystem [1]. The kernel and, if
> present, the ramdisk are made available as regular files.
>
> [1]:
> https://android.googlesource.com/platform/system/core/+/506d233e7ac8ca4ef=
a80768153d842c296477f99/mkbootimg/bootimg.h
>
> Shea Levy (7):
>   Add stub module for android bootimgs
>   android_bootimg: Implement dir
>   android_bootimg: Implement open
>   android_bootimg: Implement close
>   android_bootimg: Implement read
>   android_bootimg: style fixes
>   Add android_bootimg to changelog
>
>  ChangeLog-2015                 |   4 +
>  grub-core/Makefile.core.def    |   7 ++
>  grub-core/fs/android_bootimg.c | 255
> +++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 266 insertions(+)
>  create mode 100644 grub-core/fs/android_bootimg.c
>
> --
> 2.7.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11443a3a927d30052a415acd
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

We don&#39;t care about the history of a single file. You can basically mer=
ge all patches in a single one.<div>You took code from AOSP. It&#39;s licen=
se compatible but you need to keep Google copyright lines.</div><div>We don=
&#39;t use ChangeLog file anymore. Please just provide git commit message<b=
r><br><div class=3D"gmail_quote"><div dir=3D"ltr">=D0=B2=D1=82, 26 =D1=8F=
=D0=BD=D0=B2. 2016, 19:51,=C2=A0Shea Levy &lt;<a href=3D"mailto:shea@sheale=
vy.com">shea@shealevy.com</a>&gt;:<br></div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">=
Adds support for the android bootimg filesystem [1]. The kernel and, if<br>
present, the ramdisk are made available as regular files.<br>
<br>
[1]: <a href=3D"https://android.googlesource.com/platform/system/core/+/506=
d233e7ac8ca4efa80768153d842c296477f99/mkbootimg/bootimg.h" rel=3D"noreferre=
r" target=3D"_blank">https://android.googlesource.com/platform/system/core/=
+/506d233e7ac8ca4efa80768153d842c296477f99/mkbootimg/bootimg.h</a><br>
<br>
Shea Levy (7):<br>
=C2=A0 Add stub module for android bootimgs<br>
=C2=A0 android_bootimg: Implement dir<br>
=C2=A0 android_bootimg: Implement open<br>
=C2=A0 android_bootimg: Implement close<br>
=C2=A0 android_bootimg: Implement read<br>
=C2=A0 android_bootimg: style fixes<br>
=C2=A0 Add android_bootimg to changelog<br>
<br>
=C2=A0ChangeLog-2015=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0|=C2=A0 =C2=A04 +<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 |=C2=A0 =C2=A07 ++<br>
=C2=A0grub-core/fs/android_bootimg.c | 255 ++++++++++++++++++++++++++++++++=
+++++++++<br>
=C2=A03 files changed, 266 insertions(+)<br>
=C2=A0create mode 100644 grub-core/fs/android_bootimg.c<br>
<br>
--<br>
2.7.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--001a11443a3a927d30052a415acd--

