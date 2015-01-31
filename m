Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YHMw0-0006tX-CA
	for mharc-grub-devel@gnu.org; Fri, 30 Jan 2015 20:33:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49958)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1YHMvv-0006sz-Rr
	for grub-devel@gnu.org; Fri, 30 Jan 2015 20:33:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1YHMvu-0000Pg-HJ
	for grub-devel@gnu.org; Fri, 30 Jan 2015 20:33:11 -0500
Received: from mail-qa0-x234.google.com ([2607:f8b0:400d:c00::234]:53547)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1YHMvu-0000Pc-CD
	for grub-devel@gnu.org; Fri, 30 Jan 2015 20:33:10 -0500
Received: by mail-qa0-f52.google.com with SMTP id x12so22479421qac.11
	for <grub-devel@gnu.org>; Fri, 30 Jan 2015 17:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=UjaZuDXAqXcqmpqvJ30H3cJDHzX7wsBX4KZMKHI8S/c=;
	b=QSm9G67KW40fXFtPk55/Rsm3DS2Csk9GgZNhBD+TTbJLuptwotYp7TQISQu9PvDJK9
	ilhaH7xX5eJ9oWKvt/VURttS+yuB+vABcqtBBvaOSFe6ZNn6LcsUhV9rSp/OgmSQFaUk
	aM1m9APtHLjZmPrnO/UOz3himbEZoTMgQMTO6hsqjW0KtqI9jVOrOYlS0290zmGpvrHu
	gib47nf6qTlwWYkv0rSi7D5osmgjzy8WzaL9a98wOr1xJ5tTWw0V5qxH/5dkMRATyHsp
	P9+VSHkMfn5+Vr0P5CWUAqBVXvzppuBUt2OPkwPbPUhOAY/8RbYkUdYBxk/ZGRzxb2KM
	zmPw==
MIME-Version: 1.0
X-Received: by 10.224.2.71 with SMTP id 7mr19056976qai.94.1422667989960; Fri,
	30 Jan 2015 17:33:09 -0800 (PST)
Received: by 10.229.34.131 with HTTP; Fri, 30 Jan 2015 17:33:09 -0800 (PST)
In-Reply-To: <20150130212115.GX30245@csclub.uwaterloo.ca>
References: <1422640768-28181-1-git-send-email-daniel.kiper@oracle.com>
	<1422640768-28181-2-git-send-email-daniel.kiper@oracle.com>
	<CAKcyEGrgr=HxZfk4nCPHtfQVWtGKXGsbGboRy0qskFUeiNwH5A@mail.gmail.com>
	<20150130212115.GX30245@csclub.uwaterloo.ca>
Date: Fri, 30 Jan 2015 18:33:09 -0700
Message-ID: <CAKcyEGr_jo3xz9FOWnDu_zEF2mAp+u4Ah-F6fBtU_W03+M60FQ@mail.gmail.com>
Subject: Re: [PATCH 1/5] multiboot2: Fix information request tag size
	calculation
From: Ben Hildred <42656e@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c3e4022cced4050de8b4d9
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::234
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
X-List-Received-Date: Sat, 31 Jan 2015 01:33:14 -0000

--001a11c3e4022cced4050de8b4d9
Content-Type: text/plain; charset=UTF-8

ok, the fix is correct. This is why I always do size of typedefs. the
syntax is better.

On Fri, Jan 30, 2015 at 2:21 PM, Lennart Sorensen <
lsorense@csclub.uwaterloo.ca> wrote:

> On Fri, Jan 30, 2015 at 01:52:09PM -0700, Ben Hildred wrote:
> > Why do you want the size of a pointer instead of the size of the
> structure?
>
> Isn't *request_tag the dereferenced pointer, and hence is the size of
> the structure, where as before it was the size of a pointer?
>
> --
> Len Sorensen
>
> > On Fri, Jan 30, 2015 at 10:59 AM, Daniel Kiper <daniel.kiper@oracle.com>
> > wrote:
> >
> > > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > > ---
> > >  grub-core/loader/multiboot_mbi2.c |    2 +-
> > >  1 file changed, 1 insertion(+), 1 deletion(-)
> > >
> > > diff --git a/grub-core/loader/multiboot_mbi2.c
> > > b/grub-core/loader/multiboot_mbi2.c
> > > index 6f74aee..d7c19bc 100644
> > > --- a/grub-core/loader/multiboot_mbi2.c
> > > +++ b/grub-core/loader/multiboot_mbi2.c
> > > @@ -150,7 +150,7 @@ grub_multiboot_load (grub_file_t file, const char
> > > *filename)
> > >             = (struct multiboot_header_tag_information_request *) tag;
> > >           if (request_tag->flags & MULTIBOOT_HEADER_TAG_OPTIONAL)
> > >             break;
> > > -         for (i = 0; i < (request_tag->size - sizeof (request_tag))
> > > +         for (i = 0; i < (request_tag->size - sizeof (*request_tag))
> > >                  / sizeof (request_tag->requests[0]); i++)
> > >             switch (request_tag->requests[i])
> > >               {
> > > --
> > > 1.7.10.4
> > >
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
> > >
> >
> >
> >
> > --
> > --
> > Ben Hildred
> > Automation Support Services
> > 303 815 6721
>
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
--
Ben Hildred
Automation Support Services
303 815 6721

--001a11c3e4022cced4050de8b4d9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">ok, the fix is correct. This is why I always do size of ty=
pedefs. the syntax is better.</div><div class=3D"gmail_extra"><br><div clas=
s=3D"gmail_quote">On Fri, Jan 30, 2015 at 2:21 PM, Lennart Sorensen <span d=
ir=3D"ltr">&lt;<a href=3D"mailto:lsorense@csclub.uwaterloo.ca" target=3D"_b=
lank">lsorense@csclub.uwaterloo.ca</a>&gt;</span> wrote:<br><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex"><span class=3D"">On Fri, Jan 30, 2015 at 01:52:09PM -0700, =
Ben Hildred wrote:<br>
&gt; Why do you want the size of a pointer instead of the size of the struc=
ture?<br>
<br>
</span>Isn&#39;t *request_tag the dereferenced pointer, and hence is the si=
ze of<br>
the structure, where as before it was the size of a pointer?<br>
<span class=3D"HOEnZb"><font color=3D"#888888"><br>
--<br>
Len Sorensen<br>
</font></span><div class=3D"HOEnZb"><div class=3D"h5"><br>
&gt; On Fri, Jan 30, 2015 at 10:59 AM, Daniel Kiper &lt;<a href=3D"mailto:d=
aniel.kiper@oracle.com">daniel.kiper@oracle.com</a>&gt;<br>
&gt; wrote:<br>
&gt;<br>
&gt; &gt; Signed-off-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@or=
acle.com">daniel.kiper@oracle.com</a>&gt;<br>
&gt; &gt; ---<br>
&gt; &gt;=C2=A0 grub-core/loader/multiboot_mbi2.c |=C2=A0 =C2=A0 2 +-<br>
&gt; &gt;=C2=A0 1 file changed, 1 insertion(+), 1 deletion(-)<br>
&gt; &gt;<br>
&gt; &gt; diff --git a/grub-core/loader/multiboot_mbi2.c<br>
&gt; &gt; b/grub-core/loader/multiboot_mbi2.c<br>
&gt; &gt; index 6f74aee..d7c19bc 100644<br>
&gt; &gt; --- a/grub-core/loader/multiboot_mbi2.c<br>
&gt; &gt; +++ b/grub-core/loader/multiboot_mbi2.c<br>
&gt; &gt; @@ -150,7 +150,7 @@ grub_multiboot_load (grub_file_t file, const =
char<br>
&gt; &gt; *filename)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=3D (struct multib=
oot_header_tag_information_request *) tag;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (request_tag-&gt;flags=
 &amp; MULTIBOOT_HEADER_TAG_OPTIONAL)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt; (request_=
tag-&gt;size - sizeof (request_tag))<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt; (request_=
tag-&gt;size - sizeof (*request_tag))<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 / s=
izeof (request_tag-&gt;requests[0]); i++)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0switch (request_ta=
g-&gt;requests[i])<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; &gt; --<br>
&gt; &gt; 1.7.10.4<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" tar=
get=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt;<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; --<br>
&gt; --<br>
&gt; Ben Hildred<br>
&gt; Automation Support Services<br>
&gt; <a href=3D"tel:303%20815%206721" value=3D"+13038156721">303 815 6721</=
a><br>
<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><div><br></div>-- <br>=
<div class=3D"gmail_signature"><div>--</div><div><div>Ben Hildred</div><div=
>Automation Support Services</div></div><div>303 815 6721</div></div>
</div>

--001a11c3e4022cced4050de8b4d9--

