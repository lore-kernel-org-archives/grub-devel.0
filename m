Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lTpe7-0007w7-Ag
	for mharc-grub-devel@gnu.org; Tue, 06 Apr 2021 13:37:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44462)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <roman@zededa.com>) id 1lTpe5-0007tb-N0
 for grub-devel@gnu.org; Tue, 06 Apr 2021 13:37:45 -0400
Received: from mail-qv1-xf2d.google.com ([2607:f8b0:4864:20::f2d]:44729)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <roman@zededa.com>) id 1lTpdx-0004bq-Py
 for grub-devel@gnu.org; Tue, 06 Apr 2021 13:37:45 -0400
Received: by mail-qv1-xf2d.google.com with SMTP id o11so3319869qvh.11
 for <grub-devel@gnu.org>; Tue, 06 Apr 2021 10:37:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zededa.com; s=google;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=bfQHUU/Sr/PnCTN0LARQB8ZFDFD0VEfnBYa9ZmZwT5s=;
 b=iPWJ6xoEaJuBtRua/7FTtMl2ybMudrkpxfilPFI159dU6BurVnVuLMAlYe0o7MXgoc
 AO7hTeFteKDeKeGnBmj9JZz7kHBFmR01xJZCFJKApoKsGbw+Y+6jaI4DcXeVUMzYN57g
 JCX0N/CZmdKSuDNtA6OoiucgNCVdu0X3fWnaXSMaBtxVFx5lc7UySOfcbeqkfuYMoI0I
 Tefwd7XbVnI5k6lKshBn43//uVRWD2Lg4PxQy1sdH6x6+GJE2h+U6kGCCh4q4vQhaSBD
 hnqECuagXX45zPUfKxPd8i8DEPsU47sX5m2AeGsQT6fwACk30KjT0FeicT6l5bD2tClb
 IbNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=bfQHUU/Sr/PnCTN0LARQB8ZFDFD0VEfnBYa9ZmZwT5s=;
 b=om4ele3QO0P8IEumHkS8Hphaschmes22aGy8z/+q+e5cdWafG8ndZI0REjltfHo2jZ
 Mvuf9bg0rgumG0o1mtkohD8J3c8U9ALoXSZ53shl+9/0leOuTn6mvHgWmpcMzH7Ki6x7
 05DX3Ug2H7idcKASO1vBXlO7M4n84NRXY7kpL3iNdIHhCTixwktReMRFQviSyPm/j2I6
 9+/nx8Zv4SBaAuM3GeZvllE184ZmYJyu1orky21/lneTmEJTOcUQVDX9/tTGfNtiZBAE
 N/sY8iQFtcrlutDA5Pm/Qw7hvhkm4/87esW2FWzEj/N9S/YRyYj4SvoDy7TejBA57U5F
 X+Rg==
X-Gm-Message-State: AOAM532GgBxiw9DThKdSjMTnx/D8k76GFTdAO94JQo/gd+ohccHnHdgn
 wG340v7Kpi/UIK+BnEbLcSyZbz+wMZktRyGK1DhyoQ==
X-Google-Smtp-Source: ABdhPJx6OWoaFmyWmzSaFypWS88s8ThVXrz5lUFVpGKyQ2uP81mRrIJ3PwHM2O2gvOFyJ6BTtKTy1ScoOxe76qlttd4=
X-Received: by 2002:a0c:f702:: with SMTP id w2mr29977785qvn.0.1617730653937;
 Tue, 06 Apr 2021 10:37:33 -0700 (PDT)
MIME-Version: 1.0
References: <CAMmSBy8Wpwgj3V0U8OhsZCgyAxOjTeHDMt-Vw+om1koopmxTsg@mail.gmail.com>
 <23baec07-a3ae-949a-a1fb-09100efd53e5@citrix.com>
 <CAMmSBy96=FwR0zZy199e0YhFefgZj_PFOMiaB2nKjqdQvKufow@mail.gmail.com>
 <b5ed3a53-5152-aba1-820d-ccab72a82c61@suse.com>
 <YGWH89ubVe104Tnl@Air-de-Roger>
 <a8c7fb60-7a95-1a99-4005-b04bcac4c2be@citrix.com>
 <f800ac60-7d49-fa08-ca8d-1c75408dd2de@suse.com>
In-Reply-To: <f800ac60-7d49-fa08-ca8d-1c75408dd2de@suse.com>
From: Roman Shaposhnik <roman@zededa.com>
Date: Tue, 6 Apr 2021 10:37:25 -0700
Message-ID: <CAMmSBy910nvfYPn-V_MdtP_S8=LQbmcgb_gx1Gyz2qwEx3gufQ@mail.gmail.com>
Subject: Re: multiboot2 and module2 boot issues via GRUB2
To: Jan Beulich <jbeulich@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Xen-devel <xen-devel@lists.xenproject.org>, 
 grub-devel@gnu.org, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@citrix.com>
