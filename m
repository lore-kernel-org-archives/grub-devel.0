Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cb4Sm-0002Xk-4a
	for mharc-grub-devel@gnu.org; Tue, 07 Feb 2017 07:01:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59948)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cb4Sf-0002XC-Ei
	for grub-devel@gnu.org; Tue, 07 Feb 2017 07:01:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cb4Se-0006S4-6n
	for grub-devel@gnu.org; Tue, 07 Feb 2017 07:01:29 -0500
Received: from mail-vk0-x22b.google.com ([2607:f8b0:400c:c05::22b]:34937)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cb4Se-0006S0-2b
	for grub-devel@gnu.org; Tue, 07 Feb 2017 07:01:28 -0500
Received: by mail-vk0-x22b.google.com with SMTP id x75so75901848vke.2
	for <grub-devel@gnu.org>; Tue, 07 Feb 2017 04:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=adkyMbObHO9899V3skibD0IlbcUhYiSIgPnwdkH7UpQ=;
	b=fsIkNqS7fVYAszual9DR2U6kJCnRilX2qHz2HZRhwksL3Xy+zijJjzo/15X6+XO9b3
	70NzYS+zG4l8qlIgcNDkadjDpDT9cQz40AiNMoPyN0gLpn7L2+PHoZtBpG6Lnb1+fLy2
	FbpfhuRtCjvWjZORPqEZ+xGm/4TlEj8SjsDfhael6h2IAfagy40QKNot0lq76SUTD+6B
	+J9+5QoxqwTSs8Utdjnqvyyg7Q7aRyVHJBhkWdc3XhLoNX00TpRkcGTJh8jwB+AxcUi4
	YLgo8guKh4kvQbpsLPQouTNSuQiGpWGDAcrovq0k0VLh+OYgtg0yW3VfqHT65ZD6nOcS
	FK3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=adkyMbObHO9899V3skibD0IlbcUhYiSIgPnwdkH7UpQ=;
	b=UvL+pvr/BldZPijCQZGMEBSJH8jeIzoE4EzU7XflvDHnNKEcGrrAGo26iKB+cp50Lb
	4Lb8ZBcBY1LDJAwwtm4Gtjt0iz36pWn2atPCQbIivf4cAkJPKE4zrAvicoOb5AJcj/oE
	+ohUwclpXFgFTn7/5hQYV4uxMg/TedzDky9pOSlI4DI5vpy5o/eOdnHa3oAptaxOmWA0
	zsXDGTF9rFjhA55mvYFlhRoHvcavXxSUnqToE9q17JFwWyJQH6a9tjwj7wUFgJP6qY5t
	3Cs9McJNMfzVmSc5MZXq63CtjXP4dsBlGXo8eSiGOfYzR+NMkB8CSJ+m7iEbkpnDTEzc
	Dlvg==
X-Gm-Message-State: AMke39mz9t+Fai3MKY30lK6BzKd6BhbbNXTv03jVbPprzPIkz1OAOtev8pNqqmhrq0BjpZHht1w+vQidLGoiLg==
X-Received: by 10.31.79.132 with SMTP id d126mr7030431vkb.24.1486468887005;
	Tue, 07 Feb 2017 04:01:27 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JPwUY5epqJ+=Qsmjx4C=aXJvAV2m6Ru7p1z_ndCQSpsAw@mail.gmail.com>
	<398787D1-350B-4E21-92A6-696E23259F9C@gmail.com>
In-Reply-To: <398787D1-350B-4E21-92A6-696E23259F9C@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 07 Feb 2017 12:01:16 +0000
Message-ID: <CAEaD8JO753rBd=ksw01YzGP85YnAJTZuQhJUgsaoNkDOjVfvUg@mail.gmail.com>
Subject: Re: xen: Fix parsing of XZ kernel.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114dd4ccfacefb0547ef8139
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::22b
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 07 Feb 2017 12:01:34 -0000

--001a114dd4ccfacefb0547ef8139
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, 7 Feb 2017, 12:57 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

