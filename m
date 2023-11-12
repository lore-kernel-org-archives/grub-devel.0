Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F16C7C4167D
	for <grub-devel@archiver.kernel.org>; Sun, 12 Nov 2023 15:51:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r2CjN-0000Lm-CB; Sun, 12 Nov 2023 10:50:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <main@axelen.xyz>) id 1r2CRU-0005XC-B0
 for grub-devel@gnu.org; Sun, 12 Nov 2023 10:32:08 -0500
Received: from [2001:470:28:3b8::1337] (helo=mail.axelen.xyz)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <main@axelen.xyz>) id 1r2CRR-00075G-P3
 for grub-devel@gnu.org; Sun, 12 Nov 2023 10:32:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axelen.xyz; s=2023;
 t=1699802713;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=NH48OgLF8ecYQdlFVPbbe4cmnJ3RzTypHXfTeVlEBEg=;
 b=OZChbxMtwavPFei+Z+i6feo29HMfmcR1U7SYjBOot1LyuigA21QGKB/ZKAPbQJTJTEhDYn
 lrdi+8FDfeV7F7Vv68jXCeHKpeGQBcgmriyaMlui3EatNQOh9qruIZXJPa7P9/ImMiX1Fh
 n8KceOPad1bpCANVJ/mSVPK90+aWBDXz+PpP7vTBy+FmelH8iK1W63Cx61uKzsSVWxK8G0
 BOk5m82eT6uR9yrP0+3042DuqOhdy8BQZ9Mk0dKgII+mP0/mCLWBGeSrMtuuhpx39qyQK9
 gOkRsJIsonJdPVNrvTYBieowZWLK8gvZeQmUkLyDHV/djKMizapbWqBqAoQHvw==
Date: Sun, 12 Nov 2023 16:25:13 +0100
To: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <dkiper@net-space.pl>,
 Leah Rowe <leah@libreboot.org>, grub-devel@gnu.org,
 Glenn Washburn <development@efficientek.com>,
 Nicholas Johnson <nick@nicholasjohnson.ch>, phcoder@gmail.com
Subject: Re: PATCHES: argon2 key derivation for luks2
User-Agent: K-9 Mail for Android
In-Reply-To: <ZU_CowDwsXyA-IUh@ncase>
References: <20231031113936.02da6802663e1bffa0c76888@libreboot.org>
 <20231031135758.3grgqch3cspv26nf@tomti.i.net-space.pl>
 <ZUc4-ZL0zvrOiVAm@dj3ntoo> <ZU_CowDwsXyA-IUh@ncase>
Message-ID: <06A8FD12-82DE-4233-BC1E-E55C5851BEBA@axelen.xyz>
MIME-Version: 1.0
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2001:470:28:3b8::1337
 (failed)
Received-SPF: pass client-ip=2001:470:28:3b8::1337;
 envelope-from=main@axelen.xyz; helo=mail.axelen.xyz
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 12 Nov 2023 10:50:34 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
From: Ax333l via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ax333l <main@axelen.xyz>
Content-Type: multipart/mixed; boundary="===============7140259080580322702=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7140259080580322702==
Content-Type: multipart/alternative;
 boundary=----KLLF0AR0QEWBW4Y6HYQRP5OPSSB22V
Content-Transfer-Encoding: 7bit

------KLLF0AR0QEWBW4Y6HYQRP5OPSSB22V
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

(Sending this again due to email client issues)

I updated the description of my AUR package to give credit to Patrick
Steinhardt=2E He is the author of the patches=2E
I apologize for any confusion I may have caused=2E


One thing I discovered when maintaining the AUR package is that the
argon2 module cannot allocate enough memory on some modern laptops=2E
I don't know if this is caused by the argon2 implementation, grub's
memory manager or bad UEFI implementations=2E My laptop and some users of =
my package have
been experiencing it=2E If anyone here wants to look into it, let me know=
=2E

- Axel

On November 11, 2023 7:06:27 PM GMT+01:00, Patrick Steinhardt <ps@pks=2Eim=
> wrote:
>On Sun, Nov 05, 2023 at 01:40:57AM -0500, Oskari Pirhonen wrote:
>> On Tue, Oct 31, 2023 at 14:57:58 +0100, Daniel Kiper wrote:
>> > Adding a few folks who were working on this=2E=2E=2E
>> >=20
>> > On Tue, Oct 31, 2023 at 11:39:36AM +0000, Leah Rowe via Grub-devel wr=
ote:
>> > > i'm not sure if the grub devs have seen this or not=2E anyway, see
>> > > attached patches=2E i didn't make these myself but i'm sending them=
 here=2E
