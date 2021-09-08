Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mO0Ks-0000ay-CZ
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2021 12:22:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45828)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mO0Kq-0000X7-Ji
 for grub-devel@gnu.org; Wed, 08 Sep 2021 12:22:04 -0400
Received: from mail-vs1-xe32.google.com ([2607:f8b0:4864:20::e32]:39842)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mO0Ko-0005bM-IL
 for grub-devel@gnu.org; Wed, 08 Sep 2021 12:22:04 -0400
Received: by mail-vs1-xe32.google.com with SMTP id o124so2533895vsc.6
 for <grub-devel@gnu.org>; Wed, 08 Sep 2021 09:22:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=rl3q8sQEYtYGfonvA3it+REUMIly9C0RGAa8lg3XZUU=;
 b=pD5eNWb5YLQ0pm05r/96CAYcGxt7d/wlyydQKeqMMRb2APPxtZqMLH9DZ2oVVKeu8w
 C44jQ6nUJutkTSLXW9p1zDXXokNOS1XFKXZG9e3vDl2JPT2RY4CxlcHyPcrH4V0EZ/iA
 aXwNiDap+9gRdy5ugiOZMbzGvD1qGNKgQZvqkxffPtoAOhDmYFbT0/DCoqoR143R6O2t
 EctbPjSK+T3ohxDkq9YRC/aspQWXg3DGUMrbb1VPGNVfFxKQxk92XRDyV7cyx9UzTCH7
 yOAx5EipV4nbJleB4gKaeEdorLV+wc8MFDl+64d8a1Wvogrve61p1xTKFbna93c24gU5
 M6Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=rl3q8sQEYtYGfonvA3it+REUMIly9C0RGAa8lg3XZUU=;
 b=rfIbPnVDc+ebN3OKmpnKeW31QCXNWlpRjV0hB0r96C7ITdTcsW1PGN4MGW5oL3RTjb
 KyEqypd5Jeet+acWpkvgS9GTEZQo4jZ/DIZ9+NG+Ynf+ksIS22O95oa5ZW3UBAHIFMKt
 ILWsWHZg47L63uAoJoFp2VmOvmJ8WMuZlvQ+hP6ilED1OHWkXgm8yDySSsWNQQZVRYlY
 6B5gEDAX0Le10HXlcNBe0fVq4B0/1hDHDkWWbys9njtKAKK4f82S2kCz4j+GxhN3JOLp
 OUGZUHJL6j1t0tj0NYrLVPdmQdZsE3mtMsLr6mtRp8avo6y5lDEXhDXA22HBEfwjLyLg
 1lUw==
X-Gm-Message-State: AOAM530EOqTlM5YK04++JKSrg+FwaSD6nxolwkWkjaCiSyLoYVWasA7o
 7TwjiBW/jSPn9ABWG2wKsJnB2OPskRA2kVKRx3A=
X-Google-Smtp-Source: ABdhPJwPHAPwG3VYVeK2gYNlqylLFA0OK0IDW9+GYjInAOOtlKTQxLAd8chs56Pzqzj45ZbODBlYFn27eEP/1Bcpyao=
X-Received: by 2002:a67:2e10:: with SMTP id u16mr3058562vsu.7.1631118120643;
 Wed, 08 Sep 2021 09:22:00 -0700 (PDT)
MIME-Version: 1.0
References: <20210825133152.1165682-1-e.velu@criteo.com>
 <CAL2JzuxvRL+P3V9XyPk8zgetF9Soy0E7XeMM2x8RPiLpihLtVQ@mail.gmail.com>
 <20210826132616.dhhiwdowapcolrdr@omega.lan>
 <CAL2JzuzjSN06CmJd_HhF7R5t-CTXo-2XJ0DYEprm=0HiB2hMkA@mail.gmail.com>
 <20210830114850.kemzuknbe4nwzkip@omega.lan>
 <20210901124057.qqmqkjh7k3dkgnsv@tomti.i.net-space.pl>
 <20210902085649.zucibvxhnez2meys@omega.lan> <20210908012220.60a34a2a@ubuntu>
 <CAL2JzuzswpVXtGodmKiNaUHN0MxMK2PnCivDGWvg-wgWOWSnfw@mail.gmail.com>
 <20210908161931.56s6l3oxsnchsygq@tomti.i.net-space.pl>
