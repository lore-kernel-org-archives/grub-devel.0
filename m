Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mNtkt-0001wQ-0T
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2021 05:20:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58164)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mNtkm-0001t5-Qx
 for grub-devel@gnu.org; Wed, 08 Sep 2021 05:20:27 -0400
Received: from mail-vk1-xa2f.google.com ([2607:f8b0:4864:20::a2f]:33605)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mNtkk-0007RI-0H
 for grub-devel@gnu.org; Wed, 08 Sep 2021 05:20:24 -0400
Received: by mail-vk1-xa2f.google.com with SMTP id j5so538266vki.0
 for <grub-devel@gnu.org>; Wed, 08 Sep 2021 02:20:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=LVfjuOWqc6HWsBEZijKpCBCmOgeeoJotIc9fdwILOKY=;
 b=nMLUc/GuJ+E5sXtWxBzMr/lES/Y8+IzGKmnEsYTFbaAj2mz5d1wLyQ9LIPu6YuNbWR
 tyHCg82nOWxXlCFXQ2pmiwn0jDFXWPGod6ptrKJZXHJ8upWw8Kwt2675xS682WZgOzzG
 GsIdM23mhq8K9mv49/ag2rJONW53THeZGWHNwg8lHQLTTCHRPhzK53tHxek61L1FFTRp
 3I7R4s2amVu03ACQGzXCrpBRXQ0x08+iH0peyBkw6xDUw6XvvifInQfI62iTSRRTO9xs
 Y95FK2xMmph0Os+2o4DiSDInPoQqcdHH3JPhPW9ggueFLYmvKVaePx/tADOA/8xBnRkG
 CY+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=LVfjuOWqc6HWsBEZijKpCBCmOgeeoJotIc9fdwILOKY=;
 b=nQC990JDD6HL1pLY1wmruY9/L1vLgsKRLLPIuAqs35q3EOF4lM7oHJ3onR8RLdJ9uI
 x04w+XkfasHSb1loABfsiK6IAvM4G4XmWF1w2ybMaSfXEIaAy5+2hFHGPtyMbljlUN/e
 hLp25PeIBOTrx+fQgug6LS6m512vMziRhETjeAo2WeyiLPIf4HRC1oTUsnOde7+Hkp+W
 QB2B8hHVM/l0hYEe50KMZuhUlHJJt41ne8M3SFnG6hKbcY8S7O8FhsYT20rcTZtchYED
 zhAPl2cM9Lt2S7WEq4D8/CCoCULMZdcWCENOBcQ1i24h9phU6nOe95KXcis2/edwc8nF
 +lEg==
X-Gm-Message-State: AOAM533EnemdRZvnvaBC0M2ruPdXefCD/z0wOpj6p7qXJYIj+7Tj5jan
 8WAFPCxxvYDJNh81WZV58XOqmP0yykwiNTlJ/gA=
X-Google-Smtp-Source: ABdhPJxceKEP+qUWJbZaQ6g/XDMizGF9/HuVrjOiKLiZ4QO8vTdtji+3R9AO670UN+h2jjVPlwKWX+GPTP+g8Wny6ME=
X-Received: by 2002:a1f:a883:: with SMTP id r125mr1315813vke.23.1631092819938; 
 Wed, 08 Sep 2021 02:20:19 -0700 (PDT)
MIME-Version: 1.0
References: <20210825133152.1165682-1-e.velu@criteo.com>
 <CAL2JzuxvRL+P3V9XyPk8zgetF9Soy0E7XeMM2x8RPiLpihLtVQ@mail.gmail.com>
 <20210826132616.dhhiwdowapcolrdr@omega.lan>
 <CAL2JzuzjSN06CmJd_HhF7R5t-CTXo-2XJ0DYEprm=0HiB2hMkA@mail.gmail.com>
 <20210830114850.kemzuknbe4nwzkip@omega.lan>
 <20210901124057.qqmqkjh7k3dkgnsv@tomti.i.net-space.pl>
 <20210902085649.zucibvxhnez2meys@omega.lan> <20210908012220.60a34a2a@ubuntu>
In-Reply-To: <20210908012220.60a34a2a@ubuntu>
From: Erwan Velu <erwanaliasr1@gmail.com>
Date: Wed, 8 Sep 2021 11:20:08 +0200
Message-ID: <CAL2JzuzswpVXtGodmKiNaUHN0MxMK2PnCivDGWvg-wgWOWSnfw@mail.gmail.com>
Subject: Re: Where is the testing? (was: Re: [PATCH] fs/xfs: Avoid unreadble
 filesystem if V4 superblock)
