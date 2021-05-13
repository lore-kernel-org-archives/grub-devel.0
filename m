Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lh5dE-0005n0-EN
	for mharc-grub-devel@gnu.org; Thu, 13 May 2021 03:19:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50620)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w.proxy.m@gmail.com>)
 id 1lh5dD-0005mr-3V
 for grub-devel@gnu.org; Thu, 13 May 2021 03:19:39 -0400
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630]:36534)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <w.proxy.m@gmail.com>)
 id 1lh5dB-0002hx-3o; Thu, 13 May 2021 03:19:38 -0400
Received: by mail-pl1-x630.google.com with SMTP id a11so13892836plh.3;
 Thu, 13 May 2021 00:19:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:reply-to:from:date:message-id
 :subject:to:cc;
 bh=6fSneapIIhCqfFKxoCPET/sG8BNnGnmbVk8T5jrOzN4=;
 b=hFaHIQ/VUl4/afmvQuLH4jEDWcEvP16TI2N7flUDC/hFPY9sxJw5pOCeY8K+Wl29K6
 04lb2iadyLhiWya+NFO0kQYY64PWvqB1PiER/aoERK+sBOOCaa6lprsw+ISCxDNkiEms
 kUCwBVihTM1Z5R7lDn/IBDuNs33LKvmv7WIrB6SrlHQeZoJ0KtOu72YkKskypOBR0hp2
 mx6TCYh7yUvJgNCGWpTm6gWYGdyBEXsEvteT9IwXkr4G/Qc/J1Jhmq6vKKZmhy3fYyCf
 Mt9u8bJdCLDGvvz5ikSxMVDuF8HQ/EUoHF15ddaCY8fB7aQiDB1TLIznzgftxrlC2W3I
 NTKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:reply-to
 :from:date:message-id:subject:to:cc;
 bh=6fSneapIIhCqfFKxoCPET/sG8BNnGnmbVk8T5jrOzN4=;
 b=FATqXdtLCVYxIu4NxEfHcXSlsPFT+R7ScUPwS/ub28VM2rXFJb9A6A3vUOXJybo0pq
 T8cvkuBUaFHeka3uUO2EsoYGmjZCx455dO8Z6NML7FOnWmKst8ZxLzLF92ZfBEUE4P29
 DgX7/kYL/LNhwSLzgBh1dVBiS4/wWV0A+vKVHOSZvexUTbohM6b4l2jaXbGh4yQ7p4vv
 Q5dCDX8hgsYTHjDLER9BIluU9iozXraBJI/MuHzs9eNxBI91/XlbIW/06YhUfkM0CN/Q
 En3+86bg/cSDzUY+W33QiTVfwZa54oSu3ro20SA1LwMRXHBUydoRvpXfiMQT2CNbly3u
 264w==
X-Gm-Message-State: AOAM532TipNd3Z9dcr3YpZ8Wsr38p47wsOqNzEnIkAOdFDA9tA2sdNfN
 nODm1OsixmHiY0J6KTHMhWe4bP+R4dPLSsbE6m0=
X-Google-Smtp-Source: ABdhPJxUt0PnfPFSzGZNmQMgLCjWStWtRMsr7gvZg8lR9oHhWUDH3RLNySIgYa0OuZBrK98Xqpl0ci+gzI4FzRmG0xc=
X-Received: by 2002:a17:902:cec5:b029:ee:d673:8fd0 with SMTP id
 d5-20020a170902cec5b02900eed6738fd0mr38528591plg.59.1620890374241; Thu, 13
 May 2021 00:19:34 -0700 (PDT)
MIME-Version: 1.0
References: <CANTg=Qj3vMern005jEMmUs2dWvi0oJ9Y3aoS4ocsrD91KoXW5Q@mail.gmail.com>
 <20210426225630.113ee3d7@windsurf>
 <CANTg=Qig12wrSU2WUBPmXFkjSpmmTo1gfEn1x6rgDR8vTM-82g@mail.gmail.com>
 <20210428134409.24999483@windsurf>
 <CANTg=QhD4HgGRwiBf7YgSojeyV3ZgFQbiKVeih5zXYUbFC-ryw@mail.gmail.com>
In-Reply-To: <CANTg=QhD4HgGRwiBf7YgSojeyV3ZgFQbiKVeih5zXYUbFC-ryw@mail.gmail.com>
Reply-To: w.proxy.m@gmail.com
From: "Mikhail B. WproxyM" <w.proxy.m@gmail.com>
Date: Thu, 13 May 2021 10:19:23 +0300
Message-ID: <CANTg=QgM+1Q7p+npOMEe=w9dyfUoN0-zVOvSke2eBGmcay743w@mail.gmail.com>
Subject: Re: [Buildroot] boot/grub2: grub-core-build-fixes-for-i386 (grub-2.04
 + binutils-2.35.2 + pseudo-op .code64)
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@busybox.net, grub-devel@gnu.org, janneke@gnu.org
Content-Type: multipart/alternative; boundary="000000000000fa15c205c230f286"
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=w.proxy.m@gmail.com; helo=mail-pl1-x630.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 13 May 2021 07:19:39 -0000

