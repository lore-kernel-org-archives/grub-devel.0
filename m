Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cIlZT-00020D-Rh
	for mharc-grub-devel@gnu.org; Sun, 18 Dec 2016 19:12:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60943)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <raj.khem@gmail.com>) id 1cIlZR-0001zr-37
	for grub-devel@gnu.org; Sun, 18 Dec 2016 19:12:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <raj.khem@gmail.com>) id 1cIlZQ-0005zY-0k
	for grub-devel@gnu.org; Sun, 18 Dec 2016 19:12:49 -0500
Received: from mail-pf0-x230.google.com ([2607:f8b0:400e:c00::230]:34136)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <raj.khem@gmail.com>) id 1cIlZP-0005yo-NI
	for grub-devel@gnu.org; Sun, 18 Dec 2016 19:12:47 -0500
Received: by mail-pf0-x230.google.com with SMTP id c4so20650431pfb.1
	for <grub-devel@gnu.org>; Sun, 18 Dec 2016 16:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:message-id:mime-version:subject:date:in-reply-to:cc:to
	:references; bh=QJUtCdX1zORRDe+fj1bn/A6uQnKWS3rzbnn9zSvlI+M=;
	b=tc8lnrl+goJcQb+UORAiH0HBk7dFjdIjpgLQXAEce5i1Q500EIJXn7kD44KiPCLS3X
	PwJZpxlyKQ69IvvUjs06BJW2Ln+kGyVdITS9+K5+lTY+uSpbzsAQ4+DX2oy/k91jvDVG
	YLr8t9VnoZA4GT3RhZDCCk1+N3Cm2G9+NB6yrfodkHj3wAMoTCCVeoTMGZv4RXorhqau
	4XaeawRCEV3zKe+1mQtByp1zsUi279aOTfLQBfa55++WuLFGU2RgkyWtiXxNndCS7Yhj
	kUTLteXq9QMn0InVa4tt/GHhmW+BPvBb/rsKvpo85SV8/mgVJIyqjUbRHtL1RsEJOwtI
	FHMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:message-id:mime-version:subject:date
	:in-reply-to:cc:to:references;
	bh=QJUtCdX1zORRDe+fj1bn/A6uQnKWS3rzbnn9zSvlI+M=;
	b=gOMae48aKExUq76grxLspE4TUComajS8NympMGdaTjgdJ3sUU08F9R/HUEDYDkFKpb
	BMcr8YnBUDuDh5FxB2KI4ONmoIVooO+LBvUKAE57yYyEAOmeoczQuGrPw6v9X90BUsXt
	9HMydaKu2qN3TBSmxeqjxBAZt//ouNx9TIEzlYnPM6/Mkkn42rPWm+VGaRQUFzXU91id
	OLL+ISXRMgKC82pJFFL2xg2/j0ukkLe9HlWXRNyK/0NoTXvljYECJXqfZQoqP3z04+3n
	hDV8Q7UiyHRDyeN143X9hihxRJrduY14CMwFUBVKQLC4QJYRQ37mIDLIEMTOvRW52eZV
	NEJw==
X-Gm-Message-State: AKaTC01+KqXKOHvqJsJjhFi/5G0uzwcAQWoEEmpr5o7rL9D7uZOnVm5WkCmsViijBbOv4g==
X-Received: by 10.84.148.134 with SMTP id k6mr29060937pla.57.1482106365258;
	Sun, 18 Dec 2016 16:12:45 -0800 (PST)
