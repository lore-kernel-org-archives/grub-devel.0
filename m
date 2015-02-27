Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YRKNZ-0002Km-MZ
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2015 07:50:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48265)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YRKNV-0002BP-LP
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:50:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YRKNU-0006PL-Ee
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:50:49 -0500
Received: from mail-wg0-x22a.google.com ([2a00:1450:400c:c00::22a]:39508)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YRKNU-0006PE-5g
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:50:48 -0500
Received: by wggx12 with SMTP id x12so20227992wgg.6
	for <grub-devel@gnu.org>; Fri, 27 Feb 2015 04:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=h1RHwVc5Wmxop1SnNgtwxyHsFJrN97L/WMVehRrB2Ps=;
	b=NEAWU6NAntvprKlZbpo3oqut2JJlbmXfuMZW09uPWuSfe0PXlyAS1I9kVzigXHFiUx
	JDYGhHNCDvvywoilJVid4uJAEqTFW7PkJTu8dn79CYBYTZP/0w7tMzlWg2n9GT6r8qw+
	0Dblr+42LCOf9SR3PximqbxwHYyycAQOCpnfh5QtT39S6IWCb4Nn/54X1Qj4VYavJlqh
	X2OdWGgl4rB0fujjz86wbgNg4XLTSPlFPqbn21kwYJC6DDWjnX6Q2inoVYjgG3LUxFio
	1CJCaxssFTjfNYKeQ3mYMkz4T1IuPRQMjysXzlXykxLgXv2onbCw4j+TCcwitNijc3RG
	YepA==
MIME-Version: 1.0
X-Received: by 10.194.71.175 with SMTP id w15mr26723497wju.16.1425041447422;
	Fri, 27 Feb 2015 04:50:47 -0800 (PST)
Received: by 10.27.175.86 with HTTP; Fri, 27 Feb 2015 04:50:47 -0800 (PST)
Received: by 10.27.175.86 with HTTP; Fri, 27 Feb 2015 04:50:47 -0800 (PST)
In-Reply-To: <CAG1y0sfR7B+fyJxduYVyfBvdW+Kja8U9vGboK6NcvgotghFsJw@mail.gmail.com>
References: <CAG1y0sfR63XLP5dxoZjiBxFLEnoqv+-6HKAh-0G40TF21=y_qA@mail.gmail.com>
	<54F05B72.3060503@gmail.com>
	<CAA91j0WpL3WUvu3gfiu=qZYrn3v08Mk=VvvMY1A9K3nS0FqMEA@mail.gmail.com>
	<54F062D0.6060007@gmail.com>
	<CAG1y0sdA=RaExBi4TqzXjm5VcEmbfm7AjNLA48NngvY3nUQjSQ@mail.gmail.com>
	<CAEaD8JNugSyR1MX0y6Jbp3M6japu_wbJuz2ktvW6BKChU12GEg@mail.gmail.com>
	<CAG1y0sfR7B+fyJxduYVyfBvdW+Kja8U9vGboK6NcvgotghFsJw@mail.gmail.com>
Date: Fri, 27 Feb 2015 13:50:47 +0100
Message-ID: <CAEaD8JO3C1b5CYPknKvTzpvzguMpzNkOuT1pbHyWmq2noC07Ww@mail.gmail.com>
Subject: Re: [PATCH] grub-extras/lua: add fs label to grub.enum_device
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bfcf00043934305101151a2
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22a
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
X-List-Received-Date: Fri, 27 Feb 2015 12:50:51 -0000

