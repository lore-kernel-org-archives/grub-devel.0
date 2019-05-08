Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hOAoD-0007BR-18
	for mharc-grub-devel@gnu.org; Tue, 07 May 2019 20:51:45 -0400
Received: from eggs.gnu.org ([209.51.188.92]:49245)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hOAoA-0007A4-8h
	for grub-devel@gnu.org; Tue, 07 May 2019 20:51:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hOAo9-0003X5-5s
	for grub-devel@gnu.org; Tue, 07 May 2019 20:51:42 -0400
Received: from mail-io1-xd44.google.com ([2607:f8b0:4864:20::d44]:45851)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <neil@nmacleod.com>) id 1hOAo8-0003Qa-CZ
	for grub-devel@gnu.org; Tue, 07 May 2019 20:51:41 -0400
Received: by mail-io1-xd44.google.com with SMTP id b3so10078850iob.12
	for <grub-devel@gnu.org>; Tue, 07 May 2019 17:51:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=nmacleod-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=qHDu3hzpUgeZPGJkpD4dTU7mOUeTqO+MN6aEYw49Ats=;
	b=gPeblkauWGizDD7fr5xetWpTKe2rA0AOlYoYJLJ8PMlq8nz+yFGHMfIT/eOw7ado3t
	He4jYXyeawsLnc+zJDcESGzZeo5A69VlXsF8lNT3WFxDwUEgUIcYHzjeyanDoEbsMRIX
	w6Yx0F4123lfZ0d956GODPSDfa5dcQU8FRsy8xKHUDKhRO8l5xbXathsoQdvQfN3Artj
	Pn+EDWsb6Xij3IDRbWPIupY/Ixq6vyHEb5Epzcd8MMVoqooWCuZjuZo2h7Tm4ziajg9V
	+xhjKDvCqDQ5Gjs7S+o5LIAL6Wk59y60lblcOLHh0UwXnBvpD5OiLejmvFQvBpOxv82l
	tzaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=qHDu3hzpUgeZPGJkpD4dTU7mOUeTqO+MN6aEYw49Ats=;
	b=ifUsUKV9mjY8nttESLbKSa2ZqRW6r0XobQIU6GO/6TuaedYw7pxyttV71UhhXy5bCY
	H1Q6H9VQE25Lg7/IRi6k2R+LcRR8cMyZ0qmHCpKM+GsxzlmZ6OpK+KF4xpJetFE1vQI8
	4Q7g76tuvvsd/onQk177KyouKzz5dN97bPOdeQoA4bDQGw7SOJeHCWKnU/qdln9SVRjq
	a7ai0YDZvvqzLoxhPtD/DyQc8WYDYzg0ui8fZxH3aMyq9hR71pgEC2+iLIVq1RF2pcKI
	LMF/+AsGAkdZWiRWhe2HYLfZcLvFglxhx2ROfS0zc1i1CFcJWwSJd96QbyjbQYo1PyWf
	cOXg==
X-Gm-Message-State: APjAAAW/TtCf5DXTx7HZa/tMJEFpRfkBouvxOEL9Yy1MNZzhTZy6yQn1
	UlX9Fw4NKn0AFHL81u+tKxOmYiIl0qTDM1Qb7MiNs1+C
X-Google-Smtp-Source: APXvYqxCKsVhrWV2KufsdtD1umk3g1SUxtw8zq0xjC92KieVteg/KZT5P81dPHUCiYAX4/BcSLM5MgPW6wp9YhYBbMY=
X-Received: by 2002:a5d:8795:: with SMTP id f21mr23598675ion.20.1557276698638; 
	Tue, 07 May 2019 17:51:38 -0700 (PDT)
MIME-Version: 1.0
References: <CAFbqK8kGy1RuMOBMsqRRiOjX-eVYfru7WKyV27p+MqNpBAxWZQ@mail.gmail.com>
	<cb630a6f-4fcf-435e-c277-dae749661ba1@physik.fu-berlin.de>
	<CAFbqK8moaFr3v=TO+Wa62=7EHz0mx6DNDAdrMC9brMKrtRFYXg@mail.gmail.com>
	<CAFbqK8=j9VAJBysHQyrHSq3mpOCgYbEeNOmFdhSx2eEVzxNCCw@mail.gmail.com>
