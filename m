Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hOB5d-0003Dz-Qs
	for mharc-grub-devel@gnu.org; Tue, 07 May 2019 21:09:45 -0400
Received: from eggs.gnu.org ([209.51.188.92]:51540)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hOB5b-0003Db-AU
	for grub-devel@gnu.org; Tue, 07 May 2019 21:09:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hOB5Y-00075s-8w
	for grub-devel@gnu.org; Tue, 07 May 2019 21:09:42 -0400
Received: from mail-it1-x143.google.com ([2607:f8b0:4864:20::143]:39074)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <neil@nmacleod.com>) id 1hOB5W-0006le-8L
	for grub-devel@gnu.org; Tue, 07 May 2019 21:09:38 -0400
Received: by mail-it1-x143.google.com with SMTP id m186so1310538itd.4
	for <grub-devel@gnu.org>; Tue, 07 May 2019 18:09:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=nmacleod-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=qGjRLRtScGyO+7+lS8wHkSu1GcyS0O7yO5OPXK9EAXc=;
	b=szClwVodtJVBnQECXZunkJElJd6Lb6HYZwfHneo2J7TA08w0OME4hkmrEMsQkZlsxe
	p/4GQLjglfUg6uMtIgjWEYqwiWbvzua5mevjRtYxHqmtoFmMHX/22tG0OOvQLjI1KBRG
	4jHwOOOACRKzj9lOfxqvNkdb804NWVz3zCMElKP3YAxVbsXEahqceCUfwiyV6KRG8f0A
	nxJvDnhWb93Y68mjFDKuRo6fKpaAXLBZwlWf3sx88J7r0n77jGM+hTpr1tPlsq45F3mY
	MTAQXhZ7hZr1/3UNiq5m/mNRYbDgX/uB9W4wYQpHM6E7LiqgMclVgJXKJWQfxepMjr1D
	gqzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=qGjRLRtScGyO+7+lS8wHkSu1GcyS0O7yO5OPXK9EAXc=;
	b=k2RLesVyeey26fW6Eg+iP17KXjSj5k1FhHUWK4RmigPAB/bAV0JcqJh/X/tjKPwe0P
	DGhJFPhCi8aJITQcfq4hQOTEd8ytB8T1Vi4Hvv5LRSjHJX7y23GmSzCSh2lRwQur1CVG
	ImsvLrjkVTDj25UNkFZAH6jCGw7wO2jiilUpwK59DvUdI9kDj6uHfnjyorrBA2J4dJCg
	Ji4ig66Ir5Q0K51NOc9Xx5pKvjpTZhCkJmgcY2OA2zxuTq6DO2FnepvbR6KMQqCSxhCz
	J+oZpNKRZmU1wz7wv+SUM8uqfrkwwqVTed4JC6hc0rUiyn5prDSwG6rJOZSckTkXizL4
	m9dA==
X-Gm-Message-State: APjAAAXLlanQ1CTf4VlPCX+R4izXUEIHlzV5qVhLPL20Hyz3nWP9pcq5
	MHPS3kGHJsW27QEvnXoGOPfqJAyDwFXs6JoouHAWj12j
X-Google-Smtp-Source: APXvYqymA/0ocp0lSN88BOui1f4EUxo5z9U31PgeglzjwPOM3XrSTVAmFYz/2KjklcHWrkuQLDN2usPqymW+rttwNMc=
X-Received: by 2002:a24:610b:: with SMTP id s11mr1145768itc.156.1557277775209; 
	Tue, 07 May 2019 18:09:35 -0700 (PDT)
MIME-Version: 1.0
References: <CAFbqK8kGy1RuMOBMsqRRiOjX-eVYfru7WKyV27p+MqNpBAxWZQ@mail.gmail.com>
	<cb630a6f-4fcf-435e-c277-dae749661ba1@physik.fu-berlin.de>
	<CAFbqK8moaFr3v=TO+Wa62=7EHz0mx6DNDAdrMC9brMKrtRFYXg@mail.gmail.com>
	<CAFbqK8=j9VAJBysHQyrHSq3mpOCgYbEeNOmFdhSx2eEVzxNCCw@mail.gmail.com>
	<CAFbqK8=qbRG_3quHAjyKee6+ULMU0k1ovTt2AwSGp=gRCPaotg@mail.gmail.com>
In-Reply-To: <CAFbqK8=qbRG_3quHAjyKee6+ULMU0k1ovTt2AwSGp=gRCPaotg@mail.gmail.com>
From: Neil MacLeod <neil@nmacleod.com>
Date: Wed, 8 May 2019 02:09:17 +0100
Message-ID: <CAFbqK8=ZzNoPnSpmBDNrW8pHJEFw1+NLKxFOT1_+fOYW2b-qOw@mail.gmail.com>
Subject: Re: gcc9.1 and f2fs
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000009bf122058855fcc3"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::143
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
X-List-Received-Date: Wed, 08 May 2019 01:09:44 -0000

--0000000000009bf122058855fcc3
Content-Type: text/plain; charset="UTF-8"

Sorry, wrong patch in previous email - this is the one for grub!

Neil

