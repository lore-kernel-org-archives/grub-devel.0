Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oPZCr-0000KH-G8
	for mharc-grub-devel@gnu.org; Sat, 20 Aug 2022 20:52:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57922)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangweilst@gmail.com>)
 id 1oPZCp-0000K8-I6
 for grub-devel@gnu.org; Sat, 20 Aug 2022 20:52:47 -0400
Received: from mail-yw1-x1133.google.com ([2607:f8b0:4864:20::1133]:45909)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangweilst@gmail.com>)
 id 1oPZCn-0000c1-Ir
 for grub-devel@gnu.org; Sat, 20 Aug 2022 20:52:47 -0400
Received: by mail-yw1-x1133.google.com with SMTP id
 00721157ae682-3246910dac3so208942687b3.12
 for <grub-devel@gnu.org>; Sat, 20 Aug 2022 17:52:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc;
 bh=8p+IPJ+UOS79AJouxJ9D2UBzbWWt0Dz/ThOxT1fZtOM=;
 b=hFpAe9Pq9xqWVGxqZdk8lSLjMnWa9Kqkr6kOoFGXveEaeGhwqbhZLQgKE347G8Ppkm
 4wq7M08H9X6qnSynqCak1a03G3Uqi8XGwsAKvilEwNNi9lVpArR9H9jlH60ngIfiJVus
 XetILjf1qWaHfhvmwkj+V8x63HeiEJhKg8vevvwXWW4itz+9Q3zrrnFyy8tk8Jf8UR/R
 EeWi0uKXfp8RiwOOHeTwr+yCWwTLLX5VAf1LB8dc9184tYe+bv1lWNUW7K/lv9gt02ug
 k2so86MNb0ScKW4zu31ciTqVbDtm432SsuG4aFSsHBx4ogbf3b6aMk5PCh+s0bMtOJN5
 TFew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc;
 bh=8p+IPJ+UOS79AJouxJ9D2UBzbWWt0Dz/ThOxT1fZtOM=;
 b=0Djy0BWJLwb738qFkWzMfDLATo2Szepfz5+hnANKGTbLG757XCyvQPxuASbSMinMGc
 1TX/hnt9HNAt/67bI6QgtFu5IDj1pef1zd5pyy78W8GwgSwmD61C5j9TkCFa0TlQ0uZW
 WT6CnqcPNfuycXsCD4GvqG/jAAjNsIPicSAzcK5I6dwDzBKXlorYbdqqRUZKdfTl3RHS
 XToYiPcYu54aFXcsdWxpvZ9Vyrf8SYOOcu55drD2qbLqovjbASUWVujQO5SmjWDQ8WII
 44Wza4FJeUuHfOAFlp64RfHbvAz1/v7S6qEQ7igiQr/zfRB5tFiAO3CvtqizN8zoaiQ6
 F+lA==
X-Gm-Message-State: ACgBeo2fEw6rPFFQiqV4Juye1VDZ2Pjlml/uoSl8j3hpmcDCxL9gT72V
 QGYeMgFy/aVHaiEQqli1ErInO2JsbF9JkfIWoLs=
X-Google-Smtp-Source: AA6agR595zVrMjiujtbdxOQfWdE/SnXmgQdX4+WQZpZ2ncCSF4k3ksJOIjVn3FX2p2OkMbp5wjbqr2MgbriIFRJYkXA=
X-Received: by 2002:a81:1946:0:b0:334:9d98:c562 with SMTP id
 67-20020a811946000000b003349d98c562mr13906906ywz.425.1661043163924; Sat, 20
 Aug 2022 17:52:43 -0700 (PDT)
MIME-Version: 1.0
References: <20220723112042.43157-1-zhangweilst@126.com>
 <20220803153305.heiwfxtmv74wwme2@tomti.i.net-space.pl>
 <CAOWMExzqWrJnRYGanTqAXeRbAQXD6PfzF5jUM-PdaqDJcc=37w@mail.gmail.com>
 <20220811171828.bvozp7vsoiqj2d2x@tomti.i.net-space.pl>
 <CAOWMExwKMQ8pXKDDH0gtvAPD+o=t79dFBAHpqWbjRfo3s=e6uA@mail.gmail.com>
 <20220820110048.z6c44vislr2gerfj@tomti.i.net-space.pl>
In-Reply-To: <20220820110048.z6c44vislr2gerfj@tomti.i.net-space.pl>
From: Wei Zhang <zhangweilst@gmail.com>
Date: Sun, 21 Aug 2022 08:52:33 +0800
Message-ID: <CAOWMExyV6BEaV=W0s56_+u-ZFmb5SWmxwHKmgN4qmEMmstu05w@mail.gmail.com>
Subject: Re: [PATCH V2] i386: Using 64-bit boot protocol for 64-bit linux
 kernel
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Wei Zhang <zhangweilst@126.com>
Content-Type: multipart/alternative; boundary="000000000000be0abd05e6b5bf0b"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1133;
 envelope-from=zhangweilst@gmail.com; helo=mail-yw1-x1133.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 21 Aug 2022 00:52:47 -0000

