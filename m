Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3D4C9105F7BC
	for <grub-devel@archiver.kernel.org>; Fri, 13 Mar 2026 15:21:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w14Jm-0007Mr-P9; Fri, 13 Mar 2026 11:20:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w14JY-0007Gk-1C
 for grub-devel@gnu.org; Fri, 13 Mar 2026 11:20:39 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w14JU-0008J1-J2
 for grub-devel@gnu.org; Fri, 13 Mar 2026 11:20:35 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1773415230;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=KQ0foUYUJ+H5fROGblqedgpHzvRkTw0722vfsYQ5yC4=;
 b=iNA0IlnW8T19Fy1fgUZ3Tk/N4aTK6a/bzEFc3jlAYxAMMx8GuOXwRO5tROXF0ltrHdGGvE
 yXvOT0OXXF+U00ndx/QbXkO69Ji3dQBVnEKn9VlB6XojirRuF1efpXb8VDhGOH97gQLBLO
 S5KX/kZFGPabsNWUstoCc0D4Tuc06Xc=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-37-IGD34lvROMO6-_VuY6sjWQ-1; Fri, 13 Mar 2026 11:20:28 -0400
X-MC-Unique: IGD34lvROMO6-_VuY6sjWQ-1
X-Mimecast-MFC-AGG-ID: IGD34lvROMO6-_VuY6sjWQ_1773415227
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-8cd81c571a5so1354310685a.0
 for <grub-devel@gnu.org>; Fri, 13 Mar 2026 08:20:28 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1773415227; x=1774020027;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=KQ0foUYUJ+H5fROGblqedgpHzvRkTw0722vfsYQ5yC4=;
 b=GOQXEIqMEuFUe2hsgtR2eCenDViGxSCUl25BdXldEcDkUpAePQbaYK2BOP+BTTl8zE
 OU597o6ibhUwY8Ap94tZlXJKn4hhqrqPf9y9TwZ/BHsaQvB2icI48srKh6kYc04TUHrg
 5o0ipe3FA1bFbvzH1H/hzKVeak8E7Abdh9027R7i1xIGHtGe8qhXVCyMU0NM0W06pg18
 Q7eAsfh+vcjxZo9E6YGKHcIDCLFB0TRv+ZUQ7zSwOE5gLJYR4kWEHMO7+S6ftFDRDZ0/
 S0TBMsZG+pp8IywKKTEn5l+yIIoHLEYvHTzJh1pbsFXikpCI16OV28pX9q4zCEQp/jUT
 w3Xw==
X-Gm-Message-State: AOJu0YzTAU9eUF9FV2JLpurK7eUlJ0mrESf02HqU0ASL2qp8DblYl+6i
 yYSPVTTV/W1dVF3CiyALjEKWFJ6C9QYSTxcEAgyoqlKq3Nk+Gxyd+6edwqqvTsmMk6r0iiYOWd6
 7oc9O1SEMidXg+OVRZM00zlcSYTc7+d6xt5lTrUg9mBUBN5czCPZ7U/O5TIKuDJbNeZLrwMtzoN
 D9BR0PVrEcBIWwnGZalQU4SYNHSc0=
X-Gm-Gg: ATEYQzwnZzZp/+XyTQ3sxrHc1DL9fWHDANNURNI95jB69gYCzWWVze/o2+lHjZj11J+
 kLR4G3gDZ8Rcnrld+lPPcVh2U16zYBztzvlaoOLdmpG/Z6JuIgdXR2FcFo2SRqS4VZzYbVPDUfS
 gdAQXC0gq2AUAn/JM9zM1bjtZFdbtmP8syH+sHXd2VC9aBLe1SNvi1MWsaBYzJnsE2INv5KUgaw
 AsYXg==
X-Received: by 2002:a05:622a:54d:b0:509:2eca:c156 with SMTP id
 d75a77b69052e-50957d13821mr50461951cf.25.1773415227188; 
 Fri, 13 Mar 2026 08:20:27 -0700 (PDT)
