Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UcHmu-0003Np-Ir
	for mharc-grub-devel@gnu.org; Tue, 14 May 2013 12:09:16 -0400
Received: from eggs.gnu.org ([208.118.235.92]:35367)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UcHmr-0003MQ-HJ
	for grub-devel@gnu.org; Tue, 14 May 2013 12:09:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UcHmm-00012L-Lm
	for grub-devel@gnu.org; Tue, 14 May 2013 12:09:13 -0400
Received: from mail-ee0-f48.google.com ([74.125.83.48]:46306)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UcHmm-00012H-CW
	for grub-devel@gnu.org; Tue, 14 May 2013 12:09:08 -0400
Received: by mail-ee0-f48.google.com with SMTP id b47so439234eek.7
	for <grub-devel@gnu.org>; Tue, 14 May 2013 09:09:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=orXN8HUhwWk1C3ohJlmqURE58nnus2u/McMZm2k9CqQ=;
	b=yiUhRm3AcbAyauQVJUqDIOcGF5zrhkcCsiBhxPeEtrC6xSF67D8DZT1tGGkRnXNH6O
	jX9mqFfW15Q8XJ54ZUXTeKMPu9EY0OqYfeM8paHoiBBsmyr98EfG8VWLxZRLem9m2jTJ
	EuunLhUECGpBBfrk6T66YFH9RaZJHWVINutG34AfFnNyjMOB77GjXCkwUFikUQymtIMp
	vZmMrhH+tpuhDo3VcTmT1wxF44RYTGJmlHMi00THq9FbQprAMSoQDa0zam7DQcYmSkXV
	5S/iRtNRTpqeB2E2RHgeDmp392NkQBPA/dKnSrQgnzxcqBI9fs7Ar4InBPMgEweBRdpO
	UHTw==
MIME-Version: 1.0
X-Received: by 10.15.93.193 with SMTP id w41mr82193012eez.22.1368547747582;
	Tue, 14 May 2013 09:09:07 -0700 (PDT)
Received: by 10.223.4.155 with HTTP; Tue, 14 May 2013 09:09:07 -0700 (PDT)
Received: by 10.223.4.155 with HTTP; Tue, 14 May 2013 09:09:07 -0700 (PDT)
In-Reply-To: <20130514130231.GC27079@frosties>
References: <20130513153729.GL28516@rocoto.smurfnet.nu>
	<20130514130231.GC27079@frosties>
Date: Tue, 14 May 2013 18:09:07 +0200
Message-ID: <CAEaD8JN9EMWjkNowpdpnnS+UfvahWLTQyOCQRj2gkRyM8K41_Q@mail.gmail.com>
Subject: Re: [PATCH] ARM U-Boot BSS zeroing
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e0168144a5aba3604dcafda1a
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.83.48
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
X-List-Received-Date: Tue, 14 May 2013 16:09:15 -0000

--089e0168144a5aba3604dcafda1a
Content-Type: text/plain; charset=ISO-8859-1

On May 14, 2013 3:02 PM, "Goswin von Brederlow" <goswin-v-b@web.de> wrote:
>
> On Mon, May 13, 2013 at 03:37:32PM +0000, Leif Lindholm wrote:
> > The import into the collaborative branch discarded the call to
> > get_real_bss_start before starting the BSS zeroing operation.
> >
> > While get_real_bss_start might have been a bit of an ugly hack,
> > simply discarding it means that we now end up doing unaligned
> > STR operations, and any platform with MMU disabled fails to boot.
> >
> > The attached patch prepends a bytewise zeroing loop until
> > word-aligned, and then continue as before.
> >
> > /
> >     Leif
>
> > === modified file 'grub-core/kern/arm/uboot/startup.S'
> > --- grub-core/kern/arm/uboot/startup.S        2013-05-03 13:07:39 +0000
> > +++ grub-core/kern/arm/uboot/startup.S        2013-05-13 14:59:43 +0000
> > @@ -100,7 +100,13 @@
> >       @ Since we _are_ the C run-time, we need to manually zero the BSS
> >       @ region before continuing
> >       ldr     r0, =EXT_C(__bss_start) @ zero from here
> > -     ldr     r1, =EXT_C(_end)                @ to here
> > +     @ If unaligned, bytewise zero until base address aligned.
> > +     mov     r1, #0
> > +1:   tst     r0, #3
> > +     beq     2f
> > +     strb    r1, [r0], #1
> > +     b       1b
> > +2:   ldr     r1, =EXT_C(_end)                @ to here
> >       mov     r2, #0
> >  1:   str     r2, [r0], #4
> >       cmp     r0, r1
>
> What if I have a 1 byte BSS aligned at 1 byte? You would zero 3 bytes
> and overshoot _end and then what happens after the cmp in the last line?
>
Abaolutely irrelevant. our BSS isn't that small

