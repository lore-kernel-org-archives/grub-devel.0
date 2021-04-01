Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lRlvF-0001eb-Kz
	for mharc-grub-devel@gnu.org; Wed, 31 Mar 2021 21:14:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43188)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <roman@zededa.com>) id 1lRlnK-0007zS-VY
 for grub-devel@gnu.org; Wed, 31 Mar 2021 21:06:46 -0400
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835]:45636)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <roman@zededa.com>) id 1lRlnG-0000M7-If
 for grub-devel@gnu.org; Wed, 31 Mar 2021 21:06:46 -0400
Received: by mail-qt1-x835.google.com with SMTP id u8so369628qtq.12
 for <grub-devel@gnu.org>; Wed, 31 Mar 2021 18:06:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zededa.com; s=google;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=I4XnTBqWaNHfJM0uifctrfC1GtW1564zJxX4MuGrMVI=;
 b=j4JCaWgTgHeE9hNCyf3zLgLl3NZvmOoLiw4Ep/EC6ix7jX0/TAzMjB+byX+ZGjleg1
 tlNWElFHsnba0WSpmSvZVrmBUBLfaeYKGv3Mc8ilJN6xtyu/5Jt9XvWQbvt0PXJpvx95
 jYOogg0fpdsx6ZmBvcrEa70SERHP4L6GMG4AQZm3ejWOFjLPGEy9gTUj76prrx6RccTT
 a14OEn6o3qJwbyRWZT5BJw5TUimbm3lXCtkhpPKCKJeEGZCB9w/T8Qp+ybP9yht/6RBD
 B4DlodB28DAGjJVdFlWDy4P57Yb3RaWiE+gTVk08iOh92euQ/XYTWh8wKOGJHUsDQkId
 rBlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=I4XnTBqWaNHfJM0uifctrfC1GtW1564zJxX4MuGrMVI=;
 b=Ci7Pu6zNL2knk9cZ2DokmEjzal7+6IkqTPAs0l01DYDZbB9/lqty1dWnngbdwPdx43
 gaSa3BhBm/sUsJ8eEmxAxosWUslZz6bBNcQ+LU5payOhdI5eq7BLFE/htX8uNCGq7c/5
 yY3sOGMeJ9IPXLIfWPuvY4VmFpACTCD4HzHuMqSu6v46X5r66Tuj3C0YjO601laAIlXz
 GT1cusHsSVUjc2gzLNfSV0Vugqz9NFaEdWDLO50jKbV78N3Xv/LC4WJQXd2Ugv2K68il
 Qum6B4LHnvNWPb/7674JyemI0dWwxMCsrjYuENNwXo6M2G9pecUUxDKu7fxz2FxahzUT
 wrdg==
X-Gm-Message-State: AOAM532BW5HAx7Bq+0kBDsnCHwM0R7FultswiKDjlPe3UQUheC8bbVFp
 dPWApiZD7LYuOnrtBGLWXg6Fdi87sDhto1Na6eo2vg==
X-Google-Smtp-Source: ABdhPJwGa4irE89lKL5j7+qT7fRWuH62QG8dMMrr/BtnompBjfBQ5fQ3cVmy8GlUz5hnj8n23BMFDOCaDyC0diXaLjY=
X-Received: by 2002:ac8:1093:: with SMTP id a19mr5064689qtj.365.1617239197376; 
 Wed, 31 Mar 2021 18:06:37 -0700 (PDT)
MIME-Version: 1.0
References: <CAMmSBy8Wpwgj3V0U8OhsZCgyAxOjTeHDMt-Vw+om1koopmxTsg@mail.gmail.com>
 <23baec07-a3ae-949a-a1fb-09100efd53e5@citrix.com>
