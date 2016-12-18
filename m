Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cIiED-0008AL-2a
	for mharc-grub-devel@gnu.org; Sun, 18 Dec 2016 15:38:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53404)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <raj.khem@gmail.com>) id 1cIiEA-0008AA-AO
	for grub-devel@gnu.org; Sun, 18 Dec 2016 15:38:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <raj.khem@gmail.com>) id 1cIiE9-0006UM-4h
	for grub-devel@gnu.org; Sun, 18 Dec 2016 15:38:38 -0500
Received: from mail-pg0-x241.google.com ([2607:f8b0:400e:c05::241]:35282)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <raj.khem@gmail.com>) id 1cIiE8-0006Tp-Sz
	for grub-devel@gnu.org; Sun, 18 Dec 2016 15:38:37 -0500
Received: by mail-pg0-x241.google.com with SMTP id p66so16132247pga.2
	for <grub-devel@gnu.org>; Sun, 18 Dec 2016 12:38:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:message-id:mime-version:subject:date:in-reply-to:cc:to
	:references; bh=Z66CO3XWbnO4ka1zv7YCakJprTUuSnVAY4Y2uBu31wI=;
	b=DeND8hN67VYgp+lYyTYgsytp+eIdBRakr3gcWEVGRH6drDJbpGD7fYeakojali00Kj
	mihcWZFn0LCXHYsRqwhVvAOipaAz87lOqrsaGb0l1SpK2gLCCXGOZj4Ddr4jYq5Pcw7N
	HhXfRaIRqw6uMd3GCI32ehSB751eQscramGq2jr0L5v9GnEkpOpc3RT+0olwbqjNUXZU
	WrUccXkOJ8M7iolHVYHt27uUKi5psJuVtS0iLlseWjmV9CPxKbPif951Y3w1pHVRXmtw
	wXHLDVin0EX5fO2hrHKRLxJ9L3CfgBfWX4V9XjXQifvjJD28lvA1oBjFRnIx9p958HH8
	OGZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:message-id:mime-version:subject:date
	:in-reply-to:cc:to:references;
	bh=Z66CO3XWbnO4ka1zv7YCakJprTUuSnVAY4Y2uBu31wI=;
	b=LESUYE1uV9dgKpJx6NNTQLWStAYCymHhfZSwRaqCE80u8XZI6xGToC9PDWtYK+INVg
	wDJ957sFnIBMJ0wJgv31HKP3DuW/BNUTi66QrjNqXTzQyllp39Fklf+4hOwK/tMLO4Sj
	j4WwfX3i5arYHanyeczyt2XOzrhA0Na+ViLBcJfA7/R+vr+T+uFXc4kjJUbsCBCXl0SO
	+HiNo7Xdba4dbj2HAcygg4stEXQOJmMhVnvqoIHwqrLEhjx193M0ZWGVX6ibHdMjaExx
	YFqQ+9W2bEJgd9DgXdlLH51URmZDOXHA4g/vpd7w8wxZyjBHLVOgm4DMNuBDMLAA9d7v
	umqg==
X-Gm-Message-State: AKaTC018zkTZBd1juB6bTQLfRkOui5Is8uPCE1lHgm/7jzuVplRg32ciAsgy3JPEvgkbuA==
X-Received: by 10.98.74.142 with SMTP id c14mr12076266pfj.139.1482093515960;
	Sun, 18 Dec 2016 12:38:35 -0800 (PST)
Received: from ?IPv6:2601:646:8882:b8c:b0a7:7837:b4d7:2ed0?
	([2601:646:8882:b8c:b0a7:7837:b4d7:2ed0])
	by smtp.gmail.com with ESMTPSA id
	131sm25897077pfx.92.2016.12.18.12.38.35
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 18 Dec 2016 12:38:35 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
Message-Id: <9DE3275F-0D26-4757-A74B-9FA574376DBE@gmail.com>
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_E1C31E6F-064A-44D4-B747-3590275BBB43"
Mime-Version: 1.0 (Mac OS X Mail 10.2 \(3259\))
Subject: Re: [PATCH] include sys/sysmacros.h for getting major() definition
Date: Sun, 18 Dec 2016 12:38:34 -0800
In-Reply-To: <7403132d-12f4-a41f-7259-d2004c01350f@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
To: Andrei Borzenkov <arvidjaar@gmail.com>
References: <1482090557-15453-1-git-send-email-raj.khem@gmail.com>
	<7403132d-12f4-a41f-7259-d2004c01350f@gmail.com>