--000000000000be0abd05e6b5bf0b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Daniel Kiper <dkiper@net-space.pl>=E4=BA=8E2022=E5=B9=B48=E6=9C=8820=E6=97=
=A5 =E5=91=A8=E5=85=AD19:01=E5=86=99=E9=81=93=EF=BC=9A

> On Fri, Aug 12, 2022 at 01:39:42PM +0800, Wei Zhang wrote:
> > On Fri, Aug 12, 2022 at 1:18 AM Daniel Kiper <dkiper@net-space.pl>
> wrote:
> > > On Thu, Aug 04, 2022 at 11:07:30PM +0800, Wei Zhang wrote:
> > > > On Wed, Aug 3, 2022 at 11:33 PM Daniel Kiper <dkiper@net-space.pl>
> wrote:
> > > > > On Sat, Jul 23, 2022 at 07:20:43PM +0800, Wei Zhang wrote:
> > > > > > From: Wei Zhang <zhangweilst@gmail.com>
> > > > > >
> > > > > > Currently GRUB boots linux with 32-bit protocol for 64 bit
> kernel.
> > > > > > Thus if both GRUB and linux kernel are in 64-bit, we'll have to
> go
> > > > > > through 64-bit grub -> 32-bit boot protocol -> 64-bit kernel
> > > > > > transitions, and extra instructions have to be executed in the
> kernel.
> > > > > >
> > > > > > Since linux has long ago supported 64-bit boot protocol, we can
> take
> > > > > > advantage of that to directly boot to 64-bit kernel.
> > > > > >
> > > > > > To do this, first we determine whether the kernel is 64-bit by
> > > > > > xloadflags (since linux boot protocol 2.12), then we build the
> > > > > > identity-mapped page table required by the 64-bit kernel, and
> that's
> > > > > > it. The memory needed by the page table is allocated after the
> > > > > > protected kernel image proper.
> > > > > >
> > > > > > So if we're in 32-bit GRUB to boot a 64-bit kernel, the
> transition
> > > > > > will happen before handing over to the kernel, and if we're in
> 64-bit
> > > > > > GRUB, we don't have to go down to 32-bit and back to 64-bit. Th=
e
> > > > > > 32-bit kernel boot process will not be affected.
> > > > > >
> > > > > > Tested on my 64-bit machine and QEMU.
> > > > >
> > > > > Could you tell us what target and platform you configure for the
> GRUB?
> > > > > Or send us full GRUB configure command you use?
> > > >
> > > > Sure, I mainly focused on x86, and my configure command is:
> > > > ./configure --target=3Dx86_64 --with-platform=3Defi
> > >
> > > This is what I expected. I appreciate your work. Sadly this is not
> > > a direction which we are heading. So, I have to NAK your patch.
> >
> > That's OK. This is just a random thought I had when I was going
> > through the kernel boot code, and I'm happy that you took a look.
> >
> > > However,
> > > if you want to improve the EFI boot protocol in the GRUB please take
> > > a look at [1] and my comments starting at [2]. I would really want to
> > > see the patch set at [1] updated and at some point merged into the GR=
UB
> > > upstream.
> >
> > I haven't looked into it, but I'll take it if it's not too far beyond m=
y
> scope:)
>
> FYI, Ard reposted it [1].
>
> Daniel
>
> [1] https://lists.gnu.org/archive/html/grub-devel/2022-08/msg00187.html

<https://lists.gnu.org/archive/html/grub-devel/2022-08/msg00187.html>
>
Right, I saw it last night too, thanks.

--=20
Wei Zhang