In-Reply-To: <23baec07-a3ae-949a-a1fb-09100efd53e5@citrix.com>
From: Roman Shaposhnik <roman@zededa.com>
Date: Wed, 31 Mar 2021 18:06:31 -0700
Message-ID: <CAMmSBy96=FwR0zZy199e0YhFefgZj_PFOMiaB2nKjqdQvKufow@mail.gmail.com>
Subject: Re: multiboot2 and module2 boot issues via GRUB2
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: Xen-devel <xen-devel@lists.xenproject.org>, grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000e0809d05beded750"
Received-SPF: pass client-ip=2607:f8b0:4864:20::835;
 envelope-from=roman@zededa.com; helo=mail-qt1-x835.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 31 Mar 2021 21:14:53 -0400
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
X-List-Received-Date: Thu, 01 Apr 2021 01:06:47 -0000

--000000000000e0809d05beded750
Content-Type: text/plain; charset="UTF-8"

Hi Andrew!

first of all -- thanks for pointing me in the right direction. So after
reading relevant sources: comments inline.

On Tue, Mar 30, 2021 at 12:08 PM Andrew Cooper <andrew.cooper3@citrix.com>
wrote:

> On 30/03/2021 19:28, Roman Shaposhnik wrote:
> > Hi!
> >
> > seems like I've run into an issue with multiboot2 and module2
> > commands that I can't quite explain. Since it may be something
> > super simply and silly -- I wanted to reach out here before I do
> > a GRUB/Xen/LK source deepdive.
> >
> > So here's the deal: whenever I boot straight up Linux kernel
> > I can do the following sequence of commands:
> >    linux /kernel
> >    initrd foo.cpio.gz bar.cpio.gz
> > and have linux kernel effectively stack content of bar.cpio.gz
> > on top of foo.cpio.gz and present a unified initramfs that way.
> >
> > I'm trying to replicate it with Xen, but:
> >      multiboot2 /boot/xen.gz
> >      module2 /kernel
> >      module2 foo.cpio.gz
> >      module2 bar.cpio.gz
> > only seems to be picking up foo.cpio.gz
> >
> > Has anyone run into this issue before?
>
> I can explain why that happens.  Not sure if it counts as a feature, bug
> or mis-expectation, but CC'ing grub-devel for their input.
>
> The initrd command is presumably concatenating those two files together
> in memory, and presenting Linux a single initrd pointer.
>

It is indeed what seems to be happening.


> For the module2 example, you're putting 3 distinct files in memory, and
> giving Xen a list 3 modules.
>

And that is also correct -- nothing like that is possible with modules.
Kernel actually needs to be aware of them. So the question then
becomes...


> Xen is capable of taking various things via modules, such as an
> XSM/Flask policy, or microcode, so has logic to identify these if
> present and separate them from "other stuff".  However, there is a
> hardcoded expectation that the first module is the dom0 kernel, and the
> next unrecognised module, if present, is *the* initrd.

I expect that Xen isn't handing bar.cpio.gz on to dom0, but I'm not sure
> whether passing two distinct initrd-like-things to Linux is even possible.
>
> What you presumably want is some `initrd` side effect in Grub so you can
> write `module2 foo.cpio.gz bar.cpio.gz` and have it concatenate things
> together in memory and present one MB2 module, but I suspect that exact
> syntax might be ambiguous with command line handling.  I have no idea
> whether such a command currently exists.
>

...I guess there's no mechanism out-of-the box to achieve what I want?

And the obvious next question: is my EVE usecase esoteric enough that
I should just go ahead and do a custom GRUB patch or is there a more
general interest in this?

Thanks,
Roman.