>> > > it's the PHC (password hash competition) implementation of argon2,
>> > > adapted for the grub source code=2E i've been using this in librebo=
ot and
>> > > it works very well, allows use of cryptomount on modern LUKS2 with
>> > > argon2 key deriv, so you don't need to downgrade to luks1 or pbkdf2
>> > > anymore=2E i wrote about it here: https://libreboot=2Eorg/news/argo=
n2=2Ehtml
>> > >
>> > > one thing to note is that though the code is free software, it's a
>> > > permissive non-copyleft license; i still think grub should make use=
 of
>> > > it, regardless=2E grub has lacked argon2 for years now, and re-writ=
ing it
>> > > will probably be a lot of wasted effort if the phc one works=2E
>> > >
>> > > the phc implementation was originally adapted by someone named Axel=
, to
>> > > the archlinux aur for grub 2=2E06:
>> > > https://aur=2Earchlinux=2Eorg/cgit/aur=2Egit/tree/?h=3Dgrub-improve=
d-luks2-git&id=3D1c7932d90f1f62d0fd5485c5eb8ad79fa4c2f50d
>> > >
>> > > nicholas johnson (https://nicholasjohnson=2Ech/) contacted me telli=
ng me
>> > > he'd re-adapted the code for grub 2=2E12, on top of the rc1 tag=2E =
i then
>> > > started using it in libreboot's grub=2E
>> > >
>> > > it would be nice if this could make it into the grub 2=2E12 release=
! the
>> > > patches are attached=2E
>> > >
>> > > PS: the original PHC code is here:
>> > > https://github=2Ecom/P-H-C/phc-winner-argon2
>> >=20
>> > It seems to me this is based on Patrick Steinhardt work=2E AFAICT Pat=
rick
>> > is going to repost new version of the patch set after the release=2E =
So,
>> > I hope it will be included in the GRUB 2=2E14=2E We are not able to t=
ake this
>> > patch set into upcoming release in this stage of development=2E Sorry
>> > about that=2E=2E=2E
>> >=20
>>=20
>> Patrick also mentioned that he'd prefer it if the bundled gcrypt was
>> updated to a version with Argon2 support rather than adapting the
>> reference implementation, but that it is "a _major_ effort"=2E [1]
>>=20
>> - Oskari
>>=20
>> [1]: https://lore=2Ekernel=2Eorg/grub-devel/Y3xs82f11kZSSi5I@ncase/
>
>Indeed=2E I had several tries at updating the vendored libgcrypt, but
>doing this is quite a frustrating experience to say the least=2E Every
>time I started I eventually gave up=2E
>
>So in the end I'm of two minds: yes, it would be great to pull in Argon2
>via an updated libgcrypt instead of using the reference implementation=2E
>But to be frank, I do not feel like I have the time or the motivation to
>do the update myself given that it is such a huge task=2E So in the end,
>we may just be pragmatic and use the reference implementation for the
>time being until somebody steps up and does the update of libgcrypt=2E
>
>I also wouldn't mind if somebody else wants to step up and build on top
>of the work that I already did, but in that case I'd appreciate a
>"Based-on-patch-by:" trailer in the commits=2E But if nobody does, and if
>Daniel thinks that the reference implementation is okay for now, then I
>will resubmit the patches once GRUB 2=2E12 is out of the door=2E
>
>Patrick

------KLLF0AR0QEWBW4Y6HYQRP5OPSSB22V
Content-Type: text/html;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div dir=3D"auto">(Sending this again due to email=
 client issues)<br><br>I updated the description of my AUR package to give =
credit to Patrick<br>Steinhardt=2E He is the author of the patches=2E<br>I =
apologize for any confusion I may have caused=2E<br><br><br>One thing I dis=
covered when maintaining the AUR package is that the<br>argon2 module canno=
t allocate enough memory on some modern laptops=2E<br>I don't know if this =
is caused by the argon2 implementation, grub's<br>memory manager or bad UEF=
I implementations=2E My laptop and some users of my package have<br>been ex=
periencing it=2E If anyone here wants to look into it, let me know=2E<br><b=
r>- Axel</div><br><br><div class=3D"gmail_quote"><div dir=3D"auto">On Novem=
ber 11, 2023 7:06:27 PM GMT+01:00, Patrick Steinhardt &lt;ps@pks=2Eim&gt; w=
rote:</div><blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0=
=2E8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">
<pre class=3D"k9mail"><div dir=3D"auto">On Sun, Nov 05, 2023 at 01:40:57AM=
 -0500, Oskari Pirhonen wrote:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin: 0pt 0pt 1ex 0=2E8ex; border-left: 1px solid #729fcf; paddin=
g-left: 1ex;"><div dir=3D"auto">On Tue, Oct 31, 2023 at 14:57:58 +0100, Dan=
iel Kiper wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin=
: 0pt 0pt 1ex 0=2E8ex; border-left: 1px solid #ad7fa8; padding-left: 1ex;">=
<div dir=3D"auto">Adding a few folks who were working on this=2E=2E=2E<br><=
br>On Tue, Oct 31, 2023 at 11:39:36AM +0000, Leah Rowe via Grub-devel wrote=
:<br></div><blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 1ex 0=
=2E8ex; border-left: 1px solid #8ae234; padding-left: 1ex;"><div dir=3D"aut=
o"> i'm not sure if the grub devs have seen this or not=2E anyway, see<br> =
attached patches=2E i didn't make these myself but i'm sending them here=2E=
<br> it's the PHC (password hash competition) implementation of argon2,<br>=
 adapted for the grub source code=2E i've been using this in libreboot and<=
br> it works very well, allows use of cryptomount on modern LUKS2 with<br> =
argon2 key deriv, so you don't need to downgrade to luks1 or pbkdf2<br> any=
more=2E i wrote about it here: <a href=3D"https://libreboot=2Eorg/news/argo=
n2=2Ehtml">https://libreboot=2Eorg/news/argon2=2Ehtml</a><br><br> one thing=
 to note is that though the code is free software, it's a<br> permissive no=
n-copyleft license; i still think grub should make use of<br> it, regardles=
s=2E grub has lacked argon2 for years now, and re-writing it<br> will proba=
bly be a lot of wasted effort if the phc one works=2E<br><br> the phc imple=
mentation was originally adapted by someone named Axel, to<br> the archlinu=
x aur for grub 2=2E06:<br> <a href=3D"https://aur=2Earchlinux=2Eorg/cgit/au=
r=2Egit/tree/?h=3Dgrub-improved-luks2-git&amp;id=3D1c7932d90f1f62d0fd5485c5=
eb8ad79fa4c2f50d">https://aur=2Earchlinux=2Eorg/cgit/aur=2Egit/tree/?h=3Dgr=
ub-improved-luks2-git&amp;id=3D1c7932d90f1f62d0fd5485c5eb8ad79fa4c2f50d</a>=
<br><br> nicholas johnson (<a href=3D"https://nicholasjohnson=2Ech/">https:=
//nicholasjohnson=2Ech/</a>) contacted me telling me<br> he'd re-adapted th=
e code for grub 2=2E12, on top of the rc1 tag=2E i then<br> started using i=
t in libreboot's grub=2E<br><br> it would be nice if this could make it int=
o the grub 2=2E12 release! the<br> patches are attached=2E<br><br> PS: the =
original PHC code is here:<br> <a href=3D"https://github=2Ecom/P-H-C/phc-wi=
nner-argon2">https://github=2Ecom/P-H-C/phc-winner-argon2</a><br></div></bl=
ockquote><div dir=3D"auto"><br>It seems to me this is based on Patrick Stei=
nhardt work=2E AFAICT Patrick<br>is going to repost new version of the patc=
h set after the release=2E So,<br>I hope it will be included in the GRUB 2=
=2E14=2E We are not able to take this<br>patch set into upcoming release in=
 this stage of development=2E Sorry<br>about that=2E=2E=2E<br><br></div></b=
lockquote><div dir=3D"auto"><br>Patrick also mentioned that he'd prefer it =
if the bundled gcrypt was<br>updated to a version with Argon2 support rathe=
r than adapting the<br>reference implementation, but that it is "a _major_ =
effort"=2E [1]<br><br>- Oskari<br><br>[1]: <a href=3D"https://lore=2Ekernel=
=2Eorg/grub-devel/Y3xs82f11kZSSi5I@ncase/">https://lore=2Ekernel=2Eorg/grub=
-devel/Y3xs82f11kZSSi5I@ncase/</a><br></div></blockquote><div dir=3D"auto">=
<br>Indeed=2E I had several tries at updating the vendored libgcrypt, but<b=
r>doing this is quite a frustrating experience to say the least=2E Every<br=
>time I started I eventually gave up=2E<br><br>So in the end I'm of two min=
ds: yes, it would be great to pull in Argon2<br>via an updated libgcrypt in=
stead of using the reference implementation=2E<br>But to be frank, I do not=
 feel like I have the time or the motivation to<br>do the update myself giv=
en that it is such a huge task=2E So in the end,<br>we may just be pragmati=
c and use the reference implementation for the<br>time being until somebody=
 steps up and does the update of libgcrypt=2E<br><br>I also wouldn't mind i=
f somebody else wants to step up and build on top<br>of the work that I alr=
eady did, but in that case I'd appreciate a<br>"Based-on-patch-by:" trailer=
 in the commits=2E But if nobody does, and if<br>Daniel thinks that the ref=
erence implementation is okay for now, then I<br>will resubmit the patches =
once GRUB 2=2E12 is out of the door=2E<br><br>Patrick<br></div></pre></bloc=
kquote></div></body></html>
------KLLF0AR0QEWBW4Y6HYQRP5OPSSB22V--


--===============7140259080580322702==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7140259080580322702==--