In-Reply-To: <20210908161931.56s6l3oxsnchsygq@tomti.i.net-space.pl>
From: Erwan Velu <erwanaliasr1@gmail.com>
Date: Wed, 8 Sep 2021 18:21:49 +0200
Message-ID: <CAL2JzuzSitumzYpPGdQh-GNuF5bUDH9f=0rULdNwyh35NP0O=w@mail.gmail.com>
Subject: Re: Where is the testing? (was: Re: [PATCH] fs/xfs: Avoid unreadble
 filesystem if V4 superblock)
To: Daniel Kiper <dkiper@net-space.pl>
Cc: development@efficientek.com, Carlos Maiolino <cmaiolino@redhat.com>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Erwan Velu <e.velu@criteo.com>, javierm@redhat.com
Content-Type: multipart/alternative; boundary="0000000000002af16505cb7e4858"
Received-SPF: pass client-ip=2607:f8b0:4864:20::e32;
 envelope-from=erwanaliasr1@gmail.com; helo=mail-vs1-xe32.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 08 Sep 2021 16:22:04 -0000

--0000000000002af16505cb7e4858
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

When this topic will be out, I'd would be glad to help.
Cheers,
Erwan,

Le mer. 8 sept. 2021 =C3=A0 18:19, Daniel Kiper <dkiper@net-space.pl> a =C3=
=A9crit :

> On Wed, Sep 08, 2021 at 11:20:08AM +0200, Erwan Velu wrote:
> > Le mer. 8 sept. 2021 =C3=A0 03:24, Glenn Washburn <
> development@efficientek.com>
> > a =C3=A9crit :
> >
> > > On Thu, 2 Sep 2021 10:56:49 +0200
> > > Carlos Maiolino <cmaiolino@redhat.com> wrote:
> > >
> > > > On Wed, Sep 01, 2021 at 02:40:57PM +0200, Daniel Kiper wrote:
> > > > > CC-ing Javier...
> > > > >
> > > > > On Mon, Aug 30, 2021 at 01:48:50PM +0200, Carlos Maiolino wrote:
> > > > > > Hi.
> > > > > > On Mon, Aug 30, 2021 at 11:18:31AM +0200, Erwan Velu wrote:
> > > > > > >    Good day list,
> > > > > > >    Le jeu. 26 ao=C3=BBt 2021 =C3=A0 15:26, Carlos Maiolino
> > > > > > > <[1]cmaiolino@redhat.com> a =C3=A9crit :
> > > > > > >
> > > > > > >      [..]
> > > > > > >      Thanks for spotting this!
> > > > > > >
> > > > > > >    I'm adding the maintainers in CC. Carlos who commit the
> > > > > > > patch I'm fixing, agreed on the content.
> > > > > >
> > > > > > I didn't test the patch itself yet, but I've reproduced the
> > > > > > issue. I was quite sure I had tested this patch on a V4 fs, but
> > > > > > looks like I miscalculated the sizing. Thanks again. I'll try t=
o
> > > > > > test the patch here asap.
> > > > >
> > > > > Did you test this patch? If yes may I add your Tested-by to it?
> > > >
> > > > Yup, patch works fine, just finished testing it, I was just trying =
to
> > > > understand where/why I miscalculated the inode size on V4
> > > > filesystems, and the reason was the same why Erwan split the
> > > > last/first members of inode v2/v3 in two different unused structs.
> > > >
> > > > Feel free to add to the patch:
> > > >
> > > > Tested-by: Carlos Maiolino <cmaiolino@redhat.com>
> > >
> > > It looks like the xfs_test test succeeds with tag grub-2.06-rc1a, fai=
ls
> > > with tag grub-2.06, and succeeds with current master. Yes, as expecte=
d.
> > > However, what this tells me is that no "make check" tests were done
> > > before finalizing the 2.06 release. I was under the impression that
> that
> > > was part of the release procedure. If its not, it would seem that we'=
re
> > > not using the tests at a time when they would have the most impact.
> > >
> > > It is my understanding that we have travis-ci tests that get run (at
> > > some point?), however they are only build tests and so would not have
> > > caught this. It was precisely this scenario that I hoped to avoid by
> > > doing more thorough continuous integration, which runs the extensive
> > > array of "make check" tests, when I submitted the Gitlab-CI patch
> > > series (which would've caught this automatically if it had been
> merged).
> > > To me this scenario is the poster child for taking action on this
> > > front. Can we make this a priority?
> > >
> > >
> > That also triggers to me the question of the difficulty to make a
> release.
> > I'm pretty new to this project but from my other experiences, I'm missi=
ng
> > what prevents doing a stable branch per release to perform critical
> updates
> > on them.
> > I'm a big fan of how the Linux kernel manages this: once the commit is
> > merged in master, it can be backported into the stable branches if the
> > patch makes sense.
> > Then, the stable branch can be released whenever it makes sense.
> > This increases the maintenance burden (but can be delegated to dedicate=
d
> > people)  but gives users the insurance of having an up to date & secure=
d
> > product.
> >
> > This topic was probably already addressed or questioned by the past
> > soplease receive this as a simple questioning and not a straight
> criticism
> > of the project maintenance.
>
> The Linux project is more mature in many areas than the GRUB right now.
> Additionally, due to various reasons development of the GRUB almost
> stopped for years. Currently we are clearing the backlog and trying to
> regain the control on the project. So, we have to focus on most
> important things due to limited resources. Though I think at some point
> we change and improve the release process too.
>
> Daniel
>