On Wed, 8 May 2019 at 01:51, Neil MacLeod <neil@nmacleod.com> wrote:
>
> Adrian
>
> I used the attached patch and grub is now building for me with gcc-9.1.
>
> I've no idea if this is the right solution, but it does at least work
> (ie. builds) which is all I require for now as I'm not personally
> using grub in the distribution I'm building (LibreELEC) and can't
> actually say if it works at run-time.
>
> Many thanks
> Neil
>
>
> On Mon, 6 May 2019 at 20:58, Neil MacLeod <neil@nmacleod.com> wrote:
> >
> > Hi Adrian
> >
> > With your patch, grub now fails to build as follows:
> >
> > fs/f2fs.c: In function 'grub_f2fs_get_block':
> > fs/f2fs.c:864:43: error: 'offset' may be used uninitialized in this
> > function [-Werror=maybe-uninitialized]
> >   864 |     return grub_le_to_cpu32 (inode->i_addr[offset[0]]);
> >       |                                           ^
> > cc1: all warnings being treated as errors
> > make[4]: *** [Makefile:33773: fs/f2fs_module-f2fs.o] Error 1
> >
> > This is the last 1000 lines of the build log with your patch applied:
> > http://ix.io/1IfE
> >
> > And this is the f2fs.c used for the compilation (it includes your
> > patch): http://ix.io/1IfC
> >
> > Many thanks
> > Neil
> >
> > On Mon, 6 May 2019 at 19:19, Neil MacLeod <neil@nmacleod.com> wrote:
> > >
> > > Thanks Adrian - testing with your patch now, will be another hour or
> > > so until the build is complete (cross-compiling environment with own
> > > toolchain etc.)
> > >
> > > Just a correction, I'm testing with
> > > 4dd4ceec023111a4ccf69f8de6fa0885c6847a35 (current HEAD) - looks like I
> > > cut & pasted a rev from a different repo in my original post!
> > >
> > > Regards
> > > Neil
> > >
> > > On Mon, 6 May 2019 at 18:59, John Paul Adrian Glaubitz
> > > <glaubitz@physik.fu-berlin.de> wrote:
> > > >
> > > > On 5/6/19 7:15 PM, Neil MacLeod wrote:
> > > > > Does anyone have a patch?
> > > >
> > > > Try the attached patch.
> > > >
> > > > Adrian
> > > >
> > > > --
> > > >  .''`.  John Paul Adrian Glaubitz
> > > > : :' :  Debian Developer - glaubitz@debian.org
> > > > `. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
> > > >   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

--0000000000009bf122058855fcc3
Content-Type: application/octet-stream; name="f2fs-uninitialized.patch"
Content-Disposition: attachment; filename="f2fs-uninitialized.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_jveiymbi0>
X-Attachment-Id: f_jveiymbi0

RnJvbSA3MGZkODA4ZjdkNTAyMTg4YTZiZGFkZTZiNmIzNDNmYzk3ZWNmYWM5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBNaWxob3VzZVZIIDxtaWxob3VzZVZILmdpdGh1YkBubWFjbGVv
ZC5jb20+CkRhdGU6IFdlZCwgOCBNYXkgMjAxOSAwMTo0MjoyNyArMDEwMApTdWJqZWN0OiBbUEFU
Q0hdIGYyZnM6IERpc2FibGUgZ2NjOSAtV21heWJlLXVuaW5pdGlhbGl6ZWQKCi0tLQogZ3J1Yi1j
b3JlL2ZzL2YyZnMuYyB8IDkgKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgOSBpbnNlcnRpb25z
KCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL2YyZnMuYyBiL2dydWItY29yZS9mcy9mMmZz
LmMKaW5kZXggNjQ0NjUzZC4uZDAzMDhmZSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2ZzL2YyZnMu
YworKysgYi9ncnViLWNvcmUvZnMvZjJmcy5jCkBAIC04NDgsNiArODQ4LDExIEBAIGdydWJfZjJm
c19tb3VudCAoZ3J1Yl9kaXNrX3QgZGlzaykKICAgcmV0dXJuIE5VTEw7CiB9CiAKKyNpZiBfX0dO
VUNfXyA+PSA5CisjcHJhZ21hIEdDQyBkaWFnbm9zdGljIHB1c2gKKyNwcmFnbWEgR0NDIGRpYWdu
b3N0aWMgaWdub3JlZCAiLVdtYXliZS11bmluaXRpYWxpemVkIgorI2VuZGlmCisKIC8qIEd1YXJh
bnRlZSBpbmxpbmVfZGF0YSB3YXMgaGFuZGxlZCBieSBjYWxsZXIuICovCiBzdGF0aWMgZ3J1Yl9k
aXNrX2FkZHJfdAogZ3J1Yl9mMmZzX2dldF9ibG9jayAoZ3J1Yl9mc2hlbHBfbm9kZV90IG5vZGUs
IGdydWJfZGlza19hZGRyX3QgYmxvY2tfb2ZzKQpAQCAtODg4LDYgKzg5MywxMCBAQCBncnViX2Yy
ZnNfZ2V0X2Jsb2NrIChncnViX2ZzaGVscF9ub2RlX3Qgbm9kZSwgZ3J1Yl9kaXNrX2FkZHJfdCBi
bG9ja19vZnMpCiAgIHJldHVybiBibG9ja19hZGRyOwogfQogCisjaWYgX19HTlVDX18gPj0gOQor
I3ByYWdtYSBHQ0MgZGlhZ25vc3RpYyBwb3AKKyNlbmRpZgorCiBzdGF0aWMgZ3J1Yl9zc2l6ZV90
CiBncnViX2YyZnNfcmVhZF9maWxlIChncnViX2ZzaGVscF9ub2RlX3Qgbm9kZSwKICAgICAgICAg
ICAgICAgICAgICAgIGdydWJfZGlza19yZWFkX2hvb2tfdCByZWFkX2hvb2ssIHZvaWQgKnJlYWRf
aG9va19kYXRhLAotLSAKMi43LjQKCg==
--0000000000009bf122058855fcc3--