In-Reply-To: <CAFbqK8=j9VAJBysHQyrHSq3mpOCgYbEeNOmFdhSx2eEVzxNCCw@mail.gmail.com>
From: Neil MacLeod <neil@nmacleod.com>
Date: Wed, 8 May 2019 01:51:20 +0100
Message-ID: <CAFbqK8=qbRG_3quHAjyKee6+ULMU0k1ovTt2AwSGp=gRCPaotg@mail.gmail.com>
Subject: Re: gcc9.1 and f2fs
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000007131a7058855bc38"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::d44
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
X-List-Received-Date: Wed, 08 May 2019 00:51:43 -0000

--0000000000007131a7058855bc38
Content-Type: text/plain; charset="UTF-8"

Adrian

I used the attached patch and grub is now building for me with gcc-9.1.

I've no idea if this is the right solution, but it does at least work
(ie. builds) which is all I require for now as I'm not personally
using grub in the distribution I'm building (LibreELEC) and can't
actually say if it works at run-time.

Many thanks
Neil


On Mon, 6 May 2019 at 20:58, Neil MacLeod <neil@nmacleod.com> wrote:
>
> Hi Adrian
>
> With your patch, grub now fails to build as follows:
>
> fs/f2fs.c: In function 'grub_f2fs_get_block':
> fs/f2fs.c:864:43: error: 'offset' may be used uninitialized in this
> function [-Werror=maybe-uninitialized]
>   864 |     return grub_le_to_cpu32 (inode->i_addr[offset[0]]);
>       |                                           ^
> cc1: all warnings being treated as errors
> make[4]: *** [Makefile:33773: fs/f2fs_module-f2fs.o] Error 1
>
> This is the last 1000 lines of the build log with your patch applied:
> http://ix.io/1IfE
>
> And this is the f2fs.c used for the compilation (it includes your
> patch): http://ix.io/1IfC
>
> Many thanks
> Neil
>
> On Mon, 6 May 2019 at 19:19, Neil MacLeod <neil@nmacleod.com> wrote:
> >
> > Thanks Adrian - testing with your patch now, will be another hour or
> > so until the build is complete (cross-compiling environment with own
> > toolchain etc.)
> >
> > Just a correction, I'm testing with
> > 4dd4ceec023111a4ccf69f8de6fa0885c6847a35 (current HEAD) - looks like I
> > cut & pasted a rev from a different repo in my original post!
> >
> > Regards
> > Neil
> >
> > On Mon, 6 May 2019 at 18:59, John Paul Adrian Glaubitz
> > <glaubitz@physik.fu-berlin.de> wrote:
> > >
> > > On 5/6/19 7:15 PM, Neil MacLeod wrote:
> > > > Does anyone have a patch?
> > >
> > > Try the attached patch.
> > >
> > > Adrian
> > >
> > > --
> > >  .''`.  John Paul Adrian Glaubitz
> > > : :' :  Debian Developer - glaubitz@debian.org
> > > `. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
> > >   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

--0000000000007131a7058855bc38
Content-Type: application/octet-stream; name="f2fs-uninitialized.patch"
Content-Disposition: attachment; filename="f2fs-uninitialized.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_jveiabsy0>
X-Attachment-Id: f_jveiabsy0

