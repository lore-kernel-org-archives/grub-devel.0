Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aUcil-0005bu-JB
	for mharc-grub-devel@gnu.org; Sat, 13 Feb 2016 11:06:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55573)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUcii-0005Ws-7l
	for grub-devel@gnu.org; Sat, 13 Feb 2016 11:06:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUcig-00019W-LJ
	for grub-devel@gnu.org; Sat, 13 Feb 2016 11:06:52 -0500
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:36158)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUcig-00019D-As
	for grub-devel@gnu.org; Sat, 13 Feb 2016 11:06:50 -0500
Received: by mail-wm0-x229.google.com with SMTP id g62so4067611wme.1
	for <grub-devel@gnu.org>; Sat, 13 Feb 2016 08:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:content-type; bh=ZiZprRn9ykyhIsZkZQzLIcJGkRv3YStMyDqiBqS/Kcc=;
	b=yLadkARav12CRJH1bp1a9/Ac7uI2HGiaxuKVhtL2nx9W9ose9Kk4ZyYgBLQRB/HKSS
	78WycF/ZT/K/tMcBhA7lK8yl3JHWZUAaqXvdXGTq6EylFUOzoG8LobP13SGmvw12z8YZ
	AqMMhnSZNtP//1sjFLr7guNLsGodM/p7NIbvaGJ6ldeJkWUF6z55qiFc9gwY+Cx+oG0d
	KrZfBPJ3OqC6jZJR8lBvT/yEAJMLxrkNV5m7Fd6yNYWyNmYPyKefTRDXB72JOYHypFcI
	kTHb4VNUzcvBqsDeFE31aC+JbHbTMes0PXYNx2PS+3xK+xJfRMtlZuYLgE1ZWpPIfbPa
	EBow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:content-type;
	bh=ZiZprRn9ykyhIsZkZQzLIcJGkRv3YStMyDqiBqS/Kcc=;
	b=VG3QDTDWWXpuJq7/QP9XobMo25oRib6os3qmadW5RJarGu5kHiJXNRpYBdiJ6pJQfr
	RnYb+eFdchRAscZO26KK3mZAoycwXi4g92er2c4Bt/WHUCSJULN7cy4vAnLFO9ewdgvP
	hq5i74jHXeKGWLM5R41Tm4u+3OgNOXMoTXzgzMUhw5O5OfdgpxYO0NPXwcMBsDw0IbeN
	X4VTBUXD7xeMS3eG1Y9EkyhgBvLDFFle8cT6iZaqNadnjD0Z44gdG2hElp3ecjcOSGZF
	Vsi4wPwz6d/XPuwVCU/+YjB17KOwTrv4FfONVSnnNjcKpBsY9Wz7RaCiJAS65uPROA/u
	L6Qw==
X-Gm-Message-State: AG10YOTwkfGptL1tnZKdIYbopKP9IxTnwUz99aXeG7ssAVeUNORAoceYKCn8cQUgkwLxxsM69LmBpoHsOWMe7A==
X-Received: by 10.28.46.82 with SMTP id u79mr3849654wmu.67.1455379609772; Sat,
	13 Feb 2016 08:06:49 -0800 (PST)
MIME-Version: 1.0
References: <1455312923-166743-1-git-send-email-eric.snowberg@oracle.com>
	<56BEBF61.8040205@gmail.com>
	<828E6F6D-D06F-4611-9F49-C51403B862AC@oracle.com>
In-Reply-To: <828E6F6D-D06F-4611-9F49-C51403B862AC@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 13 Feb 2016 16:06:40 +0000
Message-ID: <CAEaD8JPXO7=sFyua_Va1gBv5N7zOGhAuXLwezf=4150icqL22g@mail.gmail.com>
Subject: Re: [PATCH] sparc64: OBP available region contains grub. Start at
	grub_phys_end
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11424060a767eb052ba8f85f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::229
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
X-List-Received-Date: Sat, 13 Feb 2016 16:06:53 -0000

--001a11424060a767eb052ba8f85f
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le Sat, Feb 13, 2016 =C3=A0 5:03 PM, Eric Snowberg <eric.snowberg@oracle.co=
m> a
=C3=A9crit :

