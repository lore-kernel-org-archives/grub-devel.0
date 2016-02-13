Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aUah3-0003xG-Mj
	for mharc-grub-devel@gnu.org; Sat, 13 Feb 2016 08:57:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54271)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUah1-0003x5-0v
	for grub-devel@gnu.org; Sat, 13 Feb 2016 08:57:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUagz-0001WA-LM
	for grub-devel@gnu.org; Sat, 13 Feb 2016 08:56:58 -0500
Received: from mail-wm0-x234.google.com ([2a00:1450:400c:c09::234]:35377)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUagz-0001Vu-AV
	for grub-devel@gnu.org; Sat, 13 Feb 2016 08:56:57 -0500
Received: by mail-wm0-x234.google.com with SMTP id c200so56239925wme.0
	for <grub-devel@gnu.org>; Sat, 13 Feb 2016 05:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc:content-type;
	bh=WPmktQVTyPwEzZdsMbq7vG1LuTDtm4KEZtlA6KYsbWM=;
	b=fNlAhAPo35jnsG51TSfRrsbfwFbYvKeaHhuRLCKlkUHG8hynbrLaj7FQIYZwR9PGLn
	jRZjplaCT/ndfOeGtCSJ+UavJLEXoodjoo+gwzbA63WX5/hGPDCUoFcuGROWc2zZKBEf
	N7RWwCoTia/wPaf6Ov67rQAulOw0xYtAKuTywfCXX8MgSEtC7fvHtgfZip9wO/FHOr2y
	+7Fs821ohJ5Yka47bJtt//u1lZtos/gGLdyT4XKaD/pSmm75fOddbu0x38XES4BiNcmu
	cXjtZhQaXBSa72HLrs/KWoUlZKNBndRpYtdJTJOul7JyWUHUspK42ra2Ia3zknEj4A9P
	nJtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc:content-type;
	bh=WPmktQVTyPwEzZdsMbq7vG1LuTDtm4KEZtlA6KYsbWM=;
	b=ZkCQXmWPlVye4+W80JmTzmNYYAih8LTwKZET1fb1fBaLho4mDQM+Ujyu+3h0Nfd07k
	Op2zVdQXiw/AS1kt2bAJwmAkMVXoEKffo307jlRv+n4ledqINqCXQ5dNiNKcqghcRlsw
	VXYAgGcGT8nLkifIMuxioElp4/llDg87gx6snW/U87x50fynaOkI5Xx16N/jVdWnxb1z
	MgiOymgQCUCdm7n7Mm+knNigSJ9fJURppaHs4dd5gUy9P/7MBdT5dVdfC+/EYc88/Jal
	v6t1VJNW9z9pn2NdT2dPHggE7SyDIY4QRlhsn7vl98U+Pn0pAAyvcPmfqd0wr93p1T05
	badA==
X-Gm-Message-State: AG10YOQvENYHYSY2j4cSK0U74kuOdYJJ1NczFNL9Gy0kot/emC4iIjKDEz4IZn6lQdUawYipCtpSSOcYjQhgIQ==
X-Received: by 10.28.227.134 with SMTP id a128mr3406214wmh.67.1455371816093;
	Sat, 13 Feb 2016 05:56:56 -0800 (PST)
MIME-Version: 1.0
References: <1455312923-166743-1-git-send-email-eric.snowberg@oracle.com>
	<56BEBF61.8040205@gmail.com>
In-Reply-To: <56BEBF61.8040205@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 13 Feb 2016 13:56:44 +0000
Message-ID: <CAEaD8JOj9nMqjCemzQngnw8BpPxGkG+yfEN_1yRjrhu4Q8kO0A@mail.gmail.com>
Subject: Re: [PATCH] sparc64: OBP available region contains grub. Start at
	grub_phys_end
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001a114b1cd01ed62a052ba72889
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::234
Cc: Eric Snowberg <eric.snowberg@oracle.com>, daniel.kiper@oracle.com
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
X-List-Received-Date: Sat, 13 Feb 2016 13:57:00 -0000

--001a114b1cd01ed62a052ba72889
Content-Type: multipart/alternative; boundary=001a114b1cd01ed624052ba72887

--001a114b1cd01ed624052ba72887
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le sam. 13 f=C3=A9vr. 2016 06:30, Andrei Borzenkov <arvidjaar@gmail.com> a
=C3=A9crit :