RnJvbSBhMjNkZWQwMzYzYzAzNGU3M2VlZTg1ZWYwZjEwMjAwYWNjNzYxYzVlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBNaWxob3VzZVZIIDxtaWxob3VzZVZILmdpdGh1YkBubWFjbGVv
ZC5jb20+CkRhdGU6IFdlZCwgOCBNYXkgMjAxOSAwMTo0Mzo1NCArMDEwMApTdWJqZWN0OiBbUEFU
Q0hdIGdydWI6IGFkZCAtV1dtYXliZS11bmluaXRpYWxpemVkIGZpeAoKLS0tCiAuLi4wMi1mMmZz
LURpc2FibGUtZ2NjOS1XbWF5YmUtdW5pbml0aWFsaXplZC5wYXRjaCB8IDM5ICsrKysrKysrKysr
KysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAzOSBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9k
ZSAxMDA2NDQgcGFja2FnZXMvdG9vbHMvZ3J1Yi9wYXRjaGVzL2dydWItMDAwMi1mMmZzLURpc2Fi
bGUtZ2NjOS1XbWF5YmUtdW5pbml0aWFsaXplZC5wYXRjaAoKZGlmZiAtLWdpdCBhL3BhY2thZ2Vz
L3Rvb2xzL2dydWIvcGF0Y2hlcy9ncnViLTAwMDItZjJmcy1EaXNhYmxlLWdjYzktV21heWJlLXVu
aW5pdGlhbGl6ZWQucGF0Y2ggYi9wYWNrYWdlcy90b29scy9ncnViL3BhdGNoZXMvZ3J1Yi0wMDAy
LWYyZnMtRGlzYWJsZS1nY2M5LVdtYXliZS11bmluaXRpYWxpemVkLnBhdGNoCm5ldyBmaWxlIG1v
ZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAuLmJjMmRjOTAKLS0tIC9kZXYvbnVsbAorKysgYi9wYWNr
YWdlcy90b29scy9ncnViL3BhdGNoZXMvZ3J1Yi0wMDAyLWYyZnMtRGlzYWJsZS1nY2M5LVdtYXli
ZS11bmluaXRpYWxpemVkLnBhdGNoCkBAIC0wLDAgKzEsMzkgQEAKK0Zyb20gNzBmZDgwOGY3ZDUw
MjE4OGE2YmRhZGU2YjZiMzQzZmM5N2VjZmFjOSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zy
b206IE1pbGhvdXNlVkggPG1pbGhvdXNlVkguZ2l0aHViQG5tYWNsZW9kLmNvbT4KK0RhdGU6IFdl
ZCwgOCBNYXkgMjAxOSAwMTo0MjoyNyArMDEwMAorU3ViamVjdDogW1BBVENIXSBmMmZzOiBEaXNh
YmxlIGdjYzkgLVdtYXliZS11bmluaXRpYWxpemVkCisKKy0tLQorIGdydWItY29yZS9mcy9mMmZz
LmMgfCA5ICsrKysrKysrKworIDEgZmlsZSBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKykKKworZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9mcy9mMmZzLmMgYi9ncnViLWNvcmUvZnMvZjJmcy5jCitpbmRl
eCA2NDQ2NTNkLi5kMDMwOGZlIDEwMDY0NAorLS0tIGEvZ3J1Yi1jb3JlL2ZzL2YyZnMuYworKysr
IGIvZ3J1Yi1jb3JlL2ZzL2YyZnMuYworQEAgLTg0OCw2ICs4NDgsMTEgQEAgZ3J1Yl9mMmZzX21v
dW50IChncnViX2Rpc2tfdCBkaXNrKQorICAgcmV0dXJuIE5VTEw7CisgfQorIAorKyNpZiBfX0dO
VUNfXyA+PSA5CisrI3ByYWdtYSBHQ0MgZGlhZ25vc3RpYyBwdXNoCisrI3ByYWdtYSBHQ0MgZGlh
Z25vc3RpYyBpZ25vcmVkICItV21heWJlLXVuaW5pdGlhbGl6ZWQiCisrI2VuZGlmCisrCisgLyog
R3VhcmFudGVlIGlubGluZV9kYXRhIHdhcyBoYW5kbGVkIGJ5IGNhbGxlci4gKi8KKyBzdGF0aWMg
Z3J1Yl9kaXNrX2FkZHJfdAorIGdydWJfZjJmc19nZXRfYmxvY2sgKGdydWJfZnNoZWxwX25vZGVf
dCBub2RlLCBncnViX2Rpc2tfYWRkcl90IGJsb2NrX29mcykKK0BAIC04ODgsNiArODkzLDEwIEBA
IGdydWJfZjJmc19nZXRfYmxvY2sgKGdydWJfZnNoZWxwX25vZGVfdCBub2RlLCBncnViX2Rpc2tf
YWRkcl90IGJsb2NrX29mcykKKyAgIHJldHVybiBibG9ja19hZGRyOworIH0KKyAKKysjaWYgX19H
TlVDX18gPj0gOQorKyNwcmFnbWEgR0NDIGRpYWdub3N0aWMgcG9wCisrI2VuZGlmCisrCisgc3Rh
dGljIGdydWJfc3NpemVfdAorIGdydWJfZjJmc19yZWFkX2ZpbGUgKGdydWJfZnNoZWxwX25vZGVf
dCBub2RlLAorICAgICAgICAgICAgICAgICAgICAgIGdydWJfZGlza19yZWFkX2hvb2tfdCByZWFk
X2hvb2ssIHZvaWQgKnJlYWRfaG9va19kYXRhLAorLS0gCisyLjcuNAorCi0tIAoyLjE0LjEKCg==
--0000000000007131a7058855bc38--

