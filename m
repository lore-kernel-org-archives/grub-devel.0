Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lTq32-00047R-O3
	for mharc-grub-devel@gnu.org; Tue, 06 Apr 2021 14:03:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51574)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <roman@zededa.com>) id 1lTq2w-00047F-A0
 for grub-devel@gnu.org; Tue, 06 Apr 2021 14:03:26 -0400
Received: from mail-qt1-x833.google.com ([2607:f8b0:4864:20::833]:33604)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <roman@zededa.com>) id 1lTq2s-000235-FV
 for grub-devel@gnu.org; Tue, 06 Apr 2021 14:03:25 -0400
Received: by mail-qt1-x833.google.com with SMTP id 1so11889404qtb.0
 for <grub-devel@gnu.org>; Tue, 06 Apr 2021 11:03:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zededa.com; s=google;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=uXOQHdoNbkPYHgW/BhybWZufm6QjZjyBs0RSbcQ92+c=;
 b=cah/k8LvmVI6szqS5zoIM7qXkf37FiujQrMKhKE0fDQYfd5KBF4+4t7tZkSwj6goi1
 TqpGxu01L276V1FkYtbfKmx6XW8ZNHRuo+IQ4o5kFqxtWn0BdzQTh2Mt41+xlKfPPqIe
 1BS+2+SNIIFYp968t+D3pWXUrazZMt2Wg50c1+pRpeq1VYBTeMXw8ElND4ijjbbRYS9s
 4gh20M50/faC2ISS57FOS/hNDAhUXME+jkzHtpQVsXrdMzxHxsOtlMLGPWj+ipVV4tkf
 SPfKhOWY2h3iU58fmVpf4P1QK65Z15arsNsmKBCT8V8LU4y/idMiSe2fGz9jYTCWZdY3
 bEQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=uXOQHdoNbkPYHgW/BhybWZufm6QjZjyBs0RSbcQ92+c=;
 b=fc/+JToekfSixXKQcV+jVUL8g0NGkP5Zg+/+SaGhBVHSWXwUToDxnpI0fqW1Wd3MgR
 AxZ2gmIP9qfOimbkFq6ugscmHr2EKyXsN4/Wk05JoJbY0rvKIimNDns2rb14CsXA9CuM
 yOIdmOPE4HCbncQKHw+Mv2NwqK1gnrPgTPKjIKO7DS/QcidwatoeZyXBen+wj5irDW5j
 VC22neUu8gCiVtpWa4gWm4Mc0hlcci0KqEeAutXVCZp9iaVaIShQtZZi8uVz/INLPkni
 j51c00RGFCipCFfQr+FT//3AjZEcieQrZShNevmx+xIfeFC7Vjt3geds7hC8PQWLKPZo
 R1cQ==
X-Gm-Message-State: AOAM531c6WM1V2xEF5pXOkvCDQvHCkU/R4HGcpxzVBGCBmioRjb4WycA
 PIhRuQeMj4/FoHZVIEOZGS8o02Ol91bJTmk19Szdzw==
X-Google-Smtp-Source: ABdhPJw1Ufm+2D7a320Wce9LADVSJtq0nqaLEh7x797LBFnO5XL3PX4W20TQM3ODPXZZwmy1isjomQvgwUzTRMyYGO8=
X-Received: by 2002:aed:32c6:: with SMTP id z64mr28709656qtd.77.1617732200309; 
 Tue, 06 Apr 2021 11:03:20 -0700 (PDT)
MIME-Version: 1.0
References: <CAMmSBy8Wpwgj3V0U8OhsZCgyAxOjTeHDMt-Vw+om1koopmxTsg@mail.gmail.com>
 <23baec07-a3ae-949a-a1fb-09100efd53e5@citrix.com>
 <CAMmSBy96=FwR0zZy199e0YhFefgZj_PFOMiaB2nKjqdQvKufow@mail.gmail.com>
 <b5ed3a53-5152-aba1-820d-ccab72a82c61@suse.com>
 <YGWH89ubVe104Tnl@Air-de-Roger>
 <a8c7fb60-7a95-1a99-4005-b04bcac4c2be@citrix.com>
 <f800ac60-7d49-fa08-ca8d-1c75408dd2de@suse.com>
 <f835e433-368c-b107-9963-9107d3432ce6@citrix.com>