> 13.02.2016 00:35, Eric Snowberg =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > OBP available region contains grub. Start at grub_phys_end.
> >
> > This prevents a problem where grub was being overwritten since
> > grub_phys_start does not start at a zero offset within the memory
> > map.
> >
> > Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> > ---
> >  grub-core/loader/sparc64/ieee1275/linux.c |   16 ++++++++--------
> >  1 files changed, 8 insertions(+), 8 deletions(-)
> >
> > diff --git a/grub-core/loader/sparc64/ieee1275/linux.c
> b/grub-core/loader/sparc64/ieee1275/linux.c
> > index d44d7a1..67ef048 100644
> > --- a/grub-core/loader/sparc64/ieee1275/linux.c
> > +++ b/grub-core/loader/sparc64/ieee1275/linux.c
> > @@ -203,20 +203,20 @@ alloc_phys_choose (grub_uint64_t addr,
> grub_uint64_t len,
> >    if (addr + ctx->size >=3D end)
> >      return 0;
> >
> > -  if (addr >=3D grub_phys_start && addr < grub_phys_end)
> > -    {
> > -      addr =3D ALIGN_UP (grub_phys_end, FOUR_MB);
> > -      if (addr + ctx->size >=3D end)
> > -     return 0;
> > -    }
> > -  if ((addr + ctx->size) >=3D grub_phys_start
> > -      && (addr + ctx->size) < grub_phys_end)
> > +  /* OBP available region contains grub. Start at grub_phys_end. */
> > +  /* grub_phys_start does not start at the beginning of the memory
> region */
> > +  if ((grub_phys_start >=3D addr && grub_phys_end < end) ||
> > +      (addr > grub_phys_start && addr < grub_phys_end))
>
> What about
>
> a) overlapping regions?
>
> addr < grub_phys_start < end < grub_phys_end
>
> Good catch. Condition should have been
grub_phys_start >=3D addr && grub_phys_start < end) || (addr >
grub_phys_start && addr < grub_phys_end))
My pattern matching algorithm failed and I thought it was standard check
for segment intersection but it wasn't. I'll fix this


>
> b) is is possible for requested region to fit before grub?
>
There is only 16KiB of memory before GRUB but thinking about it again, it's
16 KiB of virtual memory, not physical. What about attached patch?

>
>
> addr < end < grub_phys_start
>
> >      {
> >        addr =3D ALIGN_UP (grub_phys_end, FOUR_MB);
> >        if (addr + ctx->size >=3D end)
> >       return 0;
> >      }
> >
> > +  grub_dprintf("loader",
> > +    "addr =3D 0x%lx grub_phys_start =3D 0x%lx grub_phys_end =3D 0x%lx\=
n",
> > +    addr, grub_phys_start, grub_phys_end);
> > +
> >    if (loaded)
> >      {
> >        grub_addr_t linux_end =3D ALIGN_UP (linux_paddr + linux_size,
> FOUR_MB);
> >
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114b1cd01ed624052ba72887
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0sam. 13 f=C3=A9=
vr. 2016 06:30,=C2=A0Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail=
.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid=
;padding-left:1ex">13.02.2016 00:35, Eric Snowberg =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:<br>
&gt; OBP available region contains grub. Start at grub_phys_end.<br>
&gt;<br>
&gt; This prevents a problem where grub was being overwritten since<br>
&gt; grub_phys_start does not start at a zero offset within the memory<br>
&gt; map.<br>
&gt;<br>
&gt; Signed-off-by: Eric Snowberg &lt;<a href=3D"mailto:eric.snowberg@oracl=
e.com" target=3D"_blank">eric.snowberg@oracle.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/loader/sparc64/ieee1275/linux.c |=C2=A0 =C2=A016 +++++=
+++--------<br>
&gt;=C2=A0 1 files changed, 8 insertions(+), 8 deletions(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/loader/sparc64/ieee1275/linux.c b/grub-core/loa=
der/sparc64/ieee1275/linux.c<br>
&gt; index d44d7a1..67ef048 100644<br>
&gt; --- a/grub-core/loader/sparc64/ieee1275/linux.c<br>
&gt; +++ b/grub-core/loader/sparc64/ieee1275/linux.c<br>
&gt; @@ -203,20 +203,20 @@ alloc_phys_choose (grub_uint64_t addr, grub_uint=
64_t len,<br>
&gt;=C2=A0 =C2=A0 if (addr + ctx-&gt;size &gt;=3D end)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 return 0;<br>
&gt;<br>
&gt; -=C2=A0 if (addr &gt;=3D grub_phys_start &amp;&amp; addr &lt; grub_phy=
s_end)<br>
&gt; -=C2=A0 =C2=A0 {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 addr =3D ALIGN_UP (grub_phys_end, FOUR_MB);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 if (addr + ctx-&gt;size &gt;=3D end)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0return 0;<br>
&gt; -=C2=A0 =C2=A0 }<br>
&gt; -=C2=A0 if ((addr + ctx-&gt;size) &gt;=3D grub_phys_start<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 &amp;&amp; (addr + ctx-&gt;size) &lt; grub_phys_=
end)<br>
&gt; +=C2=A0 /* OBP available region contains grub. Start at grub_phys_end.=
 */<br>
&gt; +=C2=A0 /* grub_phys_start does not start at the beginning of the memo=
ry region */<br>
&gt; +=C2=A0 if ((grub_phys_start &gt;=3D addr &amp;&amp; grub_phys_end &lt=
; end) ||<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 (addr &gt; grub_phys_start &amp;&amp; addr &lt; =
grub_phys_end))<br>
<br>
What about<br>
<br>
a) overlapping regions?<br>
<br>
addr &lt; grub_phys_start &lt; end &lt; grub_phys_end<br><br></blockquote><=
/div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"></blockquote=
></div><div>Good catch. Condition should have been</div><span>grub_phys_sta=
rt &gt;=3D addr &amp;&amp; grub_phys_start &lt; end) ||=C2=A0(addr &gt; gru=
b_phys_start &amp;&amp; addr &lt; grub_phys_end))</span><div>My pattern mat=
ching algorithm failed and I thought it was standard check for segment inte=
rsection but it wasn&#39;t. I&#39;ll fix this<br><div><br><div class=3D"gma=
il_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bord=
er-left:1px #ccc solid;padding-left:1ex"><br></blockquote></div><div class=
=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex"><br>
b) is is possible for requested region to fit before grub?<br></blockquote>=
</div></div></div><div>There is only 16KiB of memory before GRUB but thinki=
ng about it again, it&#39;s 16 KiB of virtual memory, not physical. What ab=
out attached patch?</div><div><div><div class=3D"gmail_quote"><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex"><br><br>
addr &lt; end &lt; grub_phys_start<br>
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 addr =3D ALIGN_UP (grub_phys_end, FOUR_MB);=
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (addr + ctx-&gt;size &gt;=3D end)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;<br>
&gt; +=C2=A0 grub_dprintf(&quot;loader&quot;,<br>
&gt; +=C2=A0 =C2=A0 &quot;addr =3D 0x%lx grub_phys_start =3D 0x%lx grub_phy=
s_end =3D 0x%lx\n&quot;,<br>
&gt; +=C2=A0 =C2=A0 addr, grub_phys_start, grub_phys_end);<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0 if (loaded)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_addr_t linux_end =3D ALIGN_UP (linux_p=
addr + linux_size, FOUR_MB);<br>
&gt;<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div></div>

