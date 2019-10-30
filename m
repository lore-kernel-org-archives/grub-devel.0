Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iPoI6-0000SH-1j
	for mharc-grub-devel@gnu.org; Wed, 30 Oct 2019 09:45:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50520)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1iPoI2-0000Ro-MO
 for grub-devel@gnu.org; Wed, 30 Oct 2019 09:45:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1iPoI1-0005y7-ET
 for grub-devel@gnu.org; Wed, 30 Oct 2019 09:45:34 -0400
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:40241)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1iPoI1-0005oz-6o
 for grub-devel@gnu.org; Wed, 30 Oct 2019 09:45:33 -0400
Received: by mail-ed1-x544.google.com with SMTP id p59so1771577edp.7
 for <grub-devel@gnu.org>; Wed, 30 Oct 2019 06:45:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=un554PSQ8wWOZV//VKboI/nkI/echXuSl5lsa7pEkRQ=;
 b=W69kDabGrkrOJKoviYNiD8o88QShwkLkHxoYDQkTLYL2SNMx9rM+V/sjji71oqrUFI
 hQ+leN6jcvzb6OifgVX1o27zt6mYsD83jxscOfJFR/88as0RrNynxUlp+1tXqQF8YneL
 2YoBtxVlOiqZSveen9oxRgqJLfb5j0S0GXNJAHlGXdkSZSxFp1HZtFbFv+WSsT/oqYnQ
 IQbw17MZ4fRrEReWlExoNnF9TXcORnFLOAOgmxbnpMWh9s4RQ0D8J1hZEG9qDsUmRDFq
 Lrx6msJXvshBs4SyN1n+8k/JXJqQEbmMIT/SBDpp1fE2LIrKS2cXTbEZ53O1n3DxvMR3
 sq7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=un554PSQ8wWOZV//VKboI/nkI/echXuSl5lsa7pEkRQ=;
 b=hgGtF63dBgVuKgof7VUC0scivQm/thodJ1XiHeh/eSMCKvQdvog6i4VaPbOAPqj3+P
 7GVf4CQ88D6rAbFaPvG2LB50Zx1rvKR200reOG9BTSZ0Xp2VdIw4YSElE+6582yDRurM
 YcR6gToeJMxhTr65tqhs8MWRD/dtLoYlb4qSNMp94dDJivUz1GXa7biUNbXcIYBSN7pe
 FUK2H3Bdu83ESTZLw8YXAc7IrGm37Z+egLXGQE3Wl7v/l+WK0oxOPmAvwCBJAunLD3yy
 KNK8mRpj+18VaHhIhKnzB31UVIQ0hofJXnDBxl2Lxu7xNpcGEuwd78+CzeGC4asFtSp/
 +t9g==
X-Gm-Message-State: APjAAAVJ9x8rXAqAOQZW8b1ZDD2SGOP0xInH2ii4s/kKlaasBp6mi4t0
 SrVFJ2dCzHDN9Jmny6r4K4d9EXUlsdhJOcR1mtuU2ngXnvA=
X-Google-Smtp-Source: APXvYqwQpN+mNNolLbem2oyzO3LTuhdtL+ULRbQ9xqDQmZ96NeinbKQJGCcrMDdpD7DIR1alEQRYPLjBzHvRAwG/q4A=
X-Received: by 2002:a17:907:2139:: with SMTP id
 qo25mr9096413ejb.207.1572443131455; 
 Wed, 30 Oct 2019 06:45:31 -0700 (PDT)
MIME-Version: 1.0
References: <20191029141612.29488-1-javierm@redhat.com>
 <20191029141612.29488-5-javierm@redhat.com>
 <CAEaD8JOJXWuV+bBqK+ROjyKW3q-Hdc_nGHzDEfoEjs5=pRDUNw@mail.gmail.com>
 <8509c8d0-69f7-f207-e73b-47e666ebc7be@redhat.com>
In-Reply-To: <8509c8d0-69f7-f207-e73b-47e666ebc7be@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 30 Oct 2019 14:45:19 +0100
Message-ID: <CAEaD8JNcfawXb1esy+GKv0c-ueO_BaFuGyPPcGCh6EW_ukbi-g@mail.gmail.com>
Subject: Re: [PATCH v5 4/5] normal/main: Search for specific config files for
 netboot
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, 
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
Content-Type: multipart/alternative; boundary="00000000000047ab9b059620f21b"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::544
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
X-List-Received-Date: Wed, 30 Oct 2019 13:45:36 -0000