In-Reply-To: <f835e433-368c-b107-9963-9107d3432ce6@citrix.com>
From: Roman Shaposhnik <roman@zededa.com>
Date: Tue, 6 Apr 2021 11:03:12 -0700
Message-ID: <CAMmSBy9w3VZpKdkSkpCAgDsRk0K24_Ssx-YvF9d_mpA8WetUkg@mail.gmail.com>
Subject: Re: multiboot2 and module2 boot issues via GRUB2
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: Jan Beulich <jbeulich@suse.com>, Xen-devel <xen-devel@lists.xenproject.org>,
 grub-devel@gnu.org, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@citrix.com>
Content-Type: multipart/alternative; boundary="0000000000002435f505bf51a182"
Received-SPF: pass client-ip=2607:f8b0:4864:20::833;
 envelope-from=roman@zededa.com; helo=mail-qt1-x833.google.com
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
X-List-Received-Date: Tue, 06 Apr 2021 18:03:26 -0000

--0000000000002435f505bf51a182
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Apr 6, 2021 at 10:51 AM Andrew Cooper <andrew.cooper3@citrix.com>
wrote:

> On 06/04/2021 09:19, Jan Beulich wrote:
> > On 01.04.2021 21:43, Andrew Cooper wrote:
> >> On 01/04/2021 09:44, Roger Pau Monn=C3=A9 wrote:
> >>> On Thu, Apr 01, 2021 at 09:31:07AM +0200, Jan Beulich wrote:
> >>>> On 01.04.2021 03:06, Roman Shaposhnik wrote:
> >>>>> And the obvious next question: is my EVE usecase esoteric enough th=
at
> >>>>> I should just go ahead and do a custom GRUB patch or is there a mor=
e
> >>>>> general interest in this?
> >>>> Not sure if it ought to be a grub patch - the issue could as well
> >>>> be dealt with in Xen, by concatenating modules to form a monolithic
> >>>> initrd.
> >>> I would rather have it done in the loader than Xen, mostly because
> >>> it's a Linux boot specific format, and hence I don't think Xen should
> >>> have any knowledge about it.
> >>>
> >>> If it turns out to be impossible to implement on the loader side we
> >>> should consider doing it in Xen, but that's not my first option.
> >> Concatenating random things which may or may not be initrds is
> >> absolutely not something Xen should do.  We don't have enough context =
to
> >> do it safely/sensibly.
> > Well, I wasn't suggesting anywhere to concatenate random things.
> > Instead I was envisioning a command line option giving us the
> > context we need (e.g. "initrd=3D3+5").
>
> That's a massive layering violation, and incredibly fragile to the order
> of lines in the boot stanza.
>

Don't have enough karma to argue Xen architectural side of things, but...


> Either fix it by using a single monolithic initrd, which has worked
> perfectly well for the past 2 decades
>

...just to point out the obvious here:  even Debian who can HARDLY be
blamed for tracking the bleeding edge has been recommending this
for quite some time:

https://wiki.debian.org/DebianInstaller/NetbootFirmware#The_Solution:_Add_F=
irmware_to_Initramfs
Obviously there's no way to do that with Xen today out of the box.

Now, you can turn around and say "well, how hard could it be to
concatenate?". That's fair. But it is also fair to point out that everytime
we do that we portray Xen as "not quite as user friendly as X" (and
this is, of course, pure perception -- but if we want users to stick
perception matters a lot).

Thanks,
Roman.

P.S. Curiously enough, saying that -- I'm undermining my own case -- it is
actually
*easier* for me to hack GRUB in EVE. But I felt like stating the obvious
anyway.

