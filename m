Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YGseE-0001aF-4O
	for mharc-grub-devel@gnu.org; Thu, 29 Jan 2015 12:12:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48100)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1YGseA-0001Zu-RM
	for grub-devel@gnu.org; Thu, 29 Jan 2015 12:12:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1YGse8-0000fm-UM
	for grub-devel@gnu.org; Thu, 29 Jan 2015 12:12:50 -0500
Received: from mail-ie0-x22f.google.com ([2607:f8b0:4001:c03::22f]:46725)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1YGse8-0000fY-LE
	for grub-devel@gnu.org; Thu, 29 Jan 2015 12:12:48 -0500
Received: by mail-ie0-f175.google.com with SMTP id ar1so36357400iec.6
	for <grub-devel@gnu.org>; Thu, 29 Jan 2015 09:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=DPuvJyB2t1/tLllDbbkjqTeEdENqjBf4pFcG81YBdvQ=;
	b=NHP0hoVQXcDK8W9p4bXZH0HNX33JD6Xx456g5s2VZorSp8AXMcWue7OgX6goSUV6Hp
	SQDvth6dgrODVTCRKytgVwamqz6xTJ4JgDPLdS03wJCUSvWO+HPkXb3oUfXIsOAwWQoc
	TYN5zy3B2MvTqmJ5xTuBGLPDwmwkN7Tr+3ULY0p9Sm5crCP1BOZKEpCXGZ6wV4H/HRJK
	hWKjv2JXyRtYlnTVlKV9ZABKteq648Qv5YXDSZ9/r4X4dNGqMgQIVCQIk7OkN3iTcQ4h
	uZp41qYjDaI4+NnqnsHKOzVy2bZlBR21PTegjSssNxbIYB1C6v88xgOjHF8nVPE4pC8G
	2F4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=DPuvJyB2t1/tLllDbbkjqTeEdENqjBf4pFcG81YBdvQ=;
	b=ahVtt7Fzt8zBXgpUYDNouHX7a92q8SLV6PFuYy2GhROK5vOe8NTO6dHGn9FWFH2qzZ
	umMPWOnvxd4gs7p2w7EGrFYz+RRAXe26SRjkTJTw1nnE8jrEoVMNcJAqPxg5SLxFFr/t
	sa1/tgBv5dRIyA6dy9Hp3mJm4xl13KC41L76MtPpnY9KkgfUVylfqXG3cWz8KuE64ezO
	ewpxC9KW8+gHpQ0Q+q5a05BFvjGI6u1aB2iypxwh+9iNXaC8vwoooqDoXCKwDFeHMFCP
	B12XZ6wOjaFTotbUDR5xk7nz1IC6LpNbKSybUgXVN+xy8q6peNRzbZgUJTVDrqYlCfBd
	xVpg==
X-Gm-Message-State: ALoCoQleliibxAL9i5Iqk8v5z6waDBZKSZmqo+ek3z1yIhjhDHo1YEPGjGE+ORAVpIXOA9nIf3L9
MIME-Version: 1.0
X-Received: by 10.50.107.7 with SMTP id gy7mr1944410igb.49.1422551567841; Thu,
	29 Jan 2015 09:12:47 -0800 (PST)
Received: by 10.64.76.2 with HTTP; Thu, 29 Jan 2015 09:12:47 -0800 (PST)
In-Reply-To: <20150129181948.5add5d29@opensuse.site>
References: <CAA91j0X_WEXP8iN+iiizwdyijyvudw9M1E=sGm5v2V3-+Ct+0A@mail.gmail.com>
	<CADtfRCWC4-mQJPsivzu9r7xbzHkhi_3pVj=7Mc2DaUOk3MU6yw@mail.gmail.com>
	<20150129181948.5add5d29@opensuse.site>
Date: Thu, 29 Jan 2015 09:12:47 -0800
Message-ID: <CADtfRCVR25s+T6ZWnqGdY37ysxG8jGB5Y_sL+t0+sdpcN8cXZw@mail.gmail.com>
Subject: Re: test command and signature checks
From: Jonathan McCune <jonmccune@google.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=e89a8ffbae41e072c0050dcd986e
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::22f
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 29 Jan 2015 17:12:52 -0000