--000000000000fa15c205c230f286
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

As expected, they do not want to include fix patch, because "The GRUB 2.04
release is a few years old."

--
Best regards, Mikhail B.


=D1=81=D1=80, 28 =D0=B0=D0=BF=D1=80. 2021 =D0=B3. =D0=B2 16:23, Mikhail B. =
WproxyM <w.proxy.m@gmail.com>:

> >What about having this patch submitted to upstream Grub ?
>
> Idea is nice, but I am not sure that it will work.
> The patch was already ignored some time before by grub2 developers,
> because it is not included in upstream. I will try.
>
> --
> Best regards, Mikhail B.
>
> =D1=81=D1=80, 28 =D0=B0=D0=BF=D1=80. 2021 =D0=B3. =D0=B2 14:44, Thomas Pe=
tazzoni <
> thomas.petazzoni@bootlin.com>:
> >
> > Hello Mikhail,
> >
> > On Wed, 28 Apr 2021 11:07:13 +0300
> > "Mikhail B. WproxyM" <w.proxy.m@gmail.com> wrote:
> >
> > > I have the build error, when building *from i686* to i686.
> > >
> > > You do not have the build error, when building *from x86-64* to i686.
> > > Looks like it is the reason.
> > >
> > > Grub2 developers do not run build tests under i386/i686. Even you do
> > > not run build tests under i686.
> >
> > I was worried the issue would be related from the difference of the
> > build machine architecture. In theory it shouldn't matter, as the file
> > being built is built with the cross-compiler, but it seems like there
> > is an actual difference.
> >
> > What about having this patch submitted to upstream Grub ?
> >
> > Best regards,
> >
> > Thomas
> > --
> > Thomas Petazzoni, co-owner and CEO, Bootlin
> > Embedded Linux and Kernel engineering
> > https://bootlin.com
>

--000000000000fa15c205c230f286
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>As expected, they do not want to include fix patch, b=
ecause &quot;The GRUB 2.04 release is a few years old.&quot;</div><br clear=
=3D"all"><div><div dir=3D"ltr" data-smartmail=3D"gmail_signature"><div dir=
=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr"><div><div dir=3D"ltr">=
<div><span style=3D"color:rgb(80,0,80)">--</span></div><div><span style=3D"=
color:rgb(80,0,80)">Best regards, Mikhail B.</span><br></div></div></div></=
div></div></div></div></div></div></div><br><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">=D1=81=D1=80, 28 =D0=B0=D0=BF=D1=80. =
2021 =D0=B3. =D0=B2 16:23, Mikhail B. WproxyM &lt;<a href=3D"mailto:w.proxy=
.m@gmail.com" target=3D"_blank">w.proxy.m@gmail.com</a>&gt;:<br></div><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:=
1px solid rgb(204,204,204);padding-left:1ex">&gt;What about having this pat=
ch submitted to upstream Grub ?<br>
<br>
Idea is nice, but I am not sure that it will work.<br>
The patch was already ignored some time before by grub2 developers,<br>
because it is not included in upstream. I will try.<br>
<br>
--<br>
Best regards, Mikhail B.<br>
<br>
=D1=81=D1=80, 28 =D0=B0=D0=BF=D1=80. 2021 =D0=B3. =D0=B2 14:44, Thomas Peta=
zzoni &lt;<a href=3D"mailto:thomas.petazzoni@bootlin.com" target=3D"_blank"=
>thomas.petazzoni@bootlin.com</a>&gt;:<br>
&gt;<br>
&gt; Hello Mikhail,<br>
&gt;<br>
&gt; On Wed, 28 Apr 2021 11:07:13 +0300<br>
&gt; &quot;Mikhail B. WproxyM&quot; &lt;<a href=3D"mailto:w.proxy.m@gmail.c=
om" target=3D"_blank">w.proxy.m@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; &gt; I have the build error, when building *from i686* to i686.<br>
&gt; &gt;<br>
&gt; &gt; You do not have the build error, when building *from x86-64* to i=
686.<br>
&gt; &gt; Looks like it is the reason.<br>
&gt; &gt;<br>
&gt; &gt; Grub2 developers do not run build tests under i386/i686. Even you=
 do<br>
&gt; &gt; not run build tests under i686.<br>
&gt;<br>
&gt; I was worried the issue would be related from the difference of the<br=
>
&gt; build machine architecture. In theory it shouldn&#39;t matter, as the =
file<br>
&gt; being built is built with the cross-compiler, but it seems like there<=
br>
&gt; is an actual difference.<br>
&gt;<br>
&gt; What about having this patch submitted to upstream Grub ?<br>
&gt;<br>
&gt; Best regards,<br>
&gt;<br>
&gt; Thomas<br>
&gt; --<br>
&gt; Thomas Petazzoni, co-owner and CEO, Bootlin<br>
&gt; Embedded Linux and Kernel engineering<br>
&gt; <a href=3D"https://bootlin.com" rel=3D"noreferrer" target=3D"_blank">h=
ttps://bootlin.com</a><br>
</blockquote></div></div>

--000000000000fa15c205c230f286--