X-Mailer: Apple Mail (2.3259)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400e:c05::241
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
X-List-Received-Date: Sun, 18 Dec 2016 20:38:39 -0000


--Apple-Mail=_E1C31E6F-064A-44D4-B747-3590275BBB43
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

Hi Andrei

> On Dec 18, 2016, at 12:11 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>=20
> 18.12.2016 22:49, Khem Raj =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> glibc 2.25 has deprecated inclusion of <sys/sysmacros.h> by =
<sys/types.h>
>>=20
>> Signed-off-by: Khem Raj <raj.khem@gmail.com>
>> ---
>> grub-core/osdep/linux/getroot.c | 2 +-
>> grub-core/osdep/unix/getroot.c  | 2 +-
>=20
> There are more files using major()
>=20
>> 2 files changed, 2 insertions(+), 2 deletions(-)
>>=20
>> diff --git a/grub-core/osdep/linux/getroot.c =
b/grub-core/osdep/linux/getroot.c
>> index 09e7e6e..5923d17 100644
>> --- a/grub-core/osdep/linux/getroot.c
>> +++ b/grub-core/osdep/linux/getroot.c
>> @@ -20,7 +20,7 @@
>> #include <config.h>
>>=20
>> #include <sys/stat.h>
>> -#include <sys/types.h>
>> +#include <sys/sysmacros.h>
>=20
> We already do it:
>=20
> #if defined(MAJOR_IN_MKDEV)
> #include <sys/mkdev.h>
> #elif defined(MAJOR_IN_SYSMACROS)
> #include <sys/sysmacros.h>
> #endif
>=20
> If this check fails, please debug why it fails and fix check.
>=20

Thanks for your review. On further investigation the issue seems to be =
autoconf related
with commit
=
http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D7a5b301e3adb8e05428=
8518a325135a1883c1c6c =
<http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D7a5b301e3adb8e0542=
88518a325135a1883c1c6c>

grub is using AC_HEADER_MAJOR to find this out, however the check is =
failing
AC_HEADER_MAJOR is unable to detect that these macros are
now spewing warning messages if sys/sysmacros.h is not included
and this becomes an error with -Werror


>> #include <assert.h>
>> #include <fcntl.h>
>> #include <unistd.h>
>> diff --git a/grub-core/osdep/unix/getroot.c =
b/grub-core/osdep/unix/getroot.c
>> index 4bf37b0..5aaa086 100644
>> --- a/grub-core/osdep/unix/getroot.c
>> +++ b/grub-core/osdep/unix/getroot.c
>> @@ -20,7 +20,7 @@
>> #include <config.h>
>>=20
>> #include <sys/stat.h>
>> -#include <sys/types.h>
>> +#include <sys/sysmacros.h>
>> #include <assert.h>
>> #include <fcntl.h>
>> #include <unistd.h>
>>=20
>=20


--Apple-Mail=_E1C31E6F-064A-44D4-B747-3590275BBB43
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"Content-Type" content=3D"text/html =
charset=3Dutf-8"></head><body style=3D"word-wrap: break-word; =
-webkit-nbsp-mode: space; -webkit-line-break: after-white-space;" =
class=3D"">Hi Andrei<div class=3D""><br class=3D""><div><blockquote =
type=3D"cite" class=3D""><div class=3D"">On Dec 18, 2016, at 12:11 PM, =
Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com" =
class=3D"">arvidjaar@gmail.com</a>&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><div class=3D""><div =
class=3D"">18.12.2016 22:49, Khem Raj =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br =
class=3D""><blockquote type=3D"cite" class=3D"">glibc 2.25 has =
deprecated inclusion of &lt;sys/sysmacros.h&gt; by =
&lt;sys/types.h&gt;<br class=3D""><br class=3D"">Signed-off-by: Khem Raj =
&lt;<a href=3D"mailto:raj.khem@gmail.com" =
class=3D"">raj.khem@gmail.com</a>&gt;<br class=3D"">---<br class=3D""> =
grub-core/osdep/linux/getroot.c | 2 +-<br class=3D""> =
grub-core/osdep/unix/getroot.c &nbsp;| 2 +-<br class=3D""></blockquote><br=
 class=3D"">There are more files using major()<br class=3D""><br =