--001a114b1cd01ed624052ba72887--
--001a114b1cd01ed62a052ba72889
Content-Type: application/octet-stream; name="filetree.diff (1)"
Content-Disposition: attachment; filename="filetree.diff (1)"
Content-Transfer-Encoding: base64
Content-ID: <152daeb4ae8ebad2df91>
X-Attachment-Id: 152daeb4ae8ebad2df91

ZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvc3BhcmM2NC9pZWVlMTI3NS9saW51eC5jIGIv
Z3J1Yi1jb3JlL2xvYWRlci9zcGFyYzY0L2llZWUxMjc1L2xpbnV4LmMKaW5kZXggNjdlZjA0OC4u
OTczZTQ5ZSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9zcGFyYzY0L2llZWUxMjc1L2xp
bnV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9zcGFyYzY0L2llZWUxMjc1L2xpbnV4LmMKQEAg
LTIwNSwxMCArMjA1LDEzIEBACiAKICAgLyogT0JQIGF2YWlsYWJsZSByZWdpb24gY29udGFpbnMg
Z3J1Yi4gU3RhcnQgYXQgZ3J1Yl9waHlzX2VuZC4gKi8KICAgLyogZ3J1Yl9waHlzX3N0YXJ0IGRv
ZXMgbm90IHN0YXJ0IGF0IHRoZSBiZWdpbm5pbmcgb2YgdGhlIG1lbW9yeSByZWdpb24gKi8KLSAg
aWYgKChncnViX3BoeXNfc3RhcnQgPj0gYWRkciAmJiBncnViX3BoeXNfZW5kIDwgZW5kKSB8fAor
ICBpZiAoKGdydWJfcGh5c19zdGFydCA+PSBhZGRyICYmIGdydWJfcGh5c19zdGFydCA8IGVuZCkg
fHwKICAgICAgIChhZGRyID4gZ3J1Yl9waHlzX3N0YXJ0ICYmIGFkZHIgPCBncnViX3BoeXNfZW5k
KSkKICAgICB7Ci0gICAgICBhZGRyID0gQUxJR05fVVAgKGdydWJfcGh5c19lbmQsIEZPVVJfTUIp
OworIMKgIMKgICBpZiAoYWRkciArIGN0eC0+c2l6ZSA8PSBncnViX3BoeXNfc3RhcnQpCisgwqAg
wqAgwqAgwqBlbmQgPSBncnViX3BoeXNfc3RhcnQ7CisgwqAgwqAgIGVsc2UKKyDCoCDCoCDCoCAg
YWRkciA9IEFMSUdOX1VQIChncnViX3BoeXNfZW5kLCBGT1VSX01CKTsKICAgICAgIGlmIChhZGRy
ICsgY3R4LT5zaXplID49IGVuZCkKIAlyZXR1cm4gMDsKICAgICB9Cg==
--001a114b1cd01ed62a052ba72889--

