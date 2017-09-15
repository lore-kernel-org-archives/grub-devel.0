Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dsnwU-0001Vy-Et
	for mharc-grub-devel@gnu.org; Fri, 15 Sep 2017 06:33:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43550)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dsnwR-0001Vj-G9
	for grub-devel@gnu.org; Fri, 15 Sep 2017 06:33:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dsnwQ-0000MI-Bw
	for grub-devel@gnu.org; Fri, 15 Sep 2017 06:33:47 -0400
Received: from mail-io0-x234.google.com ([2607:f8b0:4001:c06::234]:54119)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dsnwQ-0000Kw-6X
	for grub-devel@gnu.org; Fri, 15 Sep 2017 06:33:46 -0400
Received: by mail-io0-x234.google.com with SMTP id q11so7265295ioe.10
	for <grub-devel@gnu.org>; Fri, 15 Sep 2017 03:33:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=ZhCxODL/3R71xwS2UyrsYnTYpnxHZFj6C+SJ40QkUUc=;
	b=qYjlEzBoWustRfdTw48MnUwO2Yp5X/wIEGbQ+XewRcbKnKiVrYLjcZMZyR4d/eXWjK
	H5UUz8MG1EFPd2sSiVY6ev+lhpXYnMihc3LcjtISaZWSryF8QjcMPfU/m23/UJ25ZCyM
	SMre2Kri45taLCpKD3PppcjmQLPLFHj2mA6lBWPXHfk14cfbX8SzdYyCHGaVUR5m+6yX
	L5QId6HXrS7hDFJJqoW3clGX8EhzkjAAmTRbUCLvaZFYbC+0npY8IDyvUw+SllNzNMgv
	DIw2o2AVzLDl8t1DIZ5/IXkJjrCZDb/L5yH5xu8yWZxOnkiqrsfxuLNwz6/dvyEPksXP
	gg4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=ZhCxODL/3R71xwS2UyrsYnTYpnxHZFj6C+SJ40QkUUc=;
	b=sCOk4AQ/99tzN7hjlCxtX7RLhEOqVWOf3G6mZXCaRYk61Cz1d2uH1UE6jNIgiIGAbP
	pjlhc38GnJ8uyTgmFikq5RkMumkbmmEuKR2lBi08/FNwWB30uPV9EtYiv2KPX77rVCU2
	RwkuFLuyE++0PWTG6vXSrwabA5cAgiMfCNRoyZYDTh6uIBDnlcmr5kKf8dAXCYL0Kjer
	5B0ZXSdwgfvEqXa7et8+JwznHA0J43VZ/utFTIzrfvb1PlU3rHNLMhf26Jf1m/cXw5mJ
	xgaDRIG3Tvmj/uqxdijRozcAk5MPPUTX1j3Y3sgfWfr1MFoHB8ttVyIEkcN26RZd1c1L
	nI2Q==
X-Gm-Message-State: AHPjjUjWYBan5VuyZSC+kEjYVGkIuX5oQdJ511D1hZ6iQ/ytZegA8TM7
	n0KicND0o+Spgj34MeIHaidsOqEBTPi6hVlP3Puwqg==
X-Google-Smtp-Source: AOwi7QB+o8AcmkLLXjw24e4GzV+pZen9gSmB0PXuYGRD3Df90tvjT1xts1WZf7WhBs2yWh8ik6cU3oYXlqxCMmO4f7c=
X-Received: by 10.202.187.194 with SMTP id l185mr25252414oif.207.1505471623917;
	Fri, 15 Sep 2017 03:33:43 -0700 (PDT)
MIME-Version: 1.0
References: <CALysVxuHzba_hgEKtAY1cZ28Ax+V13O+xBvpQ7w6cJEFcdr=Bw@mail.gmail.com>
	<20170914235739.lwvcahiy6qjevljg@riva.ucam.org>
In-Reply-To: <20170914235739.lwvcahiy6qjevljg@riva.ucam.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 15 Sep 2017 10:33:33 +0000
Message-ID: <CAEaD8JOfk40TwNFfTsYBAqn0Op5RsLCQ_qJTGFm-k8y6mdNcxw@mail.gmail.com>
Subject: Re: ZFS boot environment patch
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a113cf1f65cf66c055937ed76"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::234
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
X-List-Received-Date: Fri, 15 Sep 2017 10:33:49 -0000

--001a113cf1f65cf66c055937ed76
Content-Type: text/plain; charset="UTF-8"