--000000000000be0abd05e6b5bf0b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div><br></div><div><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gm=
ail_attr">Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@ne=
t-space.pl</a>&gt;=E4=BA=8E2022=E5=B9=B48=E6=9C=8820=E6=97=A5 =E5=91=A8=E5=
=85=AD19:01=E5=86=99=E9=81=93=EF=BC=9A<br></div><blockquote class=3D"gmail_=
quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-=
style:solid;padding-left:1ex;border-left-color:rgb(204,204,204)">On Fri, Au=
g 12, 2022 at 01:39:42PM +0800, Wei Zhang wrote:<br>
&gt; On Fri, Aug 12, 2022 at 1:18 AM Daniel Kiper &lt;<a href=3D"mailto:dki=
per@net-space.pl" target=3D"_blank">dkiper@net-space.pl</a>&gt; wrote:<br>
&gt; &gt; On Thu, Aug 04, 2022 at 11:07:30PM +0800, Wei Zhang wrote:<br>
&gt; &gt; &gt; On Wed, Aug 3, 2022 at 11:33 PM Daniel Kiper &lt;<a href=3D"=
mailto:dkiper@net-space.pl" target=3D"_blank">dkiper@net-space.pl</a>&gt; w=
rote:<br>
&gt; &gt; &gt; &gt; On Sat, Jul 23, 2022 at 07:20:43PM +0800, Wei Zhang wro=
te:<br>
&gt; &gt; &gt; &gt; &gt; From: Wei Zhang &lt;<a href=3D"mailto:zhangweilst@=
gmail.com" target=3D"_blank">zhangweilst@gmail.com</a>&gt;<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; Currently GRUB boots linux with 32-bit protocol fo=
r 64 bit kernel.<br>
&gt; &gt; &gt; &gt; &gt; Thus if both GRUB and linux kernel are in 64-bit, =
we&#39;ll have to go<br>
&gt; &gt; &gt; &gt; &gt; through 64-bit grub -&gt; 32-bit boot protocol -&g=
t; 64-bit kernel<br>
&gt; &gt; &gt; &gt; &gt; transitions, and extra instructions have to be exe=
cuted in the kernel.<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; Since linux has long ago supported 64-bit boot pro=
tocol, we can take<br>
&gt; &gt; &gt; &gt; &gt; advantage of that to directly boot to 64-bit kerne=
l.<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; To do this, first we determine whether the kernel =
is 64-bit by<br>
&gt; &gt; &gt; &gt; &gt; xloadflags (since linux boot protocol 2.12), then =
we build the<br>
&gt; &gt; &gt; &gt; &gt; identity-mapped page table required by the 64-bit =
kernel, and that&#39;s<br>
&gt; &gt; &gt; &gt; &gt; it. The memory needed by the page table is allocat=
ed after the<br>
&gt; &gt; &gt; &gt; &gt; protected kernel image proper.<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; So if we&#39;re in 32-bit GRUB to boot a 64-bit ke=
rnel, the transition<br>
&gt; &gt; &gt; &gt; &gt; will happen before handing over to the kernel, and=
 if we&#39;re in 64-bit<br>
&gt; &gt; &gt; &gt; &gt; GRUB, we don&#39;t have to go down to 32-bit and b=
ack to 64-bit. The<br>
&gt; &gt; &gt; &gt; &gt; 32-bit kernel boot process will not be affected.<b=
r>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; Tested on my 64-bit machine and QEMU.<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; Could you tell us what target and platform you configur=
e for the GRUB?<br>
&gt; &gt; &gt; &gt; Or send us full GRUB configure command you use?<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Sure, I mainly focused on x86, and my configure command is:<=
br>
&gt; &gt; &gt; ./configure --target=3Dx86_64 --with-platform=3Defi<br>
&gt; &gt;<br>
&gt; &gt; This is what I expected. I appreciate your work. Sadly this is no=
t<br>
&gt; &gt; a direction which we are heading. So, I have to NAK your patch.<b=
r>
&gt;<br>
&gt; That&#39;s OK. This is just a random thought I had when I was going<br=
>
&gt; through the kernel boot code, and I&#39;m happy that you took a look.<=
br>
&gt;<br>
&gt; &gt; However,<br>
&gt; &gt; if you want to improve the EFI boot protocol in the GRUB please t=
ake<br>
&gt; &gt; a look at [1] and my comments starting at [2]. I would really wan=
t to<br>
&gt; &gt; see the patch set at [1] updated and at some point merged into th=
e GRUB<br>
&gt; &gt; upstream.<br>
&gt;<br>
&gt; I haven&#39;t looked into it, but I&#39;ll take it if it&#39;s not too=
 far beyond my scope:)<br>
<br>
FYI, Ard reposted it [1].<br>
<br>
Daniel<br>
<br>
[1] <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2022-08/msg001=
87.html" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/archive=
/html/grub-devel/2022-08/msg00187.html</a></blockquote><blockquote class=3D=
"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;borde=
r-left-style:solid;padding-left:1ex;border-left-color:rgb(204,204,204)" dir=
=3D"auto"><a href=3D"https://lists.gnu.org/archive/html/grub-devel/2022-08/=
msg00187.html" rel=3D"noreferrer" target=3D"_blank"></a><br>
</blockquote></div></div>Right, I saw it last night too, thanks.<div><br></=
div>-- <br><div dir=3D"ltr" class=3D"gmail_signature" data-smartmail=3D"gma=
il_signature">Wei Zhang</div>

--000000000000be0abd05e6b5bf0b--