Received: from ?IPv6:2601:646:8882:b8c:a9db:9304:cccb:b8e6?
	([2601:646:8882:b8c:a9db:9304:cccb:b8e6])
	by smtp.gmail.com with ESMTPSA id
	p13sm26516547pgf.47.2016.12.18.16.12.44
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 18 Dec 2016 16:12:44 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
Message-Id: <8C5E42F1-65CC-4DD1-8558-6BBD9B2EEB70@gmail.com>
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_83B2903D-FEDB-4D77-9ACA-FD5C8C5BAFD4"
Mime-Version: 1.0 (Mac OS X Mail 10.2 \(3259\))
Subject: Re: [PATCH] include sys/sysmacros.h for getting major() definition
Date: Sun, 18 Dec 2016 16:12:43 -0800
In-Reply-To: <c2f3a5ec-f28c-086c-666b-5cf76030c2ab@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
To: Andrei Borzenkov <arvidjaar@gmail.com>
References: <1482090557-15453-1-git-send-email-raj.khem@gmail.com>
	<7403132d-12f4-a41f-7259-d2004c01350f@gmail.com>
	<9DE3275F-0D26-4757-A74B-9FA574376DBE@gmail.com>
	<e7397ee7-4b73-db17-fde0-fb88b4a4cbcd@gmail.com>
	<E81FE129-9809-4569-A636-C85FDE2A1C07@gmail.com>
	<c2f3a5ec-f28c-086c-666b-5cf76030c2ab@gmail.com>
X-Mailer: Apple Mail (2.3259)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400e:c00::230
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
X-List-Received-Date: Mon, 19 Dec 2016 00:12:50 -0000


--Apple-Mail=_83B2903D-FEDB-4D77-9ACA-FD5C8C5BAFD4
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8


> On Dec 18, 2016, at 12:57 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>=20
> 18.12.2016 23:44, Khem Raj =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>=20
>>> On Dec 18, 2016, at 12:41 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>>>=20
>>> 18.12.2016 23:38, Khem Raj =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>>=20
>>>> Thanks for your review. On further investigation the issue seems to =
be autoconf related
>>>> with commit
>>>> =
http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D7a5b301e3adb8e05428=
8518a325135a1883c1c6c =
<http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D7a5b301e3adb8e0542=
88518a325135a1883c1c6c>
>>>>=20
>>>> grub is using AC_HEADER_MAJOR to find this out, however the check =
is failing
>>>=20
>>> Please attach config.log.
>>>=20
>>>=20
>=20
> This should be fixed in autoconf commit
> e17a30e987d7ee695fb4294a82d987ec3dc9b974 which will be in 2.70. I do =
not
> know what plans there are to release it. Can you test if using current
> autoconf GIT fixes this? You will need to rebuild configure using
> updated autoconf.

I backported that patch into 2.69 and this fixed the issue. This patch =
can be dropped since its not needed with 2.70+
and with the above back port for older autoconf.=

--Apple-Mail=_83B2903D-FEDB-4D77-9ACA-FD5C8C5BAFD4
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=utf-8

<html><head><meta http-equiv=3D"Content-Type" content=3D"text/html =
charset=3Dutf-8"></head><body style=3D"word-wrap: break-word; =
-webkit-nbsp-mode: space; -webkit-line-break: after-white-space;" =
class=3D""><br class=3D""><div><blockquote type=3D"cite" class=3D""><div =
class=3D"">On Dec 18, 2016, at 12:57 PM, Andrei Borzenkov &lt;<a =
href=3D"mailto:arvidjaar@gmail.com" class=3D"">arvidjaar@gmail.com</a>&gt;=
 wrote:</div><br class=3D"Apple-interchange-newline"><div class=3D""><span=
 style=3D"font-family: FiraMono-Regular; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: normal; letter-spacing: =