X-Received: by 2002:a05:622a:54d:b0:509:2eca:c156 with SMTP id
 d75a77b69052e-50957d13821mr50461501cf.25.1773415226653; Fri, 13 Mar 2026
 08:20:26 -0700 (PDT)
MIME-Version: 1.0
References: <20260312163042.2189685-1-lsandova@redhat.com>
 <20260312163042.2189685-2-lsandova@redhat.com>
 <CA+04=DZOG5B6uPRF=zPmMj3bQZXtWdpc1vjE3jKquJvFrB7ACA@mail.gmail.com>
 <CACF7NTjk-AABw-Qt8D7HVSnR_aUjuybspUAUgbuQwTmUhYAGgQ@mail.gmail.com>
 <CA+04=DYuLDtV_TKsLzryEjG+zVtNFybK_wGUHO3e4AOT5Qu-Cw@mail.gmail.com>
In-Reply-To: <CA+04=DYuLDtV_TKsLzryEjG+zVtNFybK_wGUHO3e4AOT5Qu-Cw@mail.gmail.com>
Date: Fri, 13 Mar 2026 09:20:15 -0600
X-Gm-Features: AaiRm51a9yiHZ9MScQ999zTNXL_F4nIrqUWYqw1yGs7LmB5uQQ5o285q0WMCzfs
Message-ID: <CACF7NTgnbq=9AVszgET-p7MwwQ1AN4+pP368zvYjUV67wgbCiQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] MAINTAINERS: update new GRUB git repository and
 mailing list
To: Andrew Hamilton <adhamilt@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: VFfHqHHIY2utNqJS6Rx28faNNeEbp4saQw2pq1Sp7_4_1773415227
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.819,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.903, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============1673716223858314912=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1673716223858314912==
Content-Type: multipart/alternative; boundary="0000000000009fd2d2064ce968f1"

--0000000000009fd2d2064ce968f1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks Andrew for collecting all these names. We are in contact with most
of them, except Richard (whom I worked with previously) and Thomas.

The plan is to CC them on the incoming mail to make the transition as
smooth as possible..

Leo

On Thu, Mar 12, 2026 at 2:53=E2=80=AFPM Andrew Hamilton <adhamilt@gmail.com=
> wrote:

