Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vl0gZ-0005LZ-9h
	for mharc-grub-devel@gnu.org; Mon, 25 Nov 2013 13:15:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37190)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Vl0gU-0005JH-Qo
	for grub-devel@gnu.org; Mon, 25 Nov 2013 13:15:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Vl0gS-0002Np-TS
	for grub-devel@gnu.org; Mon, 25 Nov 2013 13:14:58 -0500
Received: from mail-oa0-x22d.google.com ([2607:f8b0:4003:c02::22d]:58127)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Vl0gS-0002Ng-Nl
	for grub-devel@gnu.org; Mon, 25 Nov 2013 13:14:56 -0500
Received: by mail-oa0-f45.google.com with SMTP id o6so4753403oag.18
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 10:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=f5zMRkQMia+BwYraYP7qUZ///pHuX7FTRhveTG2CW2Q=;
	b=jkbj2IsWLBQpeFyRx3LBV2TjHPEesN4US5gduaAHYhqNLxVs95i7HO5vf7Cx8+rLQI
	k+o1xTTHG8BrveoWQNjsPY9WTuFla8RiQ5ozHvPxljrwQoDPFKQ4SZm00ZukHpK4gWhE
	flksB2fD1ebduKmsr04YJQZJ+my63xb7yOI4qavdfYt40v08vvzRvwzIuujhFvJz1+Gs
	NERGLUkwG0zqUosC5LqU9ADgLCqFkcOBbcRkZnjrCSD3EvEHLc8EjgExfPJx6i0LnDgs
	znOu8tQa8lk/MDUIBIOE8H7rVhiEKCSzuEPrpClUsVnx9pxew1Kd6EfdeFYpsNpRQAFe
	9bqw==
MIME-Version: 1.0
X-Received: by 10.60.145.207 with SMTP id sw15mr7467887oeb.38.1385403295770;
	Mon, 25 Nov 2013 10:14:55 -0800 (PST)
Received: by 10.182.161.71 with HTTP; Mon, 25 Nov 2013 10:14:55 -0800 (PST)
In-Reply-To: <52938FB1.3000108@gmail.com>
References: <52938FB1.3000108@gmail.com>
Date: Mon, 25 Nov 2013 13:14:55 -0500
Message-ID: <CAKCeAn--L46t=OSFx3KrOmuckGHrfYHXCHcDr6S+yXfKAX4ENw@mail.gmail.com>
Subject: Re: 2.02 Release roadmap
From: SevenBits <sevenbitstech@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b5d474050add604ec04570d
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c02::22d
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
X-List-Received-Date: Mon, 25 Nov 2013 18:15:00 -0000

--047d7b5d474050add604ec04570d
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

It is too late, then, to submit a patch adding a new command to GRUB? I've
been meaning to submit it but have been busy... it's already done and
everything, just want to see if I can get upstream. :)


On Mon, Nov 25, 2013 at 12:58 PM, Vladimir '=CF=86-coder/phcoder' Serbinenk=
o <
phcoder@gmail.com> wrote:

> Hello, all. It's time to start gearing towards 2.02 release
> - 2.01 number will be skipped in order to follow odd/even convention for
> release/git.
> On 17th December will be the feature freeze, after it only bugfixes and
> documentation will be committed.
> Release will be when we're confifent enough in absence of major bugs.
> Features I expect to go in before freeze:
> - Leif Lindholm's arm64 port: it's pretty complete from what I saw.
> - multiboot2 extension to skip teminating boot services
> - mac HFS+ install
> - yeeloong 3A support (almost done)
> - grub-file
> - truecrypt
> - Andrey's inline inode patch
>
> In case anyone has unreviewed patches please inform me as soon as
> possible (mail could have been lost or I might have forgotten some of the=
m)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--047d7b5d474050add604ec04570d
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">It is too late, then, to submit a patch adding a new comma=
nd to GRUB? I&#39;ve been meaning to submit it but have been busy... it&#39=
;s already done and everything, just want to see if I can get upstream. :)<=
/div>
<div class=3D"gmail_extra"><br><br><div class=3D"gmail_quote">On Mon, Nov 2=
5, 2013 at 12:58 PM, Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko <span =
dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phco=
der@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">Hello, all. It&#39;s time to start gearing t=
owards 2.02 release<br>
- 2.01 number will be skipped in order to follow odd/even convention for<br=
>
release/git.<br>
On 17th December will be the feature freeze, after it only bugfixes and<br>
documentation will be committed.<br>
Release will be when we&#39;re confifent enough in absence of major bugs.<b=
r>
Features I expect to go in before freeze:<br>
- Leif Lindholm&#39;s arm64 port: it&#39;s pretty complete from what I saw.=
<br>
- multiboot2 extension to skip teminating boot services<br>
- mac HFS+ install<br>
- yeeloong 3A support (almost done)<br>
- grub-file<br>
- truecrypt<br>
- Andrey&#39;s inline inode patch<br>
<br>
In case anyone has unreviewed patches please inform me as soon as<br>
possible (mail could have been lost or I might have forgotten some of them)=
<br>
<br>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br></div>

--047d7b5d474050add604ec04570d--