normal; orphans: auto; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; widows: auto; word-spacing: =
0px; -webkit-text-stroke-width: 0px; float: none; display: inline =
!important;" class=3D"">18.12.2016 23:44, Khem Raj =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:</span><br style=3D"font-family: FiraMono-Regular; font-size: =
13px; font-style: normal; font-variant-caps: normal; font-weight: =
normal; letter-spacing: normal; orphans: auto; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; widows: =
auto; word-spacing: 0px; -webkit-text-stroke-width: 0px;" =
class=3D""><blockquote type=3D"cite" style=3D"font-family: =
FiraMono-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: normal; letter-spacing: normal; =
orphans: auto; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; widows: auto; word-spacing: 0px; =
-webkit-text-size-adjust: auto; -webkit-text-stroke-width: 0px;" =
class=3D""><br class=3D""><blockquote type=3D"cite" class=3D"">On Dec =
18, 2016, at 12:41 PM, Andrei Borzenkov &lt;<a =
href=3D"mailto:arvidjaar@gmail.com" class=3D"">arvidjaar@gmail.com</a>&gt;=
 wrote:<br class=3D""><br class=3D"">18.12.2016 23:38, Khem Raj =
=D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br class=3D""><blockquote type=3D"cite" =
class=3D""><br class=3D"">Thanks for your review. On further =
investigation the issue seems to be autoconf related<br class=3D"">with =
commit<br class=3D""><a =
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
class=3D""></blockquote></blockquote><br style=3D"font-family: =
FiraMono-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: normal; letter-spacing: normal; =
orphans: auto; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; widows: auto; word-spacing: 0px; =
-webkit-text-stroke-width: 0px;" class=3D""><span style=3D"font-family: =
FiraMono-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: normal; letter-spacing: normal; =
orphans: auto; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; widows: auto; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; float: none; display: inline =
!important;" class=3D"">This should be fixed in autoconf =
commit</span><br style=3D"font-family: FiraMono-Regular; font-size: =
13px; font-style: normal; font-variant-caps: normal; font-weight: =
normal; letter-spacing: normal; orphans: auto; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; widows: =
auto; word-spacing: 0px; -webkit-text-stroke-width: 0px;" class=3D""><span=
 style=3D"font-family: FiraMono-Regular; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: normal; letter-spacing: =
normal; orphans: auto; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; widows: auto; word-spacing: =
0px; -webkit-text-stroke-width: 0px; float: none; display: inline =
!important;" class=3D"">e17a30e987d7ee695fb4294a82d987ec3dc9b974 which =
will be in 2.70. I do not</span><br style=3D"font-family: =
FiraMono-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: normal; letter-spacing: normal; =
orphans: auto; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; widows: auto; word-spacing: 0px; =
-webkit-text-stroke-width: 0px;" class=3D""><span style=3D"font-family: =
FiraMono-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: normal; letter-spacing: normal; =
orphans: auto; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; widows: auto; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; float: none; display: inline =
!important;" class=3D"">know what plans there are to release it. Can you =
test if using current</span><br style=3D"font-family: FiraMono-Regular; =
font-size: 13px; font-style: normal; font-variant-caps: normal; =
font-weight: normal; letter-spacing: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: 0px;" =
class=3D""><span style=3D"font-family: FiraMono-Regular; font-size: =
13px; font-style: normal; font-variant-caps: normal; font-weight: =
normal; letter-spacing: normal; orphans: auto; text-align: start; =
text-indent: 0px; text-transform: none; white-space: normal; widows: =
auto; word-spacing: 0px; -webkit-text-stroke-width: 0px; float: none; =
display: inline !important;" class=3D"">autoconf GIT fixes this? You =
will need to rebuild configure using</span><br style=3D"font-family: =
FiraMono-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: normal; letter-spacing: normal; =
orphans: auto; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; widows: auto; word-spacing: 0px; =
-webkit-text-stroke-width: 0px;" class=3D""><span style=3D"font-family: =
FiraMono-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: normal; letter-spacing: normal; =
orphans: auto; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; widows: auto; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; float: none; display: inline =
!important;" class=3D"">updated =
autoconf.</span></div></blockquote></div><br class=3D""><div class=3D"">I =
backported that patch into 2.69 and this fixed the issue. This patch can =
be dropped since its not needed with 2.70+</div><div class=3D"">and with =
the above back port for older autoconf.</div></body></html>=

--Apple-Mail=_83B2903D-FEDB-4D77-9ACA-FD5C8C5BAFD4--