>
>
> =D0=9E=D1=82=D0=BF=D1=80=D0=B0=D0=B2=D0=BB=D0=B5=D0=BD=D0=BE =D1=81 iPhon=
e
>
> > 7 =D1=84=D0=B5=D0=B2=D1=80. 2017 =D0=B3., =D0=B2 0:51, Vladimir 'phcode=
r' Serbinenko <
> phcoder@gmail.com> =D0=BD=D0=B0=D0=BF=D0=B8=D1=81=D0=B0=D0=BB(=D0=B0):
> >
> > In case of xz, the uncompressed size is appended to xz data which
> confuses
> > our xz decompressor. Trim it.
> >
> > Daniel, Andrei, Alexander, do you agree that this should go into 2.02?
> > ---
> >  grub-core/loader/i386/xen_file.c | 30 ++++++++++++++++++++++++------
> >  1 file changed, 24 insertions(+), 6 deletions(-)
> >
> > diff --git a/grub-core/loader/i386/xen_file.c
> b/grub-core/loader/i386/xen_file.c
> > index 37f9ad8..eabaf8f 100644
> > --- a/grub-core/loader/i386/xen_file.c
> > +++ b/grub-core/loader/i386/xen_file.c
> > @@ -26,6 +26,8 @@ grub_xen_file (grub_file_t file)
> >    grub_elf_t elf;
> >    struct linux_kernel_header lh;
> >    grub_file_t off_file;
> > +  grub_uint32_t payload_offset, payload_length;
> > +  grub_uint8_t magic[6];
> >
> >    elf =3D grub_elf_file (file, file->name);
> >    if (elf)
> > @@ -46,20 +48,36 @@ grub_xen_file (grub_file_t file)
> >        return NULL;
> >      }
> >
> > -  if (lh.payload_length < 4)
> > +  payload_length =3D lh.payload_length;
> > +  payload_offset =3D (lh.setup_sects + 1) * 512
> > +    + lh.payload_offset;
> > +
> > +  if (payload_length < sizeof (magic))
> >      {
> >        grub_error (GRUB_ERR_BAD_OS, "payload too short");
> >        return NULL;
> >      }
> >
> >    grub_dprintf ("xen", "found bzimage payload 0x%llx-0x%llx\n",
> > -             (unsigned long long) (lh.setup_sects + 1) * 512
> > -             + lh.payload_offset,
> > +             (unsigned long long) payload_offset,
> >               (unsigned long long) lh.payload_length);
> >
> > -  off_file =3D grub_file_offset_open (file, (lh.setup_sects + 1) * 512
> > -                                 + lh.payload_offset,
> > -                                 lh.payload_length);
> > +  grub_file_seek (file, payload_offset);
> > +
> > +  if (grub_file_read (file, &magic, sizeof (magic)) !=3D sizeof (magic=
))
> > +    {
> > +      if (!grub_errno)
> > +     grub_error (GRUB_ERR_BAD_OS, N_("premature end of file %s"),
> > +                 file->name);
> > +      goto fail;
> > +    }
> > +
> > +  /* Kernel suffixes xz payload with their uncompressed size.
> > +     Trim it.  */
> > +  if (grub_memcmp (magic, "\3757zXZ\0", 6) =3D=3D 0)
>
> s/6/sizeof (magic)/ and magic string should better be defined (do not we
> use it already somewhere?)

Ok for sizeof. As for define, it is defined in xz_stream.h but including it
needs pulling of posix_wrap that I'd rather avoid. I will just have a
different define.