> For Buildroot it looks like they have a DEVELOPERS file in the root of th=
e
> repo (
> https://github.com/buildroot/buildroot/blob/master/DEVELOPERS
> ) and the following is associated with GRUB
> thomas.petazzoni@bootlin.com
>
> Yocto appears to have GRUB in the open embedded-core layer per:
>
> https://layers.openembedded.org/layerindex/branch/master/layer/openembedd=
ed-core/
> The maintainer is listed as
> richard.purdie@linuxfoundation.org
>
> For distros it appears Redhat is covered.
> Debian might be
> mate.kukri@canonical.com
>  Per
> https://salsa.debian.org/grub-team/grub/-/commits/master?ref_type=3DHEADS
>
> I saw something from Gentoo on this topic earlier so they seem covered
>
> For Suse I found maybe
> mchang@suse.com from
>
> https://build.opensuse.org/projects/openSUSE:Factory/packages/grub2/files=
/0001-00_header-Omit-loading-efi_uga-on-non-x86-EFI-platfo.patch?expand=3D1
>
>
> For Arch I found  eworm@archlinux.org
>  Per
> https://archlinux.org/packages/core/x86_64/grub/
>
> There are more variants I know but those are the biggest ones I could
> think of, but feel free to double check me.
>
> Thanks
> Andrew
>
> On Thu, Mar 12, 2026 at 2:00=E2=80=AFPM Leo Sandoval <lsandova@redhat.com=
> wrote:
>
>>
>>
>> On Thu, Mar 12, 2026 at 11:21=E2=80=AFAM Andrew Hamilton <adhamilt@gmail=
.com>
>> wrote:
>>
>>> Will this info be updated on the
>>> https://www.gnu.org/software/grub/
>>>  site?
>>>
>>
>> Yes, that is the plan. In fact, not just the above but also these
>>
>>
>> - ML https://www.gnu.org/software/grub/grub-mailinglist.html
>> - Bugs https://savannah.gnu.org/bugs/?group=3Dgrub/
>> - lore https://lore.kernel.org/grub-devel/
>>
>> These may take some time but volunteers are welcome to speed up the
>> process.
>>
>>
>>> Do you think this patch post will get the attention from all the key
>>> users of Grub (like distribution maintainers, Buildroot, Yocto, etc.) t=
o
>>> start planning to update their build tools to point to a new place?
>>>
>>
>> I do not think so.
>>
>> What do you think is the best way to reach the outside
>> distro/buildroot/YP community?
>>
>> BTW, We will send an email soon with migration details as mentioned in
>> the commit description.
>>
>>
>>>
>>> Will some pointer be left in place from the current Git and mailing lis=
t
>>> to the new location, and archive of the current list for future referen=
ce?
>>>
>>
>> Good points, I'm not sure of the best path but at least you pointed out
>> what is needed. Let me talk to the team about it.
>>
>>
>>>
>>> Thanks,
>>> Andrew
>>>
>>> On Thu, Mar 12, 2026 at 12:31=E2=80=AFPM Leo Sandoval via Grub-devel <
>>> grub-devel@gnu.org> wrote:
>>>
>>>> We are announcing the new place where the GRUB repository [1] will be
>>>> hosted
>>>> and its corresponding mailing list [2]. The repository at freedesktop
>>>> [1] would
>>>> become soon the upstream repository, so new contributions will need to
>>>> be done through merge-requests.
>>>>
>>>> The decision to migrate to a more modern repository system (freedeskto=
p
>>>> is
>>>> indeed a gitlab instance) is clear and based on several proposed
>>>> options, freedesktop turned out to be the best option. More
>>>> information about this migration is comming soon.
>>>>
>>>> [1] https://gitlab.freedesktop.org/gnu-grub/grub/
>>>> [2]
>>>> https://lists.freedesktop.org/postorius/lists/grub-devel.lists.freedes=
ktop.org/
>>>>
>>>> Signed-off-by: Marta Lewandowska <mlewando@redhat.com>
>>>> Signed-off-by: Leo Sandoval <lsandova@redhat.com>
>>>> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
>>>> ---
>>>>  MAINTAINERS | 10 ++++------
>>>>  1 file changed, 4 insertions(+), 6 deletions(-)
>>>>
>>>> diff --git a/MAINTAINERS b/MAINTAINERS
>>>> index eeef70f42f..2d7dcc2073 100644
>>>> --- a/MAINTAINERS
>>>> +++ b/MAINTAINERS
>>>> @@ -14,10 +14,9 @@ file to get more information how to properly report
>>>> this kind of bugs to
>>>>  the maintainers.
>>>>
>>>>  The GRUB development happens on the grub-devel mailing list [1]. The
>>>> latest
>>>> -GRUB source code is available at Savannah git repository [2].
>>>> -
>>>> -Users can ask for help on the help-grub mailing list [3].
>>>> +GRUB source code is available at freedesktop git repository [2].
>>>>
>>>> +Users can also ask for help on the same grub-devel mailing list [1].
>>>>
>>>>  List of past GRUB maintainers and people who strongly contributed to
>>>> the project
>>>>
>>>>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>>>> @@ -32,6 +31,5 @@ strongly contributed to the project:
>>>>    - Yoshinori K. Okuji.
>>>>
>>>>
>>>> -[1] https://lists.gnu.org/mailman/listinfo/grub-devel
>>>> -[2]
>>>> https://git.savannah.gnu.org/gitweb/?p=3Dgrub.git&view=3Dview+git+repo=
sitory
>>>> -[3]
>>>> <https://git.savannah.gnu.org/gitweb/?p=3Dgrub.git&view=3Dview+git+rep=
ository-[3]>
>>>> https://lists.gnu.org/mailman/listinfo/help-grub
>>>> +[1]
>>>> https://lists.freedesktop.org/postorius/lists/grub-devel.lists.freedes=
ktop.org/
>>>> +[2] https://gitlab.freedesktop.org/gnu-grub/grub/
>>>> --
>>>> 2.52.0
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>