>
> > On Feb 12, 2016, at 10:30 PM, Andrei Borzenkov <arvidjaar@gmail.com>
> wrote:
> >
> > 13.02.2016 00:35, Eric Snowberg =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >> OBP available region contains grub. Start at grub_phys_end.
> >>
> >> This prevents a problem where grub was being overwritten since
> >> grub_phys_start does not start at a zero offset within the memory
> >> map.
> >>
> >> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> >> ---
> >> grub-core/loader/sparc64/ieee1275/linux.c |   16 ++++++++--------
> >> 1 files changed, 8 insertions(+), 8 deletions(-)
> >>
> >> diff --git a/grub-core/loader/sparc64/ieee1275/linux.c
> b/grub-core/loader/sparc64/ieee1275/linux.c
> >> index d44d7a1..67ef048 100644
> >> --- a/grub-core/loader/sparc64/ieee1275/linux.c
> >> +++ b/grub-core/loader/sparc64/ieee1275/linux.c
> >> @@ -203,20 +203,20 @@ alloc_phys_choose (grub_uint64_t addr,
> grub_uint64_t len,
> >>   if (addr + ctx->size >=3D end)
> >>     return 0;
> >>
> >> -  if (addr >=3D grub_phys_start && addr < grub_phys_end)
> >> -    {
> >> -      addr =3D ALIGN_UP (grub_phys_end, FOUR_MB);
> >> -      if (addr + ctx->size >=3D end)
> >> -    return 0;
> >> -    }
> >> -  if ((addr + ctx->size) >=3D grub_phys_start
> >> -      && (addr + ctx->size) < grub_phys_end)
> >> +  /* OBP available region contains grub. Start at grub_phys_end. */
> >> +  /* grub_phys_start does not start at the beginning of the memory
> region */
> >> +  if ((grub_phys_start >=3D addr && grub_phys_end < end) ||
> >> +      (addr > grub_phys_start && addr < grub_phys_end))
> >
> > What about
> >
> > a) overlapping regions?
> >
> > addr < grub_phys_start < end < grub_phys_end
> >
> > b) is is possible for requested region to fit before grub?
> >
> > addr < end < grub_phys_start
> >
>
> On SPARC, there is always an 8k offset from the beginning of memory to
> grub_phys_start. I had intentionally skipped this memory for the 2 cases
> above.
>
> Isn't this an internal implementation detail of OBP? It has to be 8k in
virtual memory but why does it have to be in physical memory?

