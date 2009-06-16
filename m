Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGWEY-0004JZ-UX
	for mharc-grub-devel@gnu.org; Tue, 16 Jun 2009 06:49:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGWEX-0004J9-Gm
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:49:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGWET-0004Ia-Tb
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:49:41 -0400
Received: from [199.232.76.173] (port=40168 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGWET-0004IW-QO
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:49:37 -0400
Received: from mail-fx0-f216.google.com ([209.85.220.216]:57324)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MGWES-0007yW-VZ
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:49:37 -0400
Received: by fxm12 with SMTP id 12so2423936fxm.42
	for <grub-devel@gnu.org>; Tue, 16 Jun 2009 03:49:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=u2APyYy6e+P5c07T2q0r3zWD78zCa4NeIXXoPN7Yi2w=;
	b=hvcnDlBXGlzSlkF4HO8L+O8zdpib7FYDf+YwlssA53cwcxTGyEKIUDsN9LHRgxX6xM
	+jV1cgLTYw1fCHv0OyjKaUbwefEI8DjV+6EPpKvOGN6ppvluv094JWoYinMA6ISIygAq
	XwVm3cHG+9bUrrtEUYL7HL6YGSZC39ym62Au4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Sac83CtlXUFVvd4GkxbXKHi5N64CS8uZGbkmAM86tLPAro/mzQ2LWuIo8RLyPkPysg
	Ib7aoIpPTG6EEHOXA7hhfmfMNX3ipoMz5TmH3RDDnsCeD81+1rzSRVz7AufPWRj5mjbt
	yqseWL7IDAOEgcUxCqgU0cgDzx1sESZAEo1Vg=
MIME-Version: 1.0
Received: by 10.204.71.65 with SMTP id g1mr2771648bkj.27.1245149375999; Tue, 
	16 Jun 2009 03:49:35 -0700 (PDT)
In-Reply-To: <1245115723.27324.34.camel@mj>
References: <d7ead6de0905300746j5a1e8c0bl1a3169dcb721d5f4@mail.gmail.com>
	<1245115723.27324.34.camel@mj>
Date: Tue, 16 Jun 2009 12:49:35 +0200
Message-ID: <d7ead6de0906160349s11d09e62pe16a5b1f644a4f76@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=00504502ddc63fae68046c74eeae
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH 6/18] define asm constant for absolute memory access
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 16 Jun 2009 10:49:41 -0000

--00504502ddc63fae68046c74eeae
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Tue, Jun 16, 2009 at 3:28 AM, Pavel Roskin <proski@gnu.org> wrote:

> On Sat, 2009-05-30 at 16:46 +0200, Vladimir 'phcoder' Serbinenko wrote:
> > +#ifdef APPLE_CC
> > +#define MSG(x) x ## _abs = ABS(x); movw $x ## _abs, %si; call message
> > +#else
> >  #define MSG(x) movw $ABS(x), %si; call message
> > +#endif
>
> I have verified that defining APPLE_CC on Fedora would produce exactly
> the same bytecode.  I don't see any reason to have preprocessor
> conditionals all over the place.  Are you trying to support as without
> variables?
>
the problem is absolute adressing. Apple's AS issues a relocation directive
for the code of type:
mov a-b, %eax
(probably because of possibility of external aliases)
which is then too complex for linker to resolve, that's why I needed to use
constants as recommended by AS warning

>
> > +#ifdef APPLE_CC
> > +       movl $(mmaphook_mmap_rel), %esi
> > +#else
> >         movw $(DS(mmaphook_mmap)), %si
> > +#endif
>
> That's not an equivalent replacement.  The argument width is different.
>
I know. Sometimes because of the quirks I had to replace some code with a
less logical alternative which should however work in the flow

>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--00504502ddc63fae68046c74eeae
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Tue, Jun 16, 2009 at 3:28 AM, Pavel R=
oskin <span dir=3D"ltr">&lt;<a href=3D"mailto:proski@gnu.org">proski@gnu.or=
g</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"borde=
r-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-le=
ft: 1ex;">
On Sat, 2009-05-30 at 16:46 +0200, Vladimir &#39;phcoder&#39; Serbinenko wr=
ote:<br>
&gt; +#ifdef APPLE_CC<br>
&gt; +#define MSG(x) x ## _abs =3D ABS(x); movw $x ## _abs, %si; call messa=
ge<br>
&gt; +#else<br>
&gt; =A0#define MSG(x) movw $ABS(x), %si; call message<br>
&gt; +#endif<br>
<br>
I have verified that defining APPLE_CC on Fedora would produce exactly<br>
the same bytecode. =A0I don&#39;t see any reason to have preprocessor<br>
conditionals all over the place. =A0Are you trying to support as without<br=
>
variables?<br>
</blockquote><div>the problem is absolute adressing. Apple&#39;s AS issues =
a relocation directive for the code of type:<br>mov a-b, %eax<br>(probably =
because of possibility of external aliases)<br>which is then too complex fo=
r linker to resolve, that&#39;s why I needed to use constants as recommende=
d by AS warning<br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
&gt; +#ifdef APPLE_CC<br>
&gt; + =A0 =A0 =A0 movl $(mmaphook_mmap_rel), %esi<br>
&gt; +#else<br>
&gt; =A0 =A0 =A0 =A0 movw $(DS(mmaphook_mmap)), %si<br>
&gt; +#endif<br>
<br>
That&#39;s not an equivalent replacement. =A0The argument width is differen=
t.<br>
</blockquote><div>I know. Sometimes because of the quirks I had to replace =
some code with a less logical alternative which should however work in the =
flow <br></div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px =
solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
--<br>
Regards,<br>
Pavel Roskin<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladimir &#3=
9;phcoder&#39; Serbinenko<br>

--00504502ddc63fae68046c74eeae--