--00000000000047ab9b059620f21b
Content-Type: text/plain; charset="UTF-8"

We had a discussion with Daniel and agreed on following:
1) we accept the feature
2) we want to have an option to specify grub config file. And if this
option is present, the scanning would be disabled
3) to avoid multiple round-trips can we request all the possible files in
parallel?

On Wed, 30 Oct 2019, 11:40 Javier Martinez Canillas, <javierm@redhat.com>
wrote:

> Hello Vladimir,
>
> On 10/29/19 5:18 PM, Vladimir 'phcoder' Serbinenko wrote:
> > What is the problem with main grub.cfg just including the files based on
> > environment variables?
> >
>
> Do you mean having a grub.cfg that fetches the machine specific grub.cfg?
> i.e:
>
> configfile (tftp,$net_default_server)/EFI/BOOT/grub.cfg.$net_default_ip
>
> While is true that this could be done, is not ideal since then all the
> logic
> to determine which config file to fetch will have to be encoded into this
> first
> stage grub.cfg that will be downloaded by all the machines.
>
> This policy will have to be written as a GRUB config script instead of
> being in
> the installation server backend, that could just provide the machine
> specific
> config files using the suffixes convention introduced by this patch-set.
>
> And when managing a big fleet of machines the monolithic approach of
> having all
> this policy in a single grub.cfg file could be hard to maintain and error
> prone.
>
> As mentioned in the commit message, others bootloaders already support
> this. For
> example pxelinux and yaboot. So users migrating from pxelinux and yaboot
> to GRUB
> for PXE booting asked for this since they already have built
> infrastructure that
> rely on this feature.
>
> We have been carrying these patches since 2012 and our users expect this
> feature
> to be available for their network installation environments. I also think
> that's
> useful and gives GRUB feature parity with other bootloaders for network
> booting.
>
> Best regards,
> --
> Javier Martinez Canillas
> Software Engineer - Desktop Hardware Enablement
> Red Hat
>
>

--00000000000047ab9b059620f21b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">We had a discussion with Daniel and agreed on following:<=
div dir=3D"auto">1) we accept the feature</div><div dir=3D"auto">2) we want=
 to have an option to specify grub config file. And if this option is prese=
nt, the scanning would be disabled</div><div dir=3D"auto">3) to avoid multi=
ple round-trips can we request all the possible files in parallel?</div></d=
iv><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On =
Wed, 30 Oct 2019, 11:40 Javier Martinez Canillas, &lt;<a href=3D"mailto:jav=
ierm@redhat.com">javierm@redhat.com</a>&gt; wrote:<br></div><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">Hello Vladimir,<br>
<br>
On 10/29/19 5:18 PM, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; What is the problem with main grub.cfg just including the files based =
on<br>
&gt; environment variables?<br>
&gt;<br>
<br>
Do you mean having a grub.cfg that fetches the machine specific grub.cfg? i=
.e:<br>
<br>
configfile (tftp,$net_default_server)/EFI/BOOT/grub.cfg.$net_default_ip<br>
<br>
While is true that this could be done, is not ideal since then all the logi=
c<br>
to determine which config file to fetch will have to be encoded into this f=
irst<br>
stage grub.cfg that will be downloaded by all the machines.<br>
<br>
This policy will have to be written as a GRUB config script instead of bein=
g in<br>
the installation server backend, that could just provide the machine specif=
ic<br>
config files using the suffixes convention introduced by this patch-set.<br=
>
<br>
And when managing a big fleet of machines the monolithic approach of having=
 all<br>
this policy in a single grub.cfg file could be hard to maintain and error p=
rone.<br>
<br>
As mentioned in the commit message, others bootloaders already support this=
. For<br>
example pxelinux and yaboot. So users migrating from pxelinux and yaboot to=
 GRUB<br>
for PXE booting asked for this since they already have built infrastructure=
 that<br>
rely on this feature.<br>
<br>
We have been carrying these patches since 2012 and our users expect this fe=
ature<br>
to be available for their network installation environments. I also think t=
hat&#39;s<br>
useful and gives GRUB feature parity with other bootloaders for network boo=
ting.<br>
<br>
Best regards,<br>
-- <br>
Javier Martinez Canillas<br>
Software Engineer - Desktop Hardware Enablement<br>
Red Hat<br>
<br>
</blockquote></div>

--00000000000047ab9b059620f21b--