>
> >>     {
> >>       addr =3D ALIGN_UP (grub_phys_end, FOUR_MB);
> >>       if (addr + ctx->size >=3D end)
> >>      return 0;
> >>     }
> >>
> >> +  grub_dprintf("loader",
> >> +    "addr =3D 0x%lx grub_phys_start =3D 0x%lx grub_phys_end =3D 0x%lx=
\n",
> >> +    addr, grub_phys_start, grub_phys_end);
> >> +
> >>   if (loaded)
> >>     {
> >>       grub_addr_t linux_end =3D ALIGN_UP (linux_paddr + linux_size,
> FOUR_MB);
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11424060a767eb052ba8f85f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=
=A0Sat, Feb 13, 2016 =C3=A0=C2=A05:03 PM, Eric Snowberg &lt;<a href=3D"mail=
to:eric.snowberg@oracle.com">eric.snowberg@oracle.com</a>&gt; a =C3=A9crit=
=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex"><br>
&gt; On Feb 12, 2016, at 10:30 PM, Andrei Borzenkov &lt;<a href=3D"mailto:a=
rvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt; wrote:<br=
>
&gt;<br>
&gt; 13.02.2016 00:35, Eric Snowberg =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt;&gt; OBP available region contains grub. Start at grub_phys_end.<br>
&gt;&gt;<br>
&gt;&gt; This prevents a problem where grub was being overwritten since<br>
&gt;&gt; grub_phys_start does not start at a zero offset within the memory<=
br>
&gt;&gt; map.<br>
&gt;&gt;<br>
&gt;&gt; Signed-off-by: Eric Snowberg &lt;<a href=3D"mailto:eric.snowberg@o=
racle.com" target=3D"_blank">eric.snowberg@oracle.com</a>&gt;<br>
&gt;&gt; ---<br>
&gt;&gt; grub-core/loader/sparc64/ieee1275/linux.c |=C2=A0 =C2=A016 +++++++=
+--------<br>
&gt;&gt; 1 files changed, 8 insertions(+), 8 deletions(-)<br>
&gt;&gt;<br>
&gt;&gt; diff --git a/grub-core/loader/sparc64/ieee1275/linux.c b/grub-core=
/loader/sparc64/ieee1275/linux.c<br>
&gt;&gt; index d44d7a1..67ef048 100644<br>
&gt;&gt; --- a/grub-core/loader/sparc64/ieee1275/linux.c<br>
&gt;&gt; +++ b/grub-core/loader/sparc64/ieee1275/linux.c<br>
&gt;&gt; @@ -203,20 +203,20 @@ alloc_phys_choose (grub_uint64_t addr, grub_=
uint64_t len,<br>
&gt;&gt;=C2=A0 =C2=A0if (addr + ctx-&gt;size &gt;=3D end)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0return 0;<br>
&gt;&gt;<br>
&gt;&gt; -=C2=A0 if (addr &gt;=3D grub_phys_start &amp;&amp; addr &lt; grub=
_phys_end)<br>
&gt;&gt; -=C2=A0 =C2=A0 {<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 addr =3D ALIGN_UP (grub_phys_end, FOUR_MB);<=
br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 if (addr + ctx-&gt;size &gt;=3D end)<br>
&gt;&gt; -=C2=A0 =C2=A0 return 0;<br>
&gt;&gt; -=C2=A0 =C2=A0 }<br>
&gt;&gt; -=C2=A0 if ((addr + ctx-&gt;size) &gt;=3D grub_phys_start<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 &amp;&amp; (addr + ctx-&gt;size) &lt; grub_p=
hys_end)<br>
&gt;&gt; +=C2=A0 /* OBP available region contains grub. Start at grub_phys_=
end. */<br>
&gt;&gt; +=C2=A0 /* grub_phys_start does not start at the beginning of the =
memory region */<br>
&gt;&gt; +=C2=A0 if ((grub_phys_start &gt;=3D addr &amp;&amp; grub_phys_end=
 &lt; end) ||<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 (addr &gt; grub_phys_start &amp;&amp; addr &=
lt; grub_phys_end))<br>
&gt;<br>
&gt; What about<br>
&gt;<br>
&gt; a) overlapping regions?<br>
&gt;<br>
&gt; addr &lt; grub_phys_start &lt; end &lt; grub_phys_end<br>
&gt;<br>
&gt; b) is is possible for requested region to fit before grub?<br>
&gt;<br>
&gt; addr &lt; end &lt; grub_phys_start<br>
&gt;<br>
<br>
On SPARC, there is always an 8k offset from the beginning of memory to grub=
_phys_start. I had intentionally skipped this memory for the 2 cases above.=
<br>
<br></blockquote><div>Isn&#39;t this an internal implementation detail of O=
BP? It has to be 8k in virtual memory but why does it have to be in physica=
l memory?=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0{<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0addr =3D ALIGN_UP (grub_phys_end, FOUR_M=
B);<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0if (addr + ctx-&gt;size &gt;=3D end)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 return 0;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0}<br>
&gt;&gt;<br>
&gt;&gt; +=C2=A0 grub_dprintf(&quot;loader&quot;,<br>
&gt;&gt; +=C2=A0 =C2=A0 &quot;addr =3D 0x%lx grub_phys_start =3D 0x%lx grub=
_phys_end =3D 0x%lx\n&quot;,<br>
&gt;&gt; +=C2=A0 =C2=A0 addr, grub_phys_start, grub_phys_end);<br>
&gt;&gt; +<br>
&gt;&gt;=C2=A0 =C2=A0if (loaded)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0{<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_addr_t linux_end =3D ALIGN_UP (linu=
x_paddr + linux_size, FOUR_MB);<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--001a11424060a767eb052ba8f85f--

