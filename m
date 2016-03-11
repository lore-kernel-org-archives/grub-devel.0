Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aeHGv-0004JV-Pu
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 02:14:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58692)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeHGt-0004JO-Rf
	for grub-devel@gnu.org; Fri, 11 Mar 2016 02:14:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeHGs-0003ti-Bi
	for grub-devel@gnu.org; Fri, 11 Mar 2016 02:14:03 -0500
Received: from mail-wm0-x234.google.com ([2a00:1450:400c:c09::234]:37222)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeHGs-0003te-1U
	for grub-devel@gnu.org; Fri, 11 Mar 2016 02:14:02 -0500
Received: by mail-wm0-x234.google.com with SMTP id p65so5509806wmp.0
	for <grub-devel@gnu.org>; Thu, 10 Mar 2016 23:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=3tDMhAVwdQAurXqv/eFYCw5C7uGxkYsWCwwJC+bVW+Q=;
	b=aZGqnY2a4dfMTzTqeJnLzeH9jLoOm5FO3bpWrObUNBOgglLF+9G4Nt4+1kyfdmzw32
	m93VJZpNXW2QeMvtZGbDHNTn6Spow0F/ka7MV/HX1lVN+xs47e7me1FF/uW+PaoItcq5
	hN1ERaxeMzeZ+6D13/o5hB2Z7suL7if+XUIOy7U0zzueq4TEsp9AA5w6bEXRgJKg8YuT
	ckgmrSv/igHyRF9LdexsAbJ3JyJv2UuoL4xqmTThgYe3R1LQHpWBmtKjg7DuklN5hKd+
	l1JCBrVA1oK68eEiwIPVS6C1PmhVISFgvkGAjdjcQTwZbZfopT4iz8m+UG5q4Q73HTel
	qbfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=3tDMhAVwdQAurXqv/eFYCw5C7uGxkYsWCwwJC+bVW+Q=;
	b=I7SBF5mGvRfFVmVLz6qMcM6WdhDPjMMN679amVsv2738FoxukavXc6Nh5v98yHH72/
	mOZgFs8rECOosUbYfeG4fucAfplzN2mTYiaCPpGFIWY8X9sKcZDeErho8Pp7X1kp1Dc8
	fmUTqWnbh0oQy72LTYxyIBaevKA8EWMp+r5EP9guBGQ/PnktNRII6I3cI1Ku2ner+Lkr
	nl7eQK6lii+uHOvtR3VXzSLqle74bd4plzU/kMoBHOxHjUZQWYYG9J7pNakslcXERs2S
	O2ozNnOREFFmOvISltKZ+K5KsOsS6ffLzK1L6Aq9mftYH97LxlRdcXlwAG2LYUfQBERS
	B7tw==
X-Gm-Message-State: AD7BkJKQr7Yd2KujDMyIRhOb0RI0HwaYwvdThsT7c8Bt/HJ+pspDGYflyvepr9OkmD7OCHoXRTcLSKDNGt17NQ==
X-Received: by 10.28.46.82 with SMTP id u79mr1118399wmu.67.1457680441456; Thu,
	10 Mar 2016 23:14:01 -0800 (PST)
MIME-Version: 1.0
References: <20160303073328.GA32595@leap-t5810.suse>
	<56D87FB7.8070108@gmail.com>
In-Reply-To: <56D87FB7.8070108@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 11 Mar 2016 07:13:51 +0000
Message-ID: <CAEaD8JPCns1YETXmsDEawt+ZxOWSRGz3TKOvb9vRKio+TRAXjA@mail.gmail.com>
Subject: Re: [PATCH] fix attempt to seek outside of the file error when
	parsing xen ELF notes
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11424060e8be2a052dc0ac9e
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::234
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
X-List-Received-Date: Fri, 11 Mar 2016 07:14:04 -0000

--001a11424060e8be2a052dc0ac9e
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le jeu. 3 mars 2016 19:17, Andrei Borzenkov <arvidjaar@gmail.com> a =C3=A9c=
rit :