On Fri, Sep 15, 2017, 01:58 Colin Watson <cjwatson@ubuntu.com> wrote:

> On Thu, Sep 14, 2017 at 09:22:01PM +0200, Paul Lagerweij wrote:
> > On Wed, 13 Sep 2017 at 09:17:42PM +0100, Colin Watson wrote:
> > > > On Wed, Sep 13, 2017 at 11:02:48AM -0400, Konrad Rzeszutek Wilk
> wrote:
> > > > > @@ -62,9 +63,15 @@ case x"$GRUB_FS" in
> > > > > +   zfs_active_bootfs="`zpool list -H -o bootfs ${rpool} || true`"
> > > >
> > > > Is zpool usually in /sbin or such? Perhaps a full path?
> > >
> > > Full paths are brittle when they refer to something installed by a
> > > different package.  If you need to do that kind of thing then it's
> > > usually better to temporarily extend $PATH instead.
> >
> > Do you mean that grub-mkconfig has its own $PATH and that I should
> > temporarily change it to the user's $PATH? If so, can the 10_linux script
> > see the user's $PATH?
>
> No, that's not what we mean.  Konrad's point is that /sbin (and
> /usr/sbin) may not be in $PATH when grub-mkconfig is invoked.  (I'm not
> sure I agree that this is likely because grub-mkconfig is normally
> invoked as root and root's $PATH normally includes /sbin, but Konrad
> seems to think it's a possibility worth worrying about.)
>
> A reasonable solution to this kind of thing is to set
> PATH="$PATH:/sbin:/usr/sbin" to ensure that utilities there are
> available.
>
If the user is not root mkconfig doesn't produce a useful output, so
manually extending path with sbin is unnecessary

>
> --
> Colin Watson                                       [cjwatson@ubuntu.com]
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a113cf1f65cf66c055937ed76
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Fri, Sep 15, 2017, 0=
1:58 Colin Watson &lt;<a href=3D"mailto:cjwatson@ubuntu.com">cjwatson@ubunt=
u.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Thu, Sep 14=
, 2017 at 09:22:01PM +0200, Paul Lagerweij wrote:<br>
&gt; On Wed, 13 Sep 2017 at 09:17:42PM +0100, Colin Watson wrote:<br>
&gt; &gt; &gt; On Wed, Sep 13, 2017 at 11:02:48AM -0400, Konrad Rzeszutek W=
ilk wrote:<br>
&gt; &gt; &gt; &gt; @@ -62,9 +63,15 @@ case x&quot;$GRUB_FS&quot; in<br>
&gt; &gt; &gt; &gt; +=C2=A0 =C2=A0zfs_active_bootfs=3D&quot;`zpool list -H =
-o bootfs ${rpool} || true`&quot;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Is zpool usually in /sbin or such? Perhaps a full path?<br>
&gt; &gt;<br>
&gt; &gt; Full paths are brittle when they refer to something installed by =
a<br>
&gt; &gt; different package.=C2=A0 If you need to do that kind of thing the=
n it&#39;s<br>
&gt; &gt; usually better to temporarily extend $PATH instead.<br>
&gt;<br>
&gt; Do you mean that grub-mkconfig has its own $PATH and that I should<br>
&gt; temporarily change it to the user&#39;s $PATH? If so, can the 10_linux=
 script<br>
&gt; see the user&#39;s $PATH?<br>
<br>
No, that&#39;s not what we mean.=C2=A0 Konrad&#39;s point is that /sbin (an=
d<br>
/usr/sbin) may not be in $PATH when grub-mkconfig is invoked.=C2=A0 (I&#39;=
m not<br>
sure I agree that this is likely because grub-mkconfig is normally<br>
invoked as root and root&#39;s $PATH normally includes /sbin, but Konrad<br=
>
seems to think it&#39;s a possibility worth worrying about.)<br>
<br>
A reasonable solution to this kind of thing is to set<br>
PATH=3D&quot;$PATH:/sbin:/usr/sbin&quot; to ensure that utilities there are=
<br>
available.<br></blockquote></div><div>If the user is not root mkconfig does=
n&#39;t produce a useful output, so manually extending path with sbin is un=
necessary</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
--<br>
Colin Watson=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0[<a href=3D"mailto:cjwatson@ubuntu.com" target=3D"_blank">cjwatson@ubunt=
u.com</a>]<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a113cf1f65cf66c055937ed76--