class=3D""><blockquote type=3D"cite" class=3D""> 2 files changed, 2 =
insertions(+), 2 deletions(-)<br class=3D""><br class=3D"">diff --git =
a/grub-core/osdep/linux/getroot.c b/grub-core/osdep/linux/getroot.c<br =
class=3D"">index 09e7e6e..5923d17 100644<br class=3D"">--- =
a/grub-core/osdep/linux/getroot.c<br class=3D"">+++ =
b/grub-core/osdep/linux/getroot.c<br class=3D"">@@ -20,7 +20,7 @@<br =
class=3D""> #include &lt;config.h&gt;<br class=3D""><br class=3D""> =
#include &lt;sys/stat.h&gt;<br class=3D"">-#include =
&lt;sys/types.h&gt;<br class=3D"">+#include &lt;sys/sysmacros.h&gt;<br =
class=3D""></blockquote><br class=3D"">We already do it:<br class=3D""><br=
 class=3D"">#if defined(MAJOR_IN_MKDEV)<br class=3D"">#include =
&lt;sys/mkdev.h&gt;<br class=3D"">#elif defined(MAJOR_IN_SYSMACROS)<br =
class=3D"">#include &lt;sys/sysmacros.h&gt;<br class=3D"">#endif<br =
class=3D""><br class=3D"">If this check fails, please debug why it fails =
and fix check.<br class=3D""><br =
class=3D""></div></div></blockquote><div><br class=3D""></div><div>Thanks =
for your review. On further investigation the issue seems to be autoconf =
related</div><div>with commit</div><div><a =
href=3D"http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D7a5b301e3ad=
b8e054288518a325135a1883c1c6c" =
class=3D"">http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D7a5b301e=
3adb8e054288518a325135a1883c1c6c</a></div><div><br =
class=3D""></div><div>grub is using&nbsp;AC_HEADER_MAJOR to find this =
out, however the check is failing</div><div><div =
class=3D"">AC_HEADER_MAJOR is unable to detect that these macros =
are</div><div class=3D"">now spewing warning messages if sys/sysmacros.h =
is not included</div><div class=3D"">and this becomes an error with =
-Werror</div><div class=3D""><br class=3D""></div></div><br =
class=3D""><blockquote type=3D"cite" class=3D""><div class=3D""><div =
class=3D""><blockquote type=3D"cite" class=3D""> #include =
&lt;assert.h&gt;<br class=3D""> #include &lt;fcntl.h&gt;<br class=3D""> =
#include &lt;unistd.h&gt;<br class=3D"">diff --git =
a/grub-core/osdep/unix/getroot.c b/grub-core/osdep/unix/getroot.c<br =
class=3D"">index 4bf37b0..5aaa086 100644<br class=3D"">--- =
a/grub-core/osdep/unix/getroot.c<br class=3D"">+++ =
b/grub-core/osdep/unix/getroot.c<br class=3D"">@@ -20,7 +20,7 @@<br =
class=3D""> #include &lt;config.h&gt;<br class=3D""><br class=3D""> =
#include &lt;sys/stat.h&gt;<br class=3D"">-#include =
&lt;sys/types.h&gt;<br class=3D"">+#include &lt;sys/sysmacros.h&gt;<br =
class=3D""> #include &lt;assert.h&gt;<br class=3D""> #include =
&lt;fcntl.h&gt;<br class=3D""> #include &lt;unistd.h&gt;<br class=3D""><br=
 class=3D""></blockquote><br class=3D""></div></div></blockquote></div><br=
 class=3D""></div></body></html>=

--Apple-Mail=_E1C31E6F-064A-44D4-B747-3590275BBB43--