--0000000000009fd2d2064ce968f1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thanks Andrew for collecting all these names. We are in co=
ntact with most of them, except Richard (whom I worked with previously) and=
 Thomas.<div><br></div><div>The plan is to CC them on the incoming mail to =
make the transition as smooth as possible..</div><div><br></div><div>Leo</d=
iv></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"l=
tr" class=3D"gmail_attr">On Thu, Mar 12, 2026 at 2:53=E2=80=AFPM Andrew Ham=
ilton &lt;<a href=3D"mailto:adhamilt@gmail.com">adhamilt@gmail.com</a>&gt; =
wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0=
px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div><div=
><div dir=3D"auto">For Buildroot it looks like they have a DEVELOPERS file =
in the root of the repo ( <div style=3D"font-size:inherit"><a href=3D"https=
://github.com/buildroot/buildroot/blob/master/DEVELOPERS" style=3D"font-siz=
e:inherit" target=3D"_blank">https://github.com/buildroot/buildroot/blob/ma=
ster/DEVELOPERS</a></div>) and the following is associated with GRUB<br></d=
iv><div dir=3D"auto"><div style=3D"font-size:inherit"><a href=3D"mailto:tho=
mas.petazzoni@bootlin.com" target=3D"_blank">thomas.petazzoni@bootlin.com</=
a></div><br></div></div><div><div dir=3D"auto">Yocto appears to have GRUB i=
n the open embedded-core layer per:=C2=A0<div style=3D"font-size:inherit"><=
a href=3D"https://layers.openembedded.org/layerindex/branch/master/layer/op=
enembedded-core/" style=3D"font-size:inherit" target=3D"_blank">https://lay=
ers.openembedded.org/layerindex/branch/master/layer/openembedded-core/</a><=
/div><div style=3D"font-size:inherit" dir=3D"auto">The maintainer is listed=
 as=C2=A0<div style=3D"font-size:inherit" dir=3D"auto"><a href=3D"mailto:ri=
chard.purdie@linuxfoundation.org" style=3D"font-size:inherit" target=3D"_bl=
ank">richard.purdie@linuxfoundation.org</a></div></div></div><div dir=3D"au=
to"><br></div><div dir=3D"auto">For distros it appears Redhat is covered.=
=C2=A0<br></div><div dir=3D"auto">Debian might be <div style=3D"font-size:i=
nherit" dir=3D"auto"><a href=3D"mailto:mate.kukri@canonical.com" style=3D"f=
ont-size:inherit" target=3D"_blank">mate.kukri@canonical.com</a></div>=C2=
=A0Per=C2=A0<div style=3D"font-size:inherit"><a href=3D"https://salsa.debia=
n.org/grub-team/grub/-/commits/master?ref_type=3DHEADS" style=3D"font-size:=
inherit" target=3D"_blank">https://salsa.debian.org/grub-team/grub/-/commit=
s/master?ref_type=3DHEADS</a></div><br></div><div dir=3D"auto">I saw someth=
ing from Gentoo on this topic earlier so they seem covered</div></div></div=
><div><div><div dir=3D"auto"><br></div><div dir=3D"auto">For Suse I found m=
aybe=C2=A0<div style=3D"font-size:inherit" dir=3D"auto"><a href=3D"mailto:m=
chang@suse.com" target=3D"_blank">mchang@suse.com</a> from=C2=A0<div style=
=3D"font-size:inherit"><a href=3D"https://build.opensuse.org/projects/openS=
USE:Factory/packages/grub2/files/0001-00_header-Omit-loading-efi_uga-on-non=
-x86-EFI-platfo.patch?expand=3D1" style=3D"font-size:inherit" target=3D"_bl=
ank">https://build.opensuse.org/projects/openSUSE:Factory/packages/grub2/fi=
les/0001-00_header-Omit-loading-efi_uga-on-non-x86-EFI-platfo.patch?expand=
=3D1</a></div><div style=3D"font-size:inherit" dir=3D"auto"><br></div><div =
style=3D"font-size:inherit" dir=3D"auto"><br></div></div>For Arch I found =
=C2=A0<span style=3D"font-size:inherit"><a href=3D"mailto:eworm@archlinux.o=
rg" target=3D"_blank">eworm@archlinux.org</a></span><br><span style=3D"font=
-size:inherit">=C2=A0Per=C2=A0</span><div style=3D"font-size:inherit"><a hr=
ef=3D"https://archlinux.org/packages/core/x86_64/grub/" style=3D"font-size:=
inherit" target=3D"_blank">https://archlinux.org/packages/core/x86_64/grub/=
</a></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">There are mor=
e variants I know but those are the biggest ones I could think of, but feel=
 free to double check me.<br></div><div dir=3D"auto"><br></div><div dir=3D"=