To: development@efficientek.com
Cc: Carlos Maiolino <cmaiolino@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, 
 Daniel Kiper <dkiper@net-space.pl>, Erwan Velu <e.velu@criteo.com>,
 javierm@redhat.com
Content-Type: multipart/alternative; boundary="00000000000020d31e05cb7864c0"
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2f;
 envelope-from=erwanaliasr1@gmail.com; helo=mail-vk1-xa2f.google.com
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
X-List-Received-Date: Wed, 08 Sep 2021 09:20:28 -0000

--00000000000020d31e05cb7864c0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 8 sept. 2021 =C3=A0 03:24, Glenn Washburn <development@efficientek.=
com>
a =C3=A9crit :

> On Thu, 2 Sep 2021 10:56:49 +0200
> Carlos Maiolino <cmaiolino@redhat.com> wrote:
>
> > On Wed, Sep 01, 2021 at 02:40:57PM +0200, Daniel Kiper wrote:
> > > CC-ing Javier...
> > >
> > > On Mon, Aug 30, 2021 at 01:48:50PM +0200, Carlos Maiolino wrote:
> > > > Hi.
> > > > On Mon, Aug 30, 2021 at 11:18:31AM +0200, Erwan Velu wrote:
> > > > >    Good day list,
> > > > >    Le jeu. 26 ao=C3=BBt 2021 =C3=A0 15:26, Carlos Maiolino
> > > > > <[1]cmaiolino@redhat.com> a =C3=A9crit :
> > > > >
> > > > >      [..]
> > > > >      Thanks for spotting this!
> > > > >
> > > > >    I'm adding the maintainers in CC. Carlos who commit the
> > > > > patch I'm fixing, agreed on the content.
> > > >
> > > > I didn't test the patch itself yet, but I've reproduced the
> > > > issue. I was quite sure I had tested this patch on a V4 fs, but
> > > > looks like I miscalculated the sizing. Thanks again. I'll try to
> > > > test the patch here asap.
> > >
> > > Did you test this patch? If yes may I add your Tested-by to it?
> >
> > Yup, patch works fine, just finished testing it, I was just trying to
> > understand where/why I miscalculated the inode size on V4
> > filesystems, and the reason was the same why Erwan split the
> > last/first members of inode v2/v3 in two different unused structs.
> >
> > Feel free to add to the patch:
> >
> > Tested-by: Carlos Maiolino <cmaiolino@redhat.com>
>
> It looks like the xfs_test test succeeds with tag grub-2.06-rc1a, fails
> with tag grub-2.06, and succeeds with current master. Yes, as expected.
> However, what this tells me is that no "make check" tests were done
> before finalizing the 2.06 release. I was under the impression that that
> was part of the release procedure. If its not, it would seem that we're
> not using the tests at a time when they would have the most impact.
>
> It is my understanding that we have travis-ci tests that get run (at
> some point?), however they are only build tests and so would not have
> caught this. It was precisely this scenario that I hoped to avoid by
> doing more thorough continuous integration, which runs the extensive
> array of "make check" tests, when I submitted the Gitlab-CI patch
> series (which would've caught this automatically if it had been merged).
> To me this scenario is the poster child for taking action on this
> front. Can we make this a priority?
>
>
That also triggers to me the question of the difficulty to make a release.
I'm pretty new to this project but from my other experiences, I'm missing
what prevents doing a stable branch per release to perform critical updates
on them.
I'm a big fan of how the Linux kernel manages this: once the commit is
merged in master, it can be backported into the stable branches if the
patch makes sense.
Then, the stable branch can be released whenever it makes sense.
This increases the maintenance burden (but can be delegated to dedicated
people)  but gives users the insurance of having an up to date & secured
product.

This topic was probably already addressed or questioned by the past
soplease receive this as a simple questioning and not a straight criticism
of the project maintenance.

--00000000000020d31e05cb7864c0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">Le=C2=A0mer. 8 sept. 2021 =C3=A0=C2=
=A003:24, Glenn Washburn &lt;<a href=3D"mailto:development@efficientek.com"=
>development@efficientek.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px =
solid rgb(204,204,204);padding-left:1ex">On Thu, 2 Sep 2021 10:56:49 +0200<=
br>
Carlos Maiolino &lt;<a href=3D"mailto:cmaiolino@redhat.com" target=3D"_blan=
k">cmaiolino@redhat.com</a>&gt; wrote:<br>
<br>
&gt; On Wed, Sep 01, 2021 at 02:40:57PM +0200, Daniel Kiper wrote:<br>
&gt; &gt; CC-ing Javier...<br>
&gt; &gt; <br>
&gt; &gt; On Mon, Aug 30, 2021 at 01:48:50PM +0200, Carlos Maiolino wrote:<=
br>
&gt; &gt; &gt; Hi.<br>
&gt; &gt; &gt; On Mon, Aug 30, 2021 at 11:18:31AM +0200, Erwan Velu wrote:<=
br>
&gt; &gt; &gt; &gt;=C2=A0 =C2=A0 Good day list,<br>
&gt; &gt; &gt; &gt;=C2=A0 =C2=A0 Le jeu. 26 ao=C3=BBt 2021 =C3=A0 15:26, Ca=
rlos Maiolino<br>
&gt; &gt; &gt; &gt; &lt;[1]<a href=3D"mailto:cmaiolino@redhat.com" target=
=3D"_blank">cmaiolino@redhat.com</a>&gt; a =C3=A9crit :<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 [..]<br>
&gt; &gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0 Thanks for spotting this!<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt;=C2=A0 =C2=A0 I&#39;m adding the maintainers in CC. Carl=
os who commit the<br>
&gt; &gt; &gt; &gt; patch I&#39;m fixing, agreed on the content.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; I didn&#39;t test the patch itself yet, but I&#39;ve reprodu=
ced the<br>
&gt; &gt; &gt; issue. I was quite sure I had tested this patch on a V4 fs, =
but<br>
&gt; &gt; &gt; looks like I miscalculated the sizing. Thanks again. I&#39;l=
l try to<br>
&gt; &gt; &gt; test the patch here asap.<br>
&gt; &gt; <br>
&gt; &gt; Did you test this patch? If yes may I add your Tested-by to it?<b=
r>
&gt; <br>
&gt; Yup, patch works fine, just finished testing it, I was just trying to<=
br>
&gt; understand where/why I miscalculated the inode size on V4<br>
&gt; filesystems, and the reason was the same why Erwan split the<br>
&gt; last/first members of inode v2/v3 in two different unused structs.<br>
&gt; <br>
&gt; Feel free to add to the patch:<br>
&gt; <br>
&gt; Tested-by: Carlos Maiolino &lt;<a href=3D"mailto:cmaiolino@redhat.com"=
 target=3D"_blank">cmaiolino@redhat.com</a>&gt;<br>
<br>
It looks like the xfs_test test succeeds with tag grub-2.06-rc1a, fails<br>
with tag grub-2.06, and succeeds with current master. Yes, as expected.<br>
However, what this tells me is that no &quot;make check&quot; tests were do=
ne<br>
before finalizing the 2.06 release. I was under the impression that that<br=
>
was part of the release procedure. If its not, it would seem that we&#39;re=
<br>
not using the tests at a time when they would have the most impact.<br>
<br>
It is my understanding that we have travis-ci tests that get run (at<br>
some point?), however they are only build tests and so would not have<br>
caught this. It was precisely this scenario that I hoped to avoid by<br>
doing more thorough continuous integration, which runs the extensive<br>
array of &quot;make check&quot; tests, when I submitted the Gitlab-CI patch=
<br>
series (which would&#39;ve caught this automatically if it had been merged)=
.<br>
To me this scenario is the poster child for taking action on this<br>
front. Can we make this a priority?<br>
<br></blockquote></div><div class=3D"gmail_quote"><br></div><div class=3D"g=
mail_quote">That also triggers to me the question of the difficulty to make=
 a release.</div><div class=3D"gmail_quote">I&#39;m pretty new to this proj=
ect but from my other experiences, I&#39;m missing what prevents doing a st=
able branch per release to perform critical updates on them.</div><div clas=
s=3D"gmail_quote">I&#39;m a big fan of how the Linux kernel manages this: o=
nce the commit is merged in master, it can be backported into the stable br=
anches if the patch makes sense.</div><div class=3D"gmail_quote">Then, the =
stable branch can be released whenever it makes sense.</div><div class=3D"g=
mail_quote">This increases the maintenance burden (but can be delegated to =
dedicated people)=C2=A0 but gives users the insurance of having an up to da=
te &amp; secured product.</div><div class=3D"gmail_quote"><br></div><div cl=
ass=3D"gmail_quote">This topic was probably already addressed or questioned=
 by the past soplease receive this as a simple questioning and not a straig=
ht criticism of the project maintenance.<br></div></div>

--00000000000020d31e05cb7864c0--