--0000000000002435f505bf51a182
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr">On Tue, Apr 6, 2021 at 1=
0:51 AM Andrew Cooper &lt;<a href=3D"mailto:andrew.cooper3@citrix.com">andr=
ew.cooper3@citrix.com</a>&gt; wrote:<br></div><div class=3D"gmail_quote"><b=
lockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex">On 06/04/2021 09:19, Jan Be=
ulich wrote:<br>
&gt; On 01.04.2021 21:43, Andrew Cooper wrote:<br>
&gt;&gt; On 01/04/2021 09:44, Roger Pau Monn=C3=A9 wrote:<br>
&gt;&gt;&gt; On Thu, Apr 01, 2021 at 09:31:07AM +0200, Jan Beulich wrote:<b=
r>
&gt;&gt;&gt;&gt; On 01.04.2021 03:06, Roman Shaposhnik wrote:<br>
&gt;&gt;&gt;&gt;&gt; And the obvious next question: is my EVE usecase esote=
ric enough that<br>
&gt;&gt;&gt;&gt;&gt; I should just go ahead and do a custom GRUB patch or i=
s there a more<br>
&gt;&gt;&gt;&gt;&gt; general interest in this?<br>
&gt;&gt;&gt;&gt; Not sure if it ought to be a grub patch - the issue could =
as well<br>
&gt;&gt;&gt;&gt; be dealt with in Xen, by concatenating modules to form a m=
onolithic<br>
&gt;&gt;&gt;&gt; initrd.<br>
&gt;&gt;&gt; I would rather have it done in the loader than Xen, mostly bec=
ause<br>
&gt;&gt;&gt; it&#39;s a Linux boot specific format, and hence I don&#39;t t=
hink Xen should<br>
&gt;&gt;&gt; have any knowledge about it.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; If it turns out to be impossible to implement on the loader si=
de we<br>
&gt;&gt;&gt; should consider doing it in Xen, but that&#39;s not my first o=
ption.<br>
&gt;&gt; Concatenating random things which may or may not be initrds is<br>
&gt;&gt; absolutely not something Xen should do.=C2=A0 We don&#39;t have en=
ough context to<br>
&gt;&gt; do it safely/sensibly.<br>
&gt; Well, I wasn&#39;t suggesting anywhere to concatenate random things.<b=
r>
&gt; Instead I was envisioning a command line option giving us the<br>
&gt; context we need (e.g. &quot;initrd=3D3+5&quot;).<br>
<br>
That&#39;s a massive layering violation, and incredibly fragile to the orde=
r<br>
of lines in the boot stanza.<br></blockquote><div><br></div><div>Don&#39;t =
have enough karma to argue Xen architectural side of things, but...</div><d=
iv>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0p=
x 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
Either fix it by using a single monolithic initrd, which has worked<br>
perfectly well for the past 2 decades<br></blockquote><div><br></div><div>.=
..just to point out the obvious here:=C2=A0 even Debian who can HARDLY be</=
div><div>blamed for tracking the bleeding edge has been recommending this</=
div><div>for quite some time:</div><div>=C2=A0 =C2=A0=C2=A0<a href=3D"https=
://wiki.debian.org/DebianInstaller/NetbootFirmware#The_Solution:_Add_Firmwa=
re_to_Initramfs">https://wiki.debian.org/DebianInstaller/NetbootFirmware#Th=
e_Solution:_Add_Firmware_to_Initramfs</a></div><div>Obviously there&#39;s n=
o way to do that with Xen today out of the box.</div><div><br></div><div>No=
w, you can turn around and say &quot;well, how hard could it be to</div><di=
v>concatenate?&quot;. That&#39;s fair. But it is also fair to point out tha=
t everytime</div><div>we do that we portray Xen as &quot;not quite as user =
friendly as X&quot; (and</div><div>this is, of course, pure perception -- b=
ut if we want users to stick</div><div>perception matters a lot).</div><div=
><br></div><div>Thanks,<br>Roman.</div><div><br></div><div>P.S. Curiously e=
nough, saying that -- I&#39;m undermining my own case -- it is actually</di=
v><div>*easier* for me to hack GRUB in EVE. But I felt like stating the obv=
ious anyway.</div></div></div></div>

--0000000000002435f505bf51a182--

