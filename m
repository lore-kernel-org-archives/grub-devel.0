Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlM1i-0002Kf-Jx
	for mharc-grub-devel@gnu.org; Tue, 26 Nov 2013 12:02:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52603)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VlM1f-0002Fn-Cd
	for grub-devel@gnu.org; Tue, 26 Nov 2013 12:02:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VlM1a-00072x-JE
	for grub-devel@gnu.org; Tue, 26 Nov 2013 12:02:15 -0500
Received: from mail-ie0-x234.google.com ([2607:f8b0:4001:c03::234]:47583)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VlM1a-00072t-DM
	for grub-devel@gnu.org; Tue, 26 Nov 2013 12:02:10 -0500
Received: by mail-ie0-f180.google.com with SMTP id tp5so9434620ieb.39
	for <grub-devel@gnu.org>; Tue, 26 Nov 2013 09:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=uUF8ggqwvri6BGK0ANBfVDgtnZzH/t+/RCbskb7Nsqs=;
	b=PSyqV6mO9qbP7wG7wKfVyzkYA1Tl45k8K+v6QiGZCCbLLPBqBKAsciwD/3Czyuf2o7
	1kHWubG5r8r5OkYLYjXIU+shjxqxl93J7NRno25UH8/q2j/7h1gmdG26e8dpND53u7zP
	bRGpDNZDLbC4s2+HadWJaxHUDnQBUBfVH2F3uoIGZgKlrUp6jTjVpng38AizPBxFlv26
	TzQgy6IGg3bXLpqtjhEEgLE4VClDiVgBetYAUqg/kt/1VU//dxLkNWhQUA20lvvKobCr
	wBlQRm9I8R1SAQor0M+hsuA9RcaHV3jaBIiz2/bJ3VusvpLf5P6NOrz6pLCQp8HAsw00
	9U2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=uUF8ggqwvri6BGK0ANBfVDgtnZzH/t+/RCbskb7Nsqs=;
	b=Qq0DFSxlxlxORvRl2r/ooaAQbVFqC6JtzYmY2e55SZG3osSQozbN4jzOUEmMBrxCFF
	zuQbdzyBHW5UWihS3PBpnjamfTNTEzk1JTHJWQ2kxJt3jA4E2zzK1D0hVpn88Wn0Bx4U
	O9iO3JtzSgAFmDeOrvE2ieD0+Fck66YZkqexk+7A/XfpTgM7ZoUzeCDc5fVWksrR3mOB
	GWcForiswjwc3GVH2Zbx3TYx2amw6Mpl5V15vVgZxzgXr6IY4AH4TD+QE/5h2zQKE9cX
	T8GTkNGE2iI1jRHI3bvHhsoKRimCRafFWc/g3GGV3a2BfjZlaOH/ySPWLoxpVVALipTr
	iNuQ==
X-Gm-Message-State: ALoCoQnBwJ+plyCJQn8CfQ0qVtBma6hywsXS9UyosFa/7MKQOMC5XZveZdKHxwSyaVJnmqouC9S5Zam8jkFUp+Mwr9ooCcJQV/uyslq4Sq0fmM8/8MNbQZRX58Xgwj0uSo9TNJaWMfLgtko8NZrYqSh/yjywj5X7cLA4OTIsxAKDOt5+3ihqVE2kO/s3FMYPHJLZhx1zhASH
MIME-Version: 1.0
X-Received: by 10.42.94.78 with SMTP id a14mr1957114icn.77.1385485329669; Tue,
	26 Nov 2013 09:02:09 -0800 (PST)
Received: by 10.64.232.9 with HTTP; Tue, 26 Nov 2013 09:02:09 -0800 (PST)
In-Reply-To: <20131126204033.44ccb984@opensuse.site>
References: <20131126204033.44ccb984@opensuse.site>
Date: Tue, 26 Nov 2013 09:02:09 -0800
Message-ID: <CADtfRCVijViJ2kXw2Wo5WbX19QttWDdZWVFXSr91LkkkBQauYA@mail.gmail.com>
Subject: Re: grub-mkimage and other utils documentation
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=485b397dd431eab05504ec17701a
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::234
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
X-List-Received-Date: Tue, 26 Nov 2013 17:02:17 -0000

--485b397dd431eab05504ec17701a
Content-Type: text/plain; charset=ISO-8859-1

On Tue, Nov 26, 2013 at 8:40 AM, Andrey Borzenkov <arvidjaar@gmail.com>wrote:

> I started to clean --pubkey in docs, hit grub-mkimage reference, hit
> "grub-install is just a shell script" ... it really needs cleanup.


I think the grub-mkimage reference can be dropped now that the native-code
grub-install is in place and supports --pubkey itself.  Sorry, at the time
those were written it was hard not to reveal some internals.  Thanks for
taking the initiative to clean them up.

-Jon



> Is
> grub-install terse description intentional? If not, I'm going to
> actually document all utilities and all options not defined as hidden.
> We probably need to mention common options between various utilities
> as well.
>
> Or should some tools be skipped? I'm fine to document them in
> grub-devel though, but I'd like to have them documented /somewhere/.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--485b397dd431eab05504ec17701a
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On T=
ue, Nov 26, 2013 at 8:40 AM, Andrey Borzenkov <span dir=3D"ltr">&lt;<a href=
=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&g=
t;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">I started to clean --pubkey in docs, hit gru=
b-mkimage reference, hit<br>
&quot;grub-install is just a shell script&quot; ... it really needs cleanup=
. </blockquote><div><br></div><div>I think the grub-mkimage reference can b=
e dropped now that the native-code grub-install is in place and supports --=
pubkey itself. =A0Sorry, at the time those were written it was hard not to =
reveal some internals. =A0Thanks for taking the initiative to clean them up=
.</div>
<div><br></div><div>-Jon</div><div><br></div><div>=A0</div><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex">Is<br>
grub-install terse description intentional? If not, I&#39;m going to<br>
actually document all utilities and all options not defined as hidden.<br>
We probably need to mention common options between various utilities<br>
as well.<br>
<br>
Or should some tools be skipped? I&#39;m fine to document them in<br>
grub-devel though, but I&#39;d like to have them documented /somewhere/.<br=
>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br></div></div>

--485b397dd431eab05504ec17701a--