--047d7bfcf00043934305101151a2
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 2015-02-27 13:48, "Fajar A. Nugraha" <list@fajar.net> a =C3=A9crit :
>
> On Fri, Feb 27, 2015 at 7:42 PM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> >
> > Le 2015-02-27 13:40, "Fajar A. Nugraha" <list@fajar.net> a =C3=A9crit :
> >
> >
> >>
> >> On Fri, Feb 27, 2015 at 7:28 PM, Vladimir '=CF=86-coder/phcoder' Serbi=
nenko
> >> <phcoder@gmail.com> wrote:
> >> > On 27.02.2015 13:06, Andrei Borzenkov wrote:
> >> >>
> >> >> On Fri, Feb 27, 2015 at 2:56 PM, Vladimir '=CF=86-coder/phcoder'
Serbinenko
> >> >> <phcoder@gmail.com> wrote:
> >> >>>
> >> >>> On 27.02.2015 12:47, Fajar A. Nugraha wrote:
> >> >>>>
> >> >>>>
> >> >>>> +  lua_pushstring (state, label);
> >> >>>
> >> >>>
> >> >>> What happens if label is NULL?
> >> >>>
> >> >>
> >> >> In all cases if grub could mount filesystem it returns
strdup(label).
> >> >> Is it possible that mount fails without setting grub_errno? If yes,
it
> >> >> is probably a bug.
> >> >>
> >> > Nope. If filesystem has no label (rather than just empty label), it
will
> >> > have *label =3D=3D NULL and return no error which is correct. Same f=
or
UUID.
> >> > So
> >> > unless lua_pushstring has special handling for NULL, this code needs
to
> >> > be
> >> > fixed.
> >>
> >>
> >> Doesn't
> >>
> >> if (! fs->label)
> >>     lua_pushnil (state);
> >>
> >> do the correct handling? Or is there something I missed, and NULL does
> >> not always evaluate to FALSE?
> >>
> > I was speaking of label, not fs->label
>
>
> Ah, OK.
>
> In that case, won't fs->label be FALSE, and *label (in grub_lib.c,
> please correct me if you mean *label in other parts of grub) would
> never be defined, and  lua_pushstring(state, label) will never get
> called?
>
fs->label only checks for function availability
> --
> Fajar
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--047d7bfcf00043934305101151a2
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le 2015-02-27 13:48, &quot;Fajar A. Nugraha&quot; &lt;<a href=3D"mailto:lis=
t@fajar.net">list@fajar.net</a>&gt; a =C3=A9crit :<br>
&gt;<br>
&gt; On Fri, Feb 27, 2015 at 7:42 PM, Vladimir &#39;phcoder&#39; Serbinenko=
<br>
&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wro=
te:<br>
&gt; &gt;<br>
&gt; &gt; Le 2015-02-27 13:40, &quot;Fajar A. Nugraha&quot; &lt;<a href=3D"=
mailto:list@fajar.net">list@fajar.net</a>&gt; a =C3=A9crit :<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; On Fri, Feb 27, 2015 at 7:28 PM, Vladimir &#39;=CF=86-coder/p=
hcoder&#39; Serbinenko<br>
&gt; &gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a=
>&gt; wrote:<br>
&gt; &gt;&gt; &gt; On 27.02.2015 13:06, Andrei Borzenkov wrote:<br>
&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; On Fri, Feb 27, 2015 at 2:56 PM, Vladimir &#39;=CF=
=86-coder/phcoder&#39; Serbinenko<br>
&gt; &gt;&gt; &gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gma=
il.com</a>&gt; wrote:<br>
&gt; &gt;&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt;&gt; On 27.02.2015 12:47, Fajar A. Nugraha wrote:<br>
&gt; &gt;&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt;&gt;&gt; +=C2=A0 lua_pushstring (state, label);<br>
&gt; &gt;&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt;&gt; What happens if label is NULL?<br>
&gt; &gt;&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt;&gt; In all cases if grub could mount filesystem it retur=
ns strdup(label).<br>
&gt; &gt;&gt; &gt;&gt; Is it possible that mount fails without setting grub=
_errno? If yes, it<br>
&gt; &gt;&gt; &gt;&gt; is probably a bug.<br>
&gt; &gt;&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt; Nope. If filesystem has no label (rather than just empty=
 label), it will<br>
&gt; &gt;&gt; &gt; have *label =3D=3D NULL and return no error which is cor=
rect. Same for UUID.<br>
&gt; &gt;&gt; &gt; So<br>
&gt; &gt;&gt; &gt; unless lua_pushstring has special handling for NULL, thi=
s code needs to<br>
&gt; &gt;&gt; &gt; be<br>
&gt; &gt;&gt; &gt; fixed.<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Doesn&#39;t<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; if (! fs-&gt;label)<br>
&gt; &gt;&gt;=C2=A0 =C2=A0 =C2=A0lua_pushnil (state);<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; do the correct handling? Or is there something I missed, and =
NULL does<br>
&gt; &gt;&gt; not always evaluate to FALSE?<br>
&gt; &gt;&gt;<br>
&gt; &gt; I was speaking of label, not fs-&gt;label<br>
&gt;<br>
&gt;<br>
&gt; Ah, OK.<br>
&gt;<br>
&gt; In that case, won&#39;t fs-&gt;label be FALSE, and *label (in grub_lib=
.c,<br>
&gt; please correct me if you mean *label in other parts of grub) would<br>
&gt; never be defined, and=C2=A0 lua_pushstring(state, label) will never ge=
t<br>
&gt; called?<br>
&gt;<br>
fs-&gt;label only checks for function availability<br>
&gt; --<br>
&gt; Fajar<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--047d7bfcf00043934305101151a2--