--000000000000e0809d05beded750
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr">Hi Andrew!<div><br></div=
><div>first of all -- thanks for pointing me in the right direction. So aft=
er reading relevant sources: comments inline.</div></div><br><div class=3D"=
gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Mar 30, 2021 at =
12:08 PM Andrew Cooper &lt;<a href=3D"mailto:andrew.cooper3@citrix.com">and=
rew.cooper3@citrix.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,2=
04);padding-left:1ex">On 30/03/2021 19:28, Roman Shaposhnik wrote:<br>
&gt; Hi!<br>
&gt;<br>
&gt; seems like I&#39;ve run into an issue with multiboot2=C2=A0and module2=
<br>
&gt; commands that I can&#39;t quite explain. Since it may be something<br>
&gt; super simply and silly -- I wanted to reach out here before I do<br>
&gt; a GRUB/Xen/LK source deepdive.<br>
&gt;<br>
&gt; So here&#39;s the deal: whenever I boot straight up Linux kernel<br>
&gt; I can do the following sequence of commands:<br>
&gt; =C2=A0 =C2=A0linux /kernel<br>
&gt; =C2=A0 =C2=A0initrd foo.cpio.gz bar.cpio.gz<br>
&gt; and have linux kernel effectively stack content of bar.cpio.gz<br>
&gt; on top of foo.cpio.gz and present a unified initramfs that way.<br>
&gt;<br>
&gt; I&#39;m trying to replicate it with Xen, but:<br>
&gt; =C2=A0 =C2=A0 =C2=A0multiboot2 /boot/xen.gz<br>
&gt; =C2=A0 =C2=A0 =C2=A0module2 /kernel<br>
&gt; =C2=A0 =C2=A0 =C2=A0module2 foo.cpio.gz<br>
&gt; =C2=A0 =C2=A0 =C2=A0module2 bar.cpio.gz<br>
&gt; only seems to be picking up foo.cpio.gz<br>
&gt;<br>
&gt; Has anyone run into this=C2=A0issue before?<br>
<br>
I can explain why that happens.=C2=A0 Not sure if it counts as a feature, b=
ug<br>
or mis-expectation, but CC&#39;ing grub-devel for their input.<br>
<br>
The initrd command is presumably concatenating those two files together<br>
in memory, and presenting Linux a single initrd pointer.<br></blockquote><d=
iv><br></div><div>It is indeed what seems to be happening.</div><div>=C2=A0=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;b=
order-left:1px solid rgb(204,204,204);padding-left:1ex">
For the module2 example, you&#39;re putting 3 distinct files in memory, and=
<br>
giving Xen a list 3 modules.<br></blockquote><div><br></div><div>And that i=
s also correct -- nothing like that is possible with modules.</div><div>Ker=
nel actually needs to be aware of them. So the question then</div><div>beco=
mes...</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1=
ex">
Xen is capable of taking various things via modules, such as an<br>
XSM/Flask policy, or microcode, so has logic to identify these if<br>
present and separate them from &quot;other stuff&quot;.=C2=A0 However, ther=
e is a<br>
hardcoded expectation that the first module is the dom0 kernel, and the<br>
next unrecognised module, if present, is *the* initrd.=C2=A0</blockquote><b=
lockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex">I expect that Xen isn&#39;t=
 handing bar.cpio.gz on to dom0, but I&#39;m not sure<br>
whether passing two distinct initrd-like-things to Linux is even possible.<=
br>
<br>
What you presumably want is some `initrd` side effect in Grub so you can<br=
>
write `module2 foo.cpio.gz bar.cpio.gz` and have it concatenate things<br>
together in memory and present one MB2 module, but I suspect that exact<br>
syntax might be ambiguous with command line handling.=C2=A0 I have no idea<=
br>
whether such a command currently exists.<br></blockquote><div><br></div><di=
v><div>...I guess there&#39;s no mechanism out-of-the box to achieve=C2=A0w=
hat I want?</div><div></div></div><div>=C2=A0</div><div>And the obvious nex=
t question: is my EVE usecase esoteric enough that</div><div>I should just =
go ahead and do a custom=C2=A0GRUB patch or is there a more</div><div>gener=
al interest in this?</div><div><br></div><div>Thanks,<br>Roman.</div></div>=
</div></div>

--000000000000e0809d05beded750--