Content-Type: multipart/alternative; boundary="000000000000f8733905bf51441c"
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2d;
 envelope-from=roman@zededa.com; helo=mail-qv1-xf2d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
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
X-List-Received-Date: Tue, 06 Apr 2021 17:37:45 -0000

--000000000000f8733905bf51441c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Apr 6, 2021 at 1:19 AM Jan Beulich <jbeulich@suse.com> wrote:

> On 01.04.2021 21:43, Andrew Cooper wrote:
> > On 01/04/2021 09:44, Roger Pau Monn=C3=A9 wrote:
> >> On Thu, Apr 01, 2021 at 09:31:07AM +0200, Jan Beulich wrote:
> >>> On 01.04.2021 03:06, Roman Shaposhnik wrote:
> >>>> And the obvious next question: is my EVE usecase esoteric enough tha=
t
> >>>> I should just go ahead and do a custom GRUB patch or is there a more
> >>>> general interest in this?
> >>> Not sure if it ought to be a grub patch - the issue could as well
> >>> be dealt with in Xen, by concatenating modules to form a monolithic
> >>> initrd.
> >> I would rather have it done in the loader than Xen, mostly because
> >> it's a Linux boot specific format, and hence I don't think Xen should
> >> have any knowledge about it.
> >>
> >> If it turns out to be impossible to implement on the loader side we
> >> should consider doing it in Xen, but that's not my first option.
> >
> > Concatenating random things which may or may not be initrds is
> > absolutely not something Xen should do.  We don't have enough context t=
o
> > do it safely/sensibly.
>
> Well, I wasn't suggesting anywhere to concatenate random things.
> Instead I was envisioning a command line option giving us the
> context we need (e.g. "initrd=3D3+5").
>

That's actually not a bad idea at all -- I may look into how feasible it
would
be to add on Xen side. GRUB side is trivial (but I'm not sure upstream folk=
s
would take it).

Thanks,
Roman.

--000000000000f8733905bf51441c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Tue, Apr 6, 2021 at 1:19 AM Jan Beulic=
h &lt;<a href=3D"mailto:jbeulich@suse.com">jbeulich@suse.com</a>&gt; wrote:=
<br></div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);paddin=
g-left:1ex">On 01.04.2021 21:43, Andrew Cooper wrote:<br>
&gt; On 01/04/2021 09:44, Roger Pau Monn=C3=A9 wrote:<br>
&gt;&gt; On Thu, Apr 01, 2021 at 09:31:07AM +0200, Jan Beulich wrote:<br>
&gt;&gt;&gt; On 01.04.2021 03:06, Roman Shaposhnik wrote:<br>
&gt;&gt;&gt;&gt; And the obvious next question: is my EVE usecase esoteric =
enough that<br>
&gt;&gt;&gt;&gt; I should just go ahead and do a custom GRUB patch or is th=
ere a more<br>
&gt;&gt;&gt;&gt; general interest in this?<br>
&gt;&gt;&gt; Not sure if it ought to be a grub patch - the issue could as w=
ell<br>
&gt;&gt;&gt; be dealt with in Xen, by concatenating modules to form a monol=
ithic<br>
&gt;&gt;&gt; initrd.<br>
&gt;&gt; I would rather have it done in the loader than Xen, mostly because=
<br>
&gt;&gt; it&#39;s a Linux boot specific format, and hence I don&#39;t think=
 Xen should<br>
&gt;&gt; have any knowledge about it.<br>
&gt;&gt;<br>
&gt;&gt; If it turns out to be impossible to implement on the loader side w=
e<br>
&gt;&gt; should consider doing it in Xen, but that&#39;s not my first optio=
n.<br>
&gt; <br>
&gt; Concatenating random things which may or may not be initrds is<br>
&gt; absolutely not something Xen should do.=C2=A0 We don&#39;t have enough=
 context to<br>
&gt; do it safely/sensibly.<br>
<br>
Well, I wasn&#39;t suggesting anywhere to concatenate random things.<br>
Instead I was envisioning a command line option giving us the<br>
context we need (e.g. &quot;initrd=3D3+5&quot;).<br></blockquote><div><br><=
/div><div>That&#39;s actually not a bad idea at all -- I may look into how =
feasible it would</div><div>be to add on Xen side. GRUB side is trivial (bu=
t I&#39;m not sure upstream folks</div><div>would take it).</div><div><br><=
/div><div>Thanks,<br>Roman.=C2=A0</div></div></div>

--000000000000f8733905bf51441c--