> MfG
>         Goswin
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--089e0168144a5aba3604dcafda1a
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p><br>
On May 14, 2013 3:02 PM, &quot;Goswin von Brederlow&quot; &lt;<a href=3D"ma=
ilto:goswin-v-b@web.de">goswin-v-b@web.de</a>&gt; wrote:<br>
&gt;<br>
&gt; On Mon, May 13, 2013 at 03:37:32PM +0000, Leif Lindholm wrote:<br>
&gt; &gt; The import into the collaborative branch discarded the call to<br=
>
&gt; &gt; get_real_bss_start before starting the BSS zeroing operation.<br>
&gt; &gt;<br>
&gt; &gt; While get_real_bss_start might have been a bit of an ugly hack,<b=
r>
&gt; &gt; simply discarding it means that we now end up doing unaligned<br>
&gt; &gt; STR operations, and any platform with MMU disabled fails to boot.=
<br>
&gt; &gt;<br>
&gt; &gt; The attached patch prepends a bytewise zeroing loop until<br>
&gt; &gt; word-aligned, and then continue as before.<br>
&gt; &gt;<br>
&gt; &gt; /<br>
&gt; &gt; =A0 =A0 Leif<br>
&gt;<br>
&gt; &gt; =3D=3D=3D modified file &#39;grub-core/kern/arm/uboot/startup.S&#=
39;<br>
&gt; &gt; --- grub-core/kern/arm/uboot/startup.S =A0 =A0 =A0 =A02013-05-03 =
13:07:39 +0000<br>
&gt; &gt; +++ grub-core/kern/arm/uboot/startup.S =A0 =A0 =A0 =A02013-05-13 =
14:59:43 +0000<br>
&gt; &gt; @@ -100,7 +100,13 @@<br>
&gt; &gt; =A0 =A0 =A0 @ Since we _are_ the C run-time, we need to manually =
zero the BSS<br>
&gt; &gt; =A0 =A0 =A0 @ region before continuing<br>
&gt; &gt; =A0 =A0 =A0 ldr =A0 =A0 r0, =3DEXT_C(__bss_start) @ zero from her=
e<br>
&gt; &gt; - =A0 =A0 ldr =A0 =A0 r1, =3DEXT_C(_end) =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0@ to here<br>
&gt; &gt; + =A0 =A0 @ If unaligned, bytewise zero until base address aligne=
d.<br>
&gt; &gt; + =A0 =A0 mov =A0 =A0 r1, #0<br>
&gt; &gt; +1: =A0 tst =A0 =A0 r0, #3<br>
&gt; &gt; + =A0 =A0 beq =A0 =A0 2f<br>
&gt; &gt; + =A0 =A0 strb =A0 =A0r1, [r0], #1<br>
&gt; &gt; + =A0 =A0 b =A0 =A0 =A0 1b<br>
&gt; &gt; +2: =A0 ldr =A0 =A0 r1, =3DEXT_C(_end) =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0@ to here<br>
&gt; &gt; =A0 =A0 =A0 mov =A0 =A0 r2, #0<br>
&gt; &gt; =A01: =A0 str =A0 =A0 r2, [r0], #4<br>
&gt; &gt; =A0 =A0 =A0 cmp =A0 =A0 r0, r1<br>
&gt;<br>
&gt; What if I have a 1 byte BSS aligned at 1 byte? You would zero 3 bytes<=
br>
&gt; and overshoot _end and then what happens after the cmp in the last lin=
e?<br>
&gt;<br>
Abaolutely irrelevant. our BSS isn&#39;t that small</p>
<p>&gt; MfG<br>
&gt; =A0 =A0 =A0 =A0 Goswin<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--089e0168144a5aba3604dcafda1a--

