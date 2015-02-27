Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YRKFe-0002ja-6U
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2015 07:42:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47247)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YRKFb-0002gp-Nt
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:42:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YRKFa-00049H-AB
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:42:39 -0500
Received: from mail-we0-x22c.google.com ([2a00:1450:400c:c03::22c]:40499)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YRKFZ-00049C-W9
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:42:38 -0500
Received: by wesx3 with SMTP id x3so20137510wes.7
	for <grub-devel@gnu.org>; Fri, 27 Feb 2015 04:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=EyQ1zSa6FupFfYFXx7BNa4IlDgmIv9ScIOpLo+5SYM8=;
	b=HzyysKSiFunqwT6psq6u05FESCKINyURIWWC8BKX8Odp/Gc+yLnj1cbsXg409zerlU
	O4PfOF4Lr+furQcsq3F11ZVJlOn82vdZRfZ6B0udpYJnihTtr8kt9D4vQ8nq4llJ8WU+
	FuhyoNHJzmVO+10sB6Egu8YY2oqa838/3s8K+ZSZzkGT91/zEq/S6AshFhOm4ZdmVwYh
	HM4dCbcEQoyh2+PPzDwVA1CUr6ODC0eS1EqSUWRqqu/oB5sOddEZLrY8u+4qKd7tRMJJ
	rTkgbNs/oPsADWpjaea91Fxcj0hnVVtTbaBRyb274afpK6P/9I4PCneNzkZiGtWvGK2X
	7hww==
MIME-Version: 1.0
X-Received: by 10.180.211.101 with SMTP id nb5mr5831576wic.37.1425040957208;
	Fri, 27 Feb 2015 04:42:37 -0800 (PST)
Received: by 10.27.175.86 with HTTP; Fri, 27 Feb 2015 04:42:37 -0800 (PST)
Received: by 10.27.175.86 with HTTP; Fri, 27 Feb 2015 04:42:37 -0800 (PST)
In-Reply-To: <CAG1y0sdA=RaExBi4TqzXjm5VcEmbfm7AjNLA48NngvY3nUQjSQ@mail.gmail.com>
References: <CAG1y0sfR63XLP5dxoZjiBxFLEnoqv+-6HKAh-0G40TF21=y_qA@mail.gmail.com>
	<54F05B72.3060503@gmail.com>
	<CAA91j0WpL3WUvu3gfiu=qZYrn3v08Mk=VvvMY1A9K3nS0FqMEA@mail.gmail.com>
	<54F062D0.6060007@gmail.com>
	<CAG1y0sdA=RaExBi4TqzXjm5VcEmbfm7AjNLA48NngvY3nUQjSQ@mail.gmail.com>
Date: Fri, 27 Feb 2015 13:42:37 +0100
Message-ID: <CAEaD8JNugSyR1MX0y6Jbp3M6japu_wbJuz2ktvW6BKChU12GEg@mail.gmail.com>
Subject: Re: [PATCH] grub-extras/lua: add fs label to grub.enum_device
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c37cc60b7e8605101134cd
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22c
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
X-List-Received-Date: Fri, 27 Feb 2015 12:42:41 -0000

--001a11c37cc60b7e8605101134cd
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 2015-02-27 13:40, "Fajar A. Nugraha" <list@fajar.net> a =C3=A9crit :
>
> On Fri, Feb 27, 2015 at 7:28 PM, Vladimir '=CF=86-coder/phcoder' Serbinen=
ko
> <phcoder@gmail.com> wrote:
> > On 27.02.2015 13:06, Andrei Borzenkov wrote:
> >>
> >> On Fri, Feb 27, 2015 at 2:56 PM, Vladimir '=CF=86-coder/phcoder' Serbi=
nenko
> >> <phcoder@gmail.com> wrote:
> >>>
> >>> On 27.02.2015 12:47, Fajar A. Nugraha wrote:
> >>>>
> >>>>
> >>>> +  lua_pushstring (state, label);
> >>>
> >>>
> >>> What happens if label is NULL?
> >>>
> >>
> >> In all cases if grub could mount filesystem it returns strdup(label).
> >> Is it possible that mount fails without setting grub_errno? If yes, it
> >> is probably a bug.
> >>
> > Nope. If filesystem has no label (rather than just empty label), it wil=
l
> > have *label =3D=3D NULL and return no error which is correct. Same for
UUID. So
> > unless lua_pushstring has special handling for NULL, this code needs to
be
> > fixed.
>
>
> Doesn't
>
> if (! fs->label)
>     lua_pushnil (state);
>
> do the correct handling? Or is there something I missed, and NULL does
> not always evaluate to FALSE?
>
I was speaking of label, not fs->label
> --
> Fajar
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--001a11c37cc60b7e8605101134cd
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le 2015-02-27 13:40, &quot;Fajar A. Nugraha&quot; &lt;<a href=3D"mailto:lis=
t@fajar.net">list@fajar.net</a>&gt; a =C3=A9crit :<br>
&gt;<br>
&gt; On Fri, Feb 27, 2015 at 7:28 PM, Vladimir &#39;=CF=86-coder/phcoder&#3=
9; Serbinenko<br>
&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wro=
te:<br>
&gt; &gt; On 27.02.2015 13:06, Andrei Borzenkov wrote:<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; On Fri, Feb 27, 2015 at 2:56 PM, Vladimir &#39;=CF=86-coder/p=
hcoder&#39; Serbinenko<br>
&gt; &gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a=
>&gt; wrote:<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; On 27.02.2015 12:47, Fajar A. Nugraha wrote:<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 lua_pushstring (state, label);<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; What happens if label is NULL?<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; In all cases if grub could mount filesystem it returns strdup=
(label).<br>
&gt; &gt;&gt; Is it possible that mount fails without setting grub_errno? I=
f yes, it<br>
&gt; &gt;&gt; is probably a bug.<br>
&gt; &gt;&gt;<br>
&gt; &gt; Nope. If filesystem has no label (rather than just empty label), =
it will<br>
&gt; &gt; have *label =3D=3D NULL and return no error which is correct. Sam=
e for UUID. So<br>
&gt; &gt; unless lua_pushstring has special handling for NULL, this code ne=
eds to be<br>
&gt; &gt; fixed.<br>
&gt;<br>
&gt;<br>
&gt; Doesn&#39;t<br>
&gt;<br>
&gt; if (! fs-&gt;label)<br>
&gt; =C2=A0 =C2=A0 lua_pushnil (state);<br>
&gt;<br>
&gt; do the correct handling? Or is there something I missed, and NULL does=
<br>
&gt; not always evaluate to FALSE?<br>
&gt;<br>
I was speaking of label, not fs-&gt;label<br>
&gt; --<br>
&gt; Fajar<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--001a11c37cc60b7e8605101134cd--