auto">Thanks<br></div><div dir=3D"auto">Andrew</div><div><br><div class=3D"=
gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Mar 12, 2026 at =
2:00=E2=80=AFPM Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com" tar=
get=3D"_blank">lsandova@redhat.com</a>&gt; wrote:<br></div><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid r=
gb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr"><br></d=
iv><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On =
Thu, Mar 12, 2026 at 11:21=E2=80=AFAM Andrew Hamilton &lt;<a href=3D"mailto=
:adhamilt@gmail.com" target=3D"_blank">adhamilt@gmail.com</a>&gt; wrote:<br=
></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;=
border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto">=
Will this info be updated on the=C2=A0<div style=3D"font-size:inherit"><a h=
ref=3D"https://www.gnu.org/software/grub/" style=3D"font-size:inherit" targ=
et=3D"_blank">https://www.gnu.org/software/grub/</a></div>=C2=A0site?</div>=
</blockquote><div><br></div><div>Yes, that is the plan. In fact, not just t=
he above but also these</div><div><br></div><div><br>- ML <a href=3D"https:=
//www.gnu.org/software/grub/grub-mailinglist.html" target=3D"_blank">https:=
//www.gnu.org/software/grub/grub-mailinglist.html</a><br>- Bugs <a href=3D"=
https://savannah.gnu.org/bugs/?group=3Dgrub/" target=3D"_blank">https://sav=
annah.gnu.org/bugs/?group=3Dgrub/</a><br>- lore <a href=3D"https://lore.ker=
nel.org/grub-devel/" target=3D"_blank">https://lore.kernel.org/grub-devel/<=
/a><br></div><div><br></div><div>These may take some time but volunteers ar=
e welcome to speed up the process.</div><div><br></div><blockquote class=3D=
"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(2=
04,204,204);padding-left:1ex"><div dir=3D"auto"><br></div><div dir=3D"auto"=
>Do you think this patch post will get the attention from all the key users=
 of Grub (like distribution maintainers, Buildroot, Yocto, etc.) to start p=
lanning to update their build tools to point to a new place?</div></blockqu=
ote><div><br></div><div>I do not think so.=C2=A0</div><div><br></div><div>W=
hat do=C2=A0you think is the best way to reach the outside distro/buildroot=
/YP community?</div><div><br></div><div>BTW, We will send an email soon wit=
h migration details as mentioned in the commit description.</div><div>=C2=
=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8e=
x;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto=
"><br></div><div dir=3D"auto">Will some pointer be left in place from the c=
urrent Git and mailing list to the new location, and archive of the current=
 list for future reference?</div></blockquote><div><br></div><div>Good poin=