--e89a8ffbae41e072c0050dcd986e
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Thu, Jan 29, 2015 at 7:19 AM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> =D0=92 Thu, 29 Jan 2015 06:17:42 -0800
> Jonathan McCune <jonmccune@google.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > On Jan 29, 2015 1:19 AM, "Andrei Borzenkov" <arvidjaar@gmail.com> wrote=
:
> > >
> > > What sematic of file tests should be? I think they should just test
> > > file existence; this already happens for compressed files that checks
> > > that on-disk file size, not uncompressed. I think same should apply t=
o
> > > signature checks.
> > >
> >
> > Where the alternative is that an existence check will only succeed if a
> > file has a corresponding (and verifiable) .sig?
> >
> > I think existence-only is the right semantics because verify_detached c=
an
> > be used to achieve the signature-check in a standalone fashion.
> >
> > (I.e., the existing behavior of test and verify_detached seems correct =
to
> > me.)
> >
>
> Existing behavior is to simply open file so any filter in effect will
> be applied.
>
>
I think it's more subtle than that. I think it depends on which arguments
are provided to test. As I understand it filters are applied in
grub_file_open() (
http://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/kern/file.c), and
I think I can use -f to test the existence of an unsigned file while
check_signatures=3Denforce, without causing signature verification to fail.

Let's consider the case of a grub.cfg using 'test -f', checking for file
existence. From
http://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/commands/test.c:

if (grub_strcmp (args[*argn], "-f") =3D=3D 0)
    {
      get_fileinfo (args[*argn + 1], &ctx);
      /* FIXME: check for other types. */
      update_val (ctx.file_exists && ! ctx.file_info.dir, &ctx);
      (*argn) +=3D 2;
      return ctx.or || ctx.and;
    }

In get_fileinfo() (also test.c) I don't think grub_file_open() is called.
The final else branch calls through a filesystem-specific function pointer
that invokes a callback with entries in some directory ("/* Call HOOK with
each file under DIR.  */" from
http://git.savannah.gnu.org/cgit/grub.git/tree/include/grub/fs.h):

(fs->dir) (dev, path, find_file, ctx);

, which leads to a call to the find_file() function (also in test.c) for
each entry in the directory. The files do *not* seem to be opened.

It looks like the handler for the "-s" ("file exists and has a size greater
than zero") *does* cause the file to get opened (i.e., calls
grub_file_open(), causing filters to get applied), but I think the basic
existence check ("-f") *not* leading to a call to grub_file_open() (and
hence applying all the filters / enforcing mandatory signature checks if
check_signatures=3Denforce) is the right behavior.

I think this behavior is reasonable, because the attack surface for testing
file existence is the filesystem parsing code, as opposed to the
[potentially unsigned, and populated with some kind of evil] file whose
existence is being checked.

Please do let me know if I've misunderstood the code somehow.

-Jon





> > > May be file checks should simply disable all filters unconditionally
> > > to become more lightweight.
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--e89a8ffbae41e072c0050dcd986e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On T=
hu, Jan 29, 2015 at 7:19 AM, Andrei Borzenkov <span dir=3D"ltr">&lt;<a href=
=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&g=
t;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0px 0=
px 0px 0.8ex;border-left-width:1px;border-left-color:rgb(204,204,204);borde=
r-left-style:solid;padding-left:1ex">=D0=92 Thu, 29 Jan 2015 06:17:42 -0800=
<br>
Jonathan McCune &lt;<a href=3D"mailto:jonmccune@google.com">jonmccune@googl=
e.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<span class=3D""><br>
&gt; On Jan 29, 2015 1:19 AM, &quot;Andrei Borzenkov&quot; &lt;<a href=3D"m=
ailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br>
&gt; &gt;<br>
&gt; &gt; What sematic of file tests should be? I think they should just te=
st<br>
&gt; &gt; file existence; this already happens for compressed files that ch=
ecks<br>
&gt; &gt; that on-disk file size, not uncompressed. I think same should app=
ly to<br>
&gt; &gt; signature checks.<br>
&gt; &gt;<br>
&gt;<br>
&gt; Where the alternative is that an existence check will only succeed if =
a<br>
&gt; file has a corresponding (and verifiable) .sig?<br>
&gt;<br>
&gt; I think existence-only is the right semantics because verify_detached =
can<br>
&gt; be used to achieve the signature-check in a standalone fashion.<br>
&gt;<br>
&gt; (I.e., the existing behavior of test and verify_detached seems correct=
 to<br>
&gt; me.)<br>
&gt;<br>
<br>
</span>Existing behavior is to simply open file so any filter in effect wil=
l<br>
be applied.<br>
<div class=3D""><div class=3D"h5"><br></div></div></blockquote><div><br></d=
iv><div>I think it&#39;s more subtle than that. I think it depends on which=
 arguments are provided to test. As I understand it filters are applied in =
grub_file_open() (<a href=3D"http://git.savannah.gnu.org/cgit/grub.git/tree=
/grub-core/kern/file.c">http://git.savannah.gnu.org/cgit/grub.git/tree/grub=
-core/kern/file.c</a>), and I think I can use -f to test the existence of a=
n unsigned file while check_signatures=3Denforce, without causing signature=
 verification to fail.</div><div><br></div><div>Let&#39;s consider the case=
 of a grub.cfg using &#39;test -f&#39;, checking for file existence. From <=
a href=3D"http://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/commands=
/test.c">http://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/commands/=
test.c</a>:</div><div><br></div><div><div>if (grub_strcmp (args[*argn], &qu=
ot;-f&quot;) =3D=3D 0)</div><div><span class=3D"" style=3D"white-space:pre"=
>	</span> =C2=A0 =C2=A0{</div><div><span class=3D"" style=3D"white-space:pr=
e">	</span> =C2=A0 =C2=A0 =C2=A0get_fileinfo (args[*argn + 1], &amp;ctx);</=
div><div><span class=3D"" style=3D"white-space:pre">	</span> =C2=A0 =C2=A0 =
=C2=A0/* FIXME: check for other types. */</div><div><span class=3D"" style=
=3D"white-space:pre">	</span> =C2=A0 =C2=A0 =C2=A0update_val (ctx.file_exis=
ts &amp;&amp; ! ctx.file_info.dir, &amp;ctx);</div><div><span class=3D"" st=
yle=3D"white-space:pre">	</span> =C2=A0 =C2=A0 =C2=A0(*argn) +=3D 2;</div><=
div><span class=3D"" style=3D"white-space:pre">	</span> =C2=A0 =C2=A0 =C2=
=A0return ctx.or || ctx.and;</div><div><span class=3D"" style=3D"white-spac=
e:pre">	</span> =C2=A0 =C2=A0}</div></div><div><br></div><div>In get_filein=
fo() (also test.c) I don&#39;t think grub_file_open() is called. The final =
else branch calls through a filesystem-specific function pointer that invok=
es a callback with entries in some directory (&quot;/* Call HOOK with each =
file under DIR. =C2=A0*/&quot; from <a href=3D"http://git.savannah.gnu.org/=
cgit/grub.git/tree/include/grub/fs.h">http://git.savannah.gnu.org/cgit/grub=
.git/tree/include/grub/fs.h</a>):</div><div><br></div><div>(fs-&gt;dir) (de=
v, path, find_file, ctx);<br></div><div><br></div><div>, which leads to a c=
all to the find_file() function (also in test.c) for each entry in the dire=
ctory. The files do *not* seem to be opened.</div><div><br></div><div>It lo=
oks like the handler for the &quot;-s&quot; (&quot;file exists and has a si=
ze greater than zero&quot;) *does* cause the file to get opened (i.e., call=
s grub_file_open(), causing filters to get applied), but I think the basic =
existence check (&quot;-f&quot;) *not* leading to a call to grub_file_open(=
) (and hence applying all the filters / enforcing mandatory signature check=
s if check_signatures=3Denforce) is the right behavior.</div><div><br></div=
><div>I think this behavior is reasonable, because the attack surface for t=
esting file existence is the filesystem parsing code, as opposed to the [po=
tentially unsigned, and populated with some kind of evil] file whose existe=
nce is being checked.</div><div><br></div><div>Please do let me know if I&#=
39;ve misunderstood the code somehow.</div><div><br></div><div>-Jon</div><d=
iv><br></div><div><br></div><div><br></div><div>=C2=A0</div><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;=
border-left-color:rgb(204,204,204);border-left-style:solid;padding-left:1ex=
"><div class=3D""><div class=3D"h5">
&gt; &gt; May be file checks should simply disable all filters unconditiona=
lly<br>
&gt; &gt; to become more lightweight.<br>
&gt; &gt;<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" tar=
get=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br>
</div></div></blockquote></div><br></div></div>

--e89a8ffbae41e072c0050dcd986e--