>
> ok otherwise
>
> > +    payload_length -=3D 4;
> > +  off_file =3D grub_file_offset_open (file, payload_offset,
> > +                                 payload_length);
> >    if (!off_file)
> >      goto fail;
> >
> > --
> > 2.9.3
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114dd4ccfacefb0547ef8139
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Tue, 7 Feb 2017, 12:=
57 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gm=
ail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><br class=3D=
"gmail_msg">
<br class=3D"gmail_msg">
=D0=9E=D1=82=D0=BF=D1=80=D0=B0=D0=B2=D0=BB=D0=B5=D0=BD=D0=BE =D1=81 iPhone<=
br class=3D"gmail_msg">
<br class=3D"gmail_msg">
&gt; 7 =D1=84=D0=B5=D0=B2=D1=80. 2017 =D0=B3., =D0=B2 0:51, Vladimir &#39;p=
hcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" class=3D"gm=
ail_msg" target=3D"_blank">phcoder@gmail.com</a>&gt; =D0=BD=D0=B0=D0=BF=D0=
=B8=D1=81=D0=B0=D0=BB(=D0=B0):<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; In case of xz, the uncompressed size is appended to xz data which conf=
uses<br class=3D"gmail_msg">
&gt; our xz decompressor. Trim it.<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; Daniel, Andrei, Alexander, do you agree that this should go into 2.02?=
<br class=3D"gmail_msg">
&gt; ---<br class=3D"gmail_msg">
&gt;=C2=A0 grub-core/loader/i386/xen_file.c | 30 ++++++++++++++++++++++++--=
----<br class=3D"gmail_msg">
&gt;=C2=A0 1 file changed, 24 insertions(+), 6 deletions(-)<br class=3D"gma=
il_msg">
&gt;<br class=3D"gmail_msg">
&gt; diff --git a/grub-core/loader/i386/xen_file.c b/grub-core/loader/i386/=
xen_file.c<br class=3D"gmail_msg">
&gt; index 37f9ad8..eabaf8f 100644<br class=3D"gmail_msg">
&gt; --- a/grub-core/loader/i386/xen_file.c<br class=3D"gmail_msg">
&gt; +++ b/grub-core/loader/i386/xen_file.c<br class=3D"gmail_msg">
&gt; @@ -26,6 +26,8 @@ grub_xen_file (grub_file_t file)<br class=3D"gmail_m=
sg">
&gt;=C2=A0 =C2=A0 grub_elf_t elf;<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 struct linux_kernel_header lh;<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 grub_file_t off_file;<br class=3D"gmail_msg">
&gt; +=C2=A0 grub_uint32_t payload_offset, payload_length;<br class=3D"gmai=
l_msg">
&gt; +=C2=A0 grub_uint8_t magic[6];<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 elf =3D grub_elf_file (file, file-&gt;name);<br class=3D"=
gmail_msg">
&gt;=C2=A0 =C2=A0 if (elf)<br class=3D"gmail_msg">
&gt; @@ -46,20 +48,36 @@ grub_xen_file (grub_file_t file)<br class=3D"gmail=
_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 return NULL;<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 }<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; -=C2=A0 if (lh.payload_length &lt; 4)<br class=3D"gmail_msg">
&gt; +=C2=A0 payload_length =3D lh.payload_length;<br class=3D"gmail_msg">
&gt; +=C2=A0 payload_offset =3D (lh.setup_sects + 1) * 512<br class=3D"gmai=
l_msg">
&gt; +=C2=A0 =C2=A0 + lh.payload_offset;<br class=3D"gmail_msg">
&gt; +<br class=3D"gmail_msg">
&gt; +=C2=A0 if (payload_length &lt; sizeof (magic))<br class=3D"gmail_msg"=
>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_BAD_OS, &quot;payload =
too short&quot;);<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 return NULL;<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 }<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 grub_dprintf (&quot;xen&quot;, &quot;found bzimage payloa=
d 0x%llx-0x%llx\n&quot;,<br class=3D"gmail_msg">
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(unsigned long long) =
(lh.setup_sects + 1) * 512<br class=3D"gmail_msg">
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ lh.payload_offset,<=
br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(unsigned long long) =
payload_offset,<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(unsigned long l=
ong) lh.payload_length);<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; -=C2=A0 off_file =3D grub_file_offset_open (file, (lh.setup_sects + 1)=
 * 512<br class=3D"gmail_msg">
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ lh.payload_offset,<br cl=
ass=3D"gmail_msg">
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0lh.payload_length);<br cla=
ss=3D"gmail_msg">
&gt; +=C2=A0 grub_file_seek (file, payload_offset);<br class=3D"gmail_msg">
&gt; +<br class=3D"gmail_msg">
&gt; +=C2=A0 if (grub_file_read (file, &amp;magic, sizeof (magic)) !=3D siz=
eof (magic))<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 {<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 if (!grub_errno)<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_OS, N_(&quot;premature e=
nd of file %s&quot;),<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file-&g=
t;name);<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 goto fail;<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 }<br class=3D"gmail_msg">
&gt; +<br class=3D"gmail_msg">
&gt; +=C2=A0 /* Kernel suffixes xz payload with their uncompressed size.<br=
 class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0Trim it.=C2=A0 */<br class=3D"gmail_msg">
&gt; +=C2=A0 if (grub_memcmp (magic, &quot;\3757zXZ\0&quot;, 6) =3D=3D 0)<b=
r class=3D"gmail_msg">
<br class=3D"gmail_msg">
s/6/sizeof (magic)/ and magic string should better be defined (do not we us=
e it already somewhere?)</blockquote></div><div>Ok for sizeof. As for defin=
e, it is defined in xz_stream.h but including it needs pulling of posix_wra=
p that I&#39;d rather avoid. I will just have a different define.</div><div=
 class=3D"gmail_quote"></div><div class=3D"gmail_quote"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
<br class=3D"gmail_msg">
ok otherwise<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 payload_length -=3D 4;<br class=3D"gmail_msg">
&gt; +=C2=A0 off_file =3D grub_file_offset_open (file, payload_offset,<br c=
lass=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0payload_length);<br class=
=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 if (!off_file)<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 goto fail;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; --<br class=3D"gmail_msg">
&gt; 2.9.3<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; _______________________________________________<br class=3D"gmail_msg"=
>
&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_b=
lank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mail=
man/listinfo/grub-devel</a><br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a114dd4ccfacefb0547ef8139--