ts, I&#39;m not sure of the best path but at least you pointed out what is =
needed. Let me talk to the team about it.</div></div></div><div dir=3D"ltr"=
><div class=3D"gmail_quote"><div>=C2=A0</div><blockquote class=3D"gmail_quo=
te" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204=
);padding-left:1ex"><div dir=3D"auto"><br></div><div dir=3D"auto">Thanks,</=
div><div dir=3D"auto">Andrew</div><div><br><div class=3D"gmail_quote"><div =
dir=3D"ltr" class=3D"gmail_attr">On Thu, Mar 12, 2026 at 12:31=E2=80=AFPM L=
eo Sandoval via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org" target=
=3D"_blank">grub-devel@gnu.org</a>&gt; wrote:<br></div><blockquote class=3D=
"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(2=
04,204,204);padding-left:1ex">We are announcing the new place where the GRU=
B repository [1] will be hosted<br>
and its corresponding mailing list [2]. The repository at freedesktop [1] w=
ould<br>
become soon the upstream repository, so new contributions will need to<br>
be done through merge-requests.<br>
<br>
The decision to migrate to a more modern repository system (freedesktop is<=
br>
indeed a gitlab instance) is clear and based on several proposed<br>
options, freedesktop turned out to be the best option. More<br>
information about this migration is comming soon.<br>
<br>
[1] <a href=3D"https://gitlab.freedesktop.org/gnu-grub/grub/" rel=3D"norefe=
rrer" target=3D"_blank">https://gitlab.freedesktop.org/gnu-grub/grub/</a><b=
r>
[2] <a href=3D"https://lists.freedesktop.org/postorius/lists/grub-devel.lis=
ts.freedesktop.org/" rel=3D"noreferrer" target=3D"_blank">https://lists.fre=
edesktop.org/postorius/lists/grub-devel.lists.freedesktop.org/</a><br>
<br>
Signed-off-by: Marta Lewandowska &lt;<a href=3D"mailto:mlewando@redhat.com"=
 target=3D"_blank">mlewando@redhat.com</a>&gt;<br>
Signed-off-by: Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com" targ=
et=3D"_blank">lsandova@redhat.com</a>&gt;<br>
Signed-off-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" =
target=3D"_blank">daniel.kiper@oracle.com</a>&gt;<br>
---<br>
=C2=A0MAINTAINERS | 10 ++++------<br>
=C2=A01 file changed, 4 insertions(+), 6 deletions(-)<br>
<br>
diff --git a/MAINTAINERS b/MAINTAINERS<br>
index eeef70f42f..2d7dcc2073 100644<br>
--- a/MAINTAINERS<br>
+++ b/MAINTAINERS<br>
@@ -14,10 +14,9 @@ file to get more information how to properly report this=
 kind of bugs to<br>
=C2=A0the maintainers.<br>
<br>
=C2=A0The GRUB development happens on the grub-devel mailing list [1]. The =
latest<br>
-GRUB source code is available at Savannah git repository [2].<br>
-<br>
-Users can ask for help on the help-grub mailing list [3].<br>
+GRUB source code is available at freedesktop git repository [2].<br>
<br>
+Users can also ask for help on the same grub-devel mailing list [1].<br>
<br>
=C2=A0List of past GRUB maintainers and people who strongly contributed to =
the project<br>
=C2=A0=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D<br>
@@ -32,6 +31,5 @@ strongly contributed to the project:<br>
=C2=A0 =C2=A0- Yoshinori K. Okuji.<br>
<br>
<br>
-[1] <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
-[2] <a href=3D"https://git.savannah.gnu.org/gitweb/?p=3Dgrub.git&amp;view=
=3Dview+git+repository-[3]" rel=3D"noreferrer" target=3D"_blank">https://gi=
t.savannah.gnu.org/gitweb/?p=3Dgrub.git&amp;view=3Dview+git+repository<br>
-[3]</a> <a href=3D"https://lists.gnu.org/mailman/listinfo/help-grub" rel=
=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/he=
lp-grub</a><br>
+[1] <a href=3D"https://lists.freedesktop.org/postorius/lists/grub-devel.li=
sts.freedesktop.org/" rel=3D"noreferrer" target=3D"_blank">https://lists.fr=
eedesktop.org/postorius/lists/grub-devel.lists.freedesktop.org/</a><br>
+[2] <a href=3D"https://gitlab.freedesktop.org/gnu-grub/grub/" rel=3D"noref=
errer" target=3D"_blank">https://gitlab.freedesktop.org/gnu-grub/grub/</a><=
br>
-- <br>
2.52.0<br>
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
</blockquote></div></div>
</blockquote></div></div>
</div>
</div>
</blockquote></div>

--0000000000009fd2d2064ce968f1--



--===============1673716223858314912==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1673716223858314912==--