> 03.03.2016 10:33, Michael Chang =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > The kernel bzImage payload length appears to be incorrectly minus by 4
> when
> > trying to grub_file_offset_open for the uncompressed vmlinux image. If
> gzip
> > used as compressor it will lead to the file->size read from offset of
> crc32
> > instead of the uncompressed image size.
> >
> > [1]
> > http://www.onicos.com/staff/iz/formats/gzip.html
> > ---
> >  grub-core/loader/i386/xen_file.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/grub-core/loader/i386/xen_file.c
> b/grub-core/loader/i386/xen_file.c
> > index 5836218..37f9ad8 100644
> > --- a/grub-core/loader/i386/xen_file.c
> > +++ b/grub-core/loader/i386/xen_file.c
> > @@ -55,11 +55,11 @@ grub_xen_file (grub_file_t file)
> >    grub_dprintf ("xen", "found bzimage payload 0x%llx-0x%llx\n",
> >               (unsigned long long) (lh.setup_sects + 1) * 512
> >               + lh.payload_offset,
> > -             (unsigned long long) lh.payload_length - 4);
> > +             (unsigned long long) lh.payload_length);
> >
> >    off_file =3D grub_file_offset_open (file, (lh.setup_sects + 1) * 512
> >                                   + lh.payload_offset,
> > -                                 lh.payload_length - 4);
> > +                                 lh.payload_length);
> >    if (!off_file)
> >      goto fail;
> >
> >
> Looks strange indeed. I wonder what was original intention, code looked
> this way from the very beginning. May be it is required with some other
> format?
>
I don't remember and I haven't kept the image I originally used for this.
So I can't check if this doesn't break anything. But it looks like it fixes
stuff, so I'm going to commit it

>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11424060e8be2a052dc0ac9e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le jeu. 3 mars 2016 19:=
17, Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@g=
mail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
">03.03.2016 10:33, Michael Chang =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; The kernel bzImage payload length appears to be incorrectly minus by 4=
 when<br>
&gt; trying to grub_file_offset_open for the uncompressed vmlinux image. If=
 gzip<br>
&gt; used as compressor it will lead to the file-&gt;size read from offset =
of crc32<br>
&gt; instead of the uncompressed image size.<br>
&gt;<br>
&gt; [1]<br>
&gt; <a href=3D"http://www.onicos.com/staff/iz/formats/gzip.html" rel=3D"no=
referrer" target=3D"_blank">http://www.onicos.com/staff/iz/formats/gzip.htm=
l</a><br>
&gt; ---<br>
&gt;=C2=A0 grub-core/loader/i386/xen_file.c | 4 ++--<br>
&gt;=C2=A0 1 file changed, 2 insertions(+), 2 deletions(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/loader/i386/xen_file.c b/grub-core/loader/i386/=
xen_file.c<br>
&gt; index 5836218..37f9ad8 100644<br>
&gt; --- a/grub-core/loader/i386/xen_file.c<br>
&gt; +++ b/grub-core/loader/i386/xen_file.c<br>
&gt; @@ -55,11 +55,11 @@ grub_xen_file (grub_file_t file)<br>
&gt;=C2=A0 =C2=A0 grub_dprintf (&quot;xen&quot;, &quot;found bzimage payloa=
d 0x%llx-0x%llx\n&quot;,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(unsigned long l=
ong) (lh.setup_sects + 1) * 512<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ lh.payload_off=
set,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(unsigned long long) =
lh.payload_length - 4);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(unsigned long long) =
lh.payload_length);<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 off_file =3D grub_file_offset_open (file, (lh.setup_sects=
 + 1) * 512<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ lh.payload_offset,=
<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0lh.payload_length - 4);<br=
>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0lh.payload_length);<br>
&gt;=C2=A0 =C2=A0 if (!off_file)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
&gt;<br>
&gt;<br>
Looks strange indeed. I wonder what was original intention, code looked<br>
this way from the very beginning. May be it is required with some other<br>
format?<br></blockquote></div><div>I don&#39;t remember and I haven&#39;t k=
ept the image I originally used for this. So I can&#39;t check if this does=
n&#39;t break anything. But it looks like it fixes stuff, so I&#39;m going =
to commit it</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quo=
te" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"=
>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a11424060e8be2a052dc0ac9e--