--0000000000002af16505cb7e4858
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>When this topic will be out, I&#39;d would be glad to=
 help.</div><div>Cheers,</div><div>Erwan,<br></div></div><br><div class=3D"=
gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le=C2=A0mer. 8 sept. 202=
1 =C3=A0=C2=A018:19, Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl=
">dkiper@net-space.pl</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid r=
gb(204,204,204);padding-left:1ex">On Wed, Sep 08, 2021 at 11:20:08AM +0200,=
 Erwan Velu wrote:<br>
&gt; Le mer. 8 sept. 2021 =C3=A0 03:24, Glenn Washburn &lt;<a href=3D"mailt=
o:development@efficientek.com" target=3D"_blank">development@efficientek.co=
m</a>&gt;<br>
&gt; a =C3=A9crit :<br>
&gt;<br>
&gt; &gt; On Thu, 2 Sep 2021 10:56:49 +0200<br>
&gt; &gt; Carlos Maiolino &lt;<a href=3D"mailto:cmaiolino@redhat.com" targe=
t=3D"_blank">cmaiolino@redhat.com</a>&gt; wrote:<br>
&gt; &gt;<br>
&gt; &gt; &gt; On Wed, Sep 01, 2021 at 02:40:57PM +0200, Daniel Kiper wrote=
:<br>
&gt; &gt; &gt; &gt; CC-ing Javier...<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; On Mon, Aug 30, 2021 at 01:48:50PM +0200, Carlos Maioli=
no wrote:<br>
&gt; &gt; &gt; &gt; &gt; Hi.<br>
&gt; &gt; &gt; &gt; &gt; On Mon, Aug 30, 2021 at 11:18:31AM +0200, Erwan Ve=
lu wrote:<br>
&gt; &gt; &gt; &gt; &gt; &gt;=C2=A0 =C2=A0 Good day list,<br>
&gt; &gt; &gt; &gt; &gt; &gt;=C2=A0 =C2=A0 Le jeu. 26 ao=C3=BBt 2021 =C3=A0=
 15:26, Carlos Maiolino<br>
&gt; &gt; &gt; &gt; &gt; &gt; &lt;[1]<a href=3D"mailto:cmaiolino@redhat.com=
" target=3D"_blank">cmaiolino@redhat.com</a>&gt; a =C3=A9crit :<br>
&gt; &gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 [..]<br>
&gt; &gt; &gt; &gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 Thanks for spotting this!=
<br>
&gt; &gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; &gt;=C2=A0 =C2=A0 I&#39;m adding the maintainers i=
n CC. Carlos who commit the<br>
&gt; &gt; &gt; &gt; &gt; &gt; patch I&#39;m fixing, agreed on the content.<=
br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; I didn&#39;t test the patch itself yet, but I&#39;=
ve reproduced the<br>
&gt; &gt; &gt; &gt; &gt; issue. I was quite sure I had tested this patch on=
 a V4 fs, but<br>
&gt; &gt; &gt; &gt; &gt; looks like I miscalculated the sizing. Thanks agai=
n. I&#39;ll try to<br>
&gt; &gt; &gt; &gt; &gt; test the patch here asap.<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; Did you test this patch? If yes may I add your Tested-b=
y to it?<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Yup, patch works fine, just finished testing it, I was just =
trying to<br>
&gt; &gt; &gt; understand where/why I miscalculated the inode size on V4<br=
>
&gt; &gt; &gt; filesystems, and the reason was the same why Erwan split the=
<br>
&gt; &gt; &gt; last/first members of inode v2/v3 in two different unused st=
ructs.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Feel free to add to the patch:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Tested-by: Carlos Maiolino &lt;<a href=3D"mailto:cmaiolino@r=
edhat.com" target=3D"_blank">cmaiolino@redhat.com</a>&gt;<br>
&gt; &gt;<br>
&gt; &gt; It looks like the xfs_test test succeeds with tag grub-2.06-rc1a,=
 fails<br>
&gt; &gt; with tag grub-2.06, and succeeds with current master. Yes, as exp=
ected.<br>
&gt; &gt; However, what this tells me is that no &quot;make check&quot; tes=
ts were done<br>
&gt; &gt; before finalizing the 2.06 release. I was under the impression th=
at that<br>
&gt; &gt; was part of the release procedure. If its not, it would seem that=
 we&#39;re<br>
&gt; &gt; not using the tests at a time when they would have the most impac=
t.<br>
&gt; &gt;<br>
&gt; &gt; It is my understanding that we have travis-ci tests that get run =
(at<br>
&gt; &gt; some point?), however they are only build tests and so would not =
have<br>
&gt; &gt; caught this. It was precisely this scenario that I hoped to avoid=
 by<br>
&gt; &gt; doing more thorough continuous integration, which runs the extens=
ive<br>
&gt; &gt; array of &quot;make check&quot; tests, when I submitted the Gitla=
b-CI patch<br>
&gt; &gt; series (which would&#39;ve caught this automatically if it had be=
en merged).<br>
&gt; &gt; To me this scenario is the poster child for taking action on this=
<br>
&gt; &gt; front. Can we make this a priority?<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; That also triggers to me the question of the difficulty to make a rele=
ase.<br>
&gt; I&#39;m pretty new to this project but from my other experiences, I&#3=
9;m missing<br>
&gt; what prevents doing a stable branch per release to perform critical up=
dates<br>
&gt; on them.<br>
&gt; I&#39;m a big fan of how the Linux kernel manages this: once the commi=
t is<br>
&gt; merged in master, it can be backported into the stable branches if the=
<br>
&gt; patch makes sense.<br>
&gt; Then, the stable branch can be released whenever it makes sense.<br>
&gt; This increases the maintenance burden (but can be delegated to dedicat=
ed<br>
&gt; people)=C2=A0 but gives users the insurance of having an up to date &a=
mp; secured<br>
&gt; product.<br>
&gt;<br>
&gt; This topic was probably already addressed or questioned by the past<br=
>
&gt; soplease receive this as a simple questioning and not a straight criti=
cism<br>
&gt; of the project maintenance.<br>
<br>
The Linux project is more mature in many areas than the GRUB right now.<br>
Additionally, due to various reasons development of the GRUB almost<br>
stopped for years. Currently we are clearing the backlog and trying to<br>
regain the control on the project. So, we have to focus on most<br>
important things due to limited resources. Though I think at some point<br>
we change and improve the release process too.<br>
<br>
Daniel<br>
</blockquote></div>

--0000000000002af16505cb7e4858--

