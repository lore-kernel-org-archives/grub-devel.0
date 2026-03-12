Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ABA33106ACED
	for <grub-devel@archiver.kernel.org>; Thu, 12 Mar 2026 20:54:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w0n2X-0006zn-VK; Thu, 12 Mar 2026 16:53:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1w0n2W-0006zY-GR
 for grub-devel@gnu.org; Thu, 12 Mar 2026 16:53:52 -0400
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1w0n2U-00080F-0h
 for grub-devel@gnu.org; Thu, 12 Mar 2026 16:53:52 -0400
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6615c461d3fso1026567a12.2
 for <grub-devel@gnu.org>; Thu, 12 Mar 2026 13:53:49 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1773348828; cv=none;
 d=google.com; s=arc-20240605;
 b=hVZfhSlrfx5mBep/LyAU7OOOR4NfoqdgNGQYElBQPC7bqfSW+9rE3S4vE0/6tfvcMm
 SAOcVKMsmwZ4RMbcDVGtvdAEws08zL5G6uUaGnx1L0QcXxTAi3qbhlcrA7+fpDRiNgIx
 9cLiyONF3+EmCvrMMthCcpEHF55qkJIk948JHbyBWyrF06lkp7VIeZVsxfuwUhJxE/ws
 Uf3kUTpBCmA4gkY1wtxKxaO4whzk/DMhNpct57yuyUqoeS/y1iYhBC0mo6oCeXPSwdUI
 KJvS45uUNJl5GWST2CaEcQBig0CjGmSfEg2ri6sVZz4jAVRUc3T3/j/SCnewCLX+BH/W
 xAxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=fWehWI9DC992qCuOqpY3PTh1i7urLLeuncv0ZooPZo8=;
 fh=cFu7GnvNL1n6D1Di9J3Bu3T2dJUerFXw1xwZVhpyh40=;
 b=U68vwdtJF8VmyYrdvr2ImZiGUFNVldh+GRpeQg6jcQ3gm11AfoU2uVW5CD84lxDnU7
 u6d4GE3WgZ/ak1Hl9FROW5ApJTw/HU46Fwstt5YbFI2OEpkcFQICV2pdgI7c8zrz71dD
 4StEQL5g+g4RH45pe50wDrCl/DSk3PG6ffRoYZHTN/R2p13/UmTa7w8W3opqkuND/PYu
 /Yb2F16DBkF+7ymWigkS3HAkuXPbeSzTcdXoVPK3aNQc/C0PLmImXm5bPp32OqQcDniW
 eHt6N6CZl27yDdSDsS1QTYHhV1iGt0wtnAYMpJXmbDuI0DyIJEvFGnUhxxI3cH5VYaRJ
 1N1g==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1773348828; x=1773953628; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=fWehWI9DC992qCuOqpY3PTh1i7urLLeuncv0ZooPZo8=;
 b=m+i+eHr6nCJg+Uax4jpWaEvxY2ryTRoNhgPIYUkBfhB9LjyFZu4PgwJ/Qod0fVHIJF
 tiWuuGuW8PyrmPFFqAtvPcOhfnpFn+FkxfzBS1tRZiViyw739nYnyKsU8HGFx3Eb4Mye
 mh/G2tiTg+d5yaggBHErRMVcO6x0/S0JOCsKERN8mnMjUTRuygRzSdKd2pmzHroqxuVw
 DEAA+ZTneL3bkZ4TCKB2Z/qbD4HWSt6SOjRyvO3oW2nvueZsbSNwkXR89U7Kk+ZGhpMi
 fwsvwxw3ALRv8oG7Br6vElOrqz5G0OtDZCu0KYDEhR1WfNxvxFRRqZQ8LKvWnBbzIimN
 85Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1773348828; x=1773953628;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=fWehWI9DC992qCuOqpY3PTh1i7urLLeuncv0ZooPZo8=;
 b=c3miGjN7VU1/amhV3whyD73LDDMHo34OAFElDtkEtPDGXwkesHlEgiTuVsAjn9QNjm
 GmAByKv5eKZkofW0swRbfWOJB80op8r6X9MgN2ySi4f9fAtOIKt4P63mbU+jma2m8kQp
 E+IAkMmcduvojqzA4TtbZWGj18av+fG223PRyyyN0DKQrQZ6VwHcMHjrWYgxgewcqq+B
 tbuC+TZotExT+eEJAa8C2a4TpCdvHT6kyKRd8w+hvhYsIezCJneYqGSGJoBO8ILbifzY
 Z+PUxm9dpZvUrn8YbEbpM11PyDWZy+xoJv9Vjk0EMTpS91F1G/2dfyq6cmI32HMp5eSS
 jDTg==
X-Gm-Message-State: AOJu0YwTgYzFfPqvKfTZAuVPmQFwd2d1wFYKh9oJj/n0vgSlYTWFlTy5
 3Yv0OQSeW2e2+1dqLkRTAvPC8gHZcQs5h2trGQ3+5CEnX644aO0RHCY7caXlHa8mWA4pT61A+qh
 VJI0JH5J5B13OZFapqMn3kRGYDCzNjHMktQ==
X-Gm-Gg: ATEYQzzAJE02c+A+QXWI7easxqL9FvN/t7CJ9s6lNDyvV5DPtgz7x6d6tb9gvw82EWF
 KHSF/KL9YsDAugLP7tk1VvE7qYjrnfJUJyV5YUuoJ8oBotgHwOcg96P2hNYR6v09H/UuNp2qS7z
 Vmyqs1nYzZcHMOkYZ5/JHvqmjXINb8AQLjSXiG6xnxwHh6KGowFz/aRO5nbS2HPaMp8F5yrfGaN
 0jAtPCqeMZovpgiuhK4Cs9HQOQbNgJs+KMtYlxd3TDsy5Jowm+ETh7BO7xutA9bqXbNzg6rRHcf
 isjkNfA=
X-Received: by 2002:a17:907:98e:b0:b97:554:f12e with SMTP id
 a640c23a62f3a-b97650c2f9bmr45976566b.14.1773348827677; Thu, 12 Mar 2026
 13:53:47 -0700 (PDT)
MIME-Version: 1.0
References: <20260312163042.2189685-1-lsandova@redhat.com>
 <20260312163042.2189685-2-lsandova@redhat.com>
 <CA+04=DZOG5B6uPRF=zPmMj3bQZXtWdpc1vjE3jKquJvFrB7ACA@mail.gmail.com>
 <CACF7NTjk-AABw-Qt8D7HVSnR_aUjuybspUAUgbuQwTmUhYAGgQ@mail.gmail.com>
In-Reply-To: <CACF7NTjk-AABw-Qt8D7HVSnR_aUjuybspUAUgbuQwTmUhYAGgQ@mail.gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Thu, 12 Mar 2026 16:53:35 -0400
X-Gm-Features: AaiRm53FXd0pdt1FbfNfipd7A-Qeu-wdmnM1tuoSDW2p6fqi43Ox9c9gCsi3uoM
Message-ID: <CA+04=DYuLDtV_TKsLzryEjG+zVtNFybK_wGUHO3e4AOT5Qu-Cw@mail.gmail.com>
Subject: Re: [PATCH 2/2] MAINTAINERS: update new GRUB git repository and
 mailing list
To: Leo Sandoval <lsandova@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::534;
 envelope-from=adhamilt@gmail.com; helo=mail-ed1-x534.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============2822844749101318573=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2822844749101318573==
Content-Type: multipart/alternative; boundary="000000000000efc810064cd9f268"

--000000000000efc810064cd9f268
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

For Buildroot it looks like they have a DEVELOPERS file in the root of the
repo (
https://github.com/buildroot/buildroot/blob/master/DEVELOPERS
) and the following is associated with GRUB
thomas.petazzoni@bootlin.com

Yocto appears to have GRUB in the open embedded-core layer per:
https://layers.openembedded.org/layerindex/branch/master/layer/openembedded=
-core/
The maintainer is listed as
richard.purdie@linuxfoundation.org

For distros it appears Redhat is covered.
Debian might be
mate.kukri@canonical.com
 Per
https://salsa.debian.org/grub-team/grub/-/commits/master?ref_type=3DHEADS

I saw something from Gentoo on this topic earlier so they seem covered

For Suse I found maybe
mchang@suse.com from
https://build.opensuse.org/projects/openSUSE:Factory/packages/grub2/files/0=
001-00_header-Omit-loading-efi_uga-on-non-x86-EFI-platfo.patch?expand=3D1


For Arch I found  eworm@archlinux.org
 Per
https://archlinux.org/packages/core/x86_64/grub/

There are more variants I know but those are the biggest ones I could think
of, but feel free to double check me.

Thanks
Andrew

On Thu, Mar 12, 2026 at 2:00=E2=80=AFPM Leo Sandoval <lsandova@redhat.com> =
wrote:

>
>
> On Thu, Mar 12, 2026 at 11:21=E2=80=AFAM Andrew Hamilton <adhamilt@gmail.=
com>
> wrote:
>
>> Will this info be updated on the
>> https://www.gnu.org/software/grub/
>>  site?
>>
>
> Yes, that is the plan. In fact, not just the above but also these
>
>
> - ML https://www.gnu.org/software/grub/grub-mailinglist.html
> - Bugs https://savannah.gnu.org/bugs/?group=3Dgrub/
> - lore https://lore.kernel.org/grub-devel/
>
> These may take some time but volunteers are welcome to speed up the
> process.
>
>
>> Do you think this patch post will get the attention from all the key
>> users of Grub (like distribution maintainers, Buildroot, Yocto, etc.) to
>> start planning to update their build tools to point to a new place?
>>
>
> I do not think so.
>
> What do you think is the best way to reach the outside distro/buildroot/Y=
P
> community?
>
> BTW, We will send an email soon with migration details as mentioned in th=
e
> commit description.
>
>
>>
>> Will some pointer be left in place from the current Git and mailing list
>> to the new location, and archive of the current list for future referenc=
e?
>>
>
> Good points, I'm not sure of the best path but at least you pointed out
> what is needed. Let me talk to the team about it.
>
>
>>
>> Thanks,
>> Andrew
>>
>> On Thu, Mar 12, 2026 at 12:31=E2=80=AFPM Leo Sandoval via Grub-devel <
>> grub-devel@gnu.org> wrote:
>>
>>> We are announcing the new place where the GRUB repository [1] will be
>>> hosted
>>> and its corresponding mailing list [2]. The repository at freedesktop
>>> [1] would
>>> become soon the upstream repository, so new contributions will need to
>>> be done through merge-requests.
>>>
>>> The decision to migrate to a more modern repository system (freedesktop
>>> is
>>> indeed a gitlab instance) is clear and based on several proposed
>>> options, freedesktop turned out to be the best option. More
>>> information about this migration is comming soon.
>>>
>>> [1] https://gitlab.freedesktop.org/gnu-grub/grub/
>>> [2]
>>> https://lists.freedesktop.org/postorius/lists/grub-devel.lists.freedesk=
top.org/
>>>
>>> Signed-off-by: Marta Lewandowska <mlewando@redhat.com>
>>> Signed-off-by: Leo Sandoval <lsandova@redhat.com>
>>> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
>>> ---
>>>  MAINTAINERS | 10 ++++------
>>>  1 file changed, 4 insertions(+), 6 deletions(-)
>>>
>>> diff --git a/MAINTAINERS b/MAINTAINERS
>>> index eeef70f42f..2d7dcc2073 100644
>>> --- a/MAINTAINERS
>>> +++ b/MAINTAINERS
>>> @@ -14,10 +14,9 @@ file to get more information how to properly report
>>> this kind of bugs to
>>>  the maintainers.
>>>
>>>  The GRUB development happens on the grub-devel mailing list [1]. The
>>> latest
>>> -GRUB source code is available at Savannah git repository [2].
>>> -
>>> -Users can ask for help on the help-grub mailing list [3].
>>> +GRUB source code is available at freedesktop git repository [2].
>>>
>>> +Users can also ask for help on the same grub-devel mailing list [1].
>>>
>>>  List of past GRUB maintainers and people who strongly contributed to
>>> the project
>>>
>>>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>>> @@ -32,6 +31,5 @@ strongly contributed to the project:
>>>    - Yoshinori K. Okuji.
>>>
>>>
>>> -[1] https://lists.gnu.org/mailman/listinfo/grub-devel
>>> -[2]
>>> https://git.savannah.gnu.org/gitweb/?p=3Dgrub.git&view=3Dview+git+repos=
itory
>>> -[3]
>>> <https://git.savannah.gnu.org/gitweb/?p=3Dgrub.git&view=3Dview+git+repo=
sitory-[3]>
>>> https://lists.gnu.org/mailman/listinfo/help-grub
>>> +[1]
>>> https://lists.freedesktop.org/postorius/lists/grub-devel.lists.freedesk=
top.org/
>>> +[2] https://gitlab.freedesktop.org/gnu-grub/grub/
>>> --
>>> 2.52.0
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>

--000000000000efc810064cd9f268
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div><div><div dir=3D"auto">For Buildroot it looks like they have a DEVELOP=
ERS file in the root of the repo ( <div style=3D"font-size:inherit"><a href=
=3D"https://github.com/buildroot/buildroot/blob/master/DEVELOPERS" style=3D=
"font-size:inherit" target=3D"_blank">https://github.com/buildroot/buildroo=
t/blob/master/DEVELOPERS</a></div>) and the following is associated with GR=
UB<br></div><div dir=3D"auto"><div style=3D"font-size:inherit"><a href=3D"m=
ailto:thomas.petazzoni@bootlin.com" target=3D"_blank">thomas.petazzoni@boot=
lin.com</a></div><br></div></div><div><div dir=3D"auto">Yocto appears to ha=
ve GRUB in the open embedded-core layer per:=C2=A0<div style=3D"font-size:i=
nherit"><a href=3D"https://layers.openembedded.org/layerindex/branch/master=
/layer/openembedded-core/" style=3D"font-size:inherit" target=3D"_blank">ht=
tps://layers.openembedded.org/layerindex/branch/master/layer/openembedded-c=
ore/</a></div><div style=3D"font-size:inherit" dir=3D"auto">The maintainer =
is listed as=C2=A0<div style=3D"font-size:inherit" dir=3D"auto"><a href=3D"=
mailto:richard.purdie@linuxfoundation.org" style=3D"font-size:inherit" targ=
et=3D"_blank">richard.purdie@linuxfoundation.org</a></div></div></div><div =
dir=3D"auto"><br></div><div dir=3D"auto">For distros it appears Redhat is c=
overed.=C2=A0<br></div><div dir=3D"auto">Debian might be <div style=3D"font=
-size:inherit" dir=3D"auto"><a href=3D"mailto:mate.kukri@canonical.com" sty=
le=3D"font-size:inherit" target=3D"_blank">mate.kukri@canonical.com</a></di=
v>=C2=A0Per=C2=A0<div style=3D"font-size:inherit"><a href=3D"https://salsa.=
debian.org/grub-team/grub/-/commits/master?ref_type=3DHEADS" style=3D"font-=
size:inherit" target=3D"_blank">https://salsa.debian.org/grub-team/grub/-/c=
ommits/master?ref_type=3DHEADS</a></div><br></div><div dir=3D"auto">I saw s=
omething from Gentoo on this topic earlier so they seem covered</div></div>=
</div><div><div><div dir=3D"auto"><br></div><div dir=3D"auto">For Suse I fo=
und maybe=C2=A0<div style=3D"font-size:inherit" dir=3D"auto"><a href=3D"mai=
lto:mchang@suse.com">mchang@suse.com</a> from=C2=A0<div style=3D"font-size:=
inherit"><a href=3D"https://build.opensuse.org/projects/openSUSE:Factory/pa=
ckages/grub2/files/0001-00_header-Omit-loading-efi_uga-on-non-x86-EFI-platf=
o.patch?expand=3D1" style=3D"font-size:inherit">https://build.opensuse.org/=
projects/openSUSE:Factory/packages/grub2/files/0001-00_header-Omit-loading-=
efi_uga-on-non-x86-EFI-platfo.patch?expand=3D1</a></div><div style=3D"font-=
size:inherit" dir=3D"auto"><br></div><div style=3D"font-size:inherit" dir=
=3D"auto"><br></div></div>For Arch I found =C2=A0<span style=3D"font-size:i=
nherit"><a href=3D"mailto:eworm@archlinux.org">eworm@archlinux.org</a></spa=
n><br><span style=3D"font-size:inherit">=C2=A0Per=C2=A0</span><div style=3D=
"font-size:inherit"><a href=3D"https://archlinux.org/packages/core/x86_64/g=
rub/" style=3D"font-size:inherit">https://archlinux.org/packages/core/x86_6=
4/grub/</a></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">There =
are more variants I know but those are the biggest ones I could think of, b=
ut feel free to double check me.<br></div><div dir=3D"auto"><br></div><div =
dir=3D"auto">Thanks<br></div><div dir=3D"auto">Andrew</div><div><br><div cl=
ass=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Mar 12, 2=
026 at 2:00=E2=80=AFPM Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.c=
om" target=3D"_blank">lsandova@redhat.com</a>&gt; wrote:<br></div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-widt=
h:1px;border-left-style:solid;padding-left:1ex;border-left-color:rgb(204,20=
4,204)"><div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail=
_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Mar 12, 2026 at 11:21=
=E2=80=AFAM Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com" targe=
t=3D"_blank">adhamilt@gmail.com</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;bo=
rder-left-style:solid;padding-left:1ex;border-left-color:rgb(204,204,204)">=
<div dir=3D"auto">Will this info be updated on the=C2=A0<div style=3D"font-=
size:inherit"><a href=3D"https://www.gnu.org/software/grub/" style=3D"font-=
size:inherit" target=3D"_blank">https://www.gnu.org/software/grub/</a></div=
>=C2=A0site?</div></blockquote><div><br></div><div>Yes, that is the plan. I=
n fact, not just the above but also these</div><div><br></div><div><br>- ML=
 <a href=3D"https://www.gnu.org/software/grub/grub-mailinglist.html" target=
=3D"_blank">https://www.gnu.org/software/grub/grub-mailinglist.html</a><br>=
- Bugs <a href=3D"https://savannah.gnu.org/bugs/?group=3Dgrub/" target=3D"_=
blank">https://savannah.gnu.org/bugs/?group=3Dgrub/</a><br>- lore <a href=
=3D"https://lore.kernel.org/grub-devel/" target=3D"_blank">https://lore.ker=
nel.org/grub-devel/</a><br></div><div><br></div><div>These may take some ti=
me but volunteers are welcome to speed up the process.</div><div><br></div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left-width:1px;border-left-style:solid;padding-left:1ex;border-left-color:r=
gb(204,204,204)"><div dir=3D"auto"><br></div><div dir=3D"auto">Do you think=
 this patch post will get the attention from all the key users of Grub (lik=
e distribution maintainers, Buildroot, Yocto, etc.) to start planning to up=
date their build tools to point to a new place?</div></blockquote><div><br>=
</div><div>I do not think so.=C2=A0</div><div><br></div><div>What do=C2=A0y=
ou think is the best way to reach the outside distro/buildroot/YP community=
?</div><div><br></div><div>BTW, We will send an email soon with migration d=
etails as mentioned in the commit description.</div><div>=C2=A0</div><block=
quote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-w=
idth:1px;border-left-style:solid;padding-left:1ex;border-left-color:rgb(204=
,204,204)"><div dir=3D"auto"><br></div><div dir=3D"auto">Will some pointer =
be left in place from the current Git and mailing list to the new location,=
 and archive of the current list for future reference?</div></blockquote><d=
iv><br></div><div>Good points, I&#39;m not sure of the best path but at lea=
st you pointed out what is needed. Let me talk to the team about it.</div><=
/div></div><div dir=3D"ltr"><div class=3D"gmail_quote"><div>=C2=A0</div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-lef=
t-width:1px;border-left-style:solid;padding-left:1ex;border-left-color:rgb(=
204,204,204)"><div dir=3D"auto"><br></div><div dir=3D"auto">Thanks,</div><d=
iv dir=3D"auto">Andrew</div><div><br><div class=3D"gmail_quote"><div dir=3D=
"ltr" class=3D"gmail_attr">On Thu, Mar 12, 2026 at 12:31=E2=80=AFPM Leo San=
doval via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org" target=3D"_b=
lank">grub-devel@gnu.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left=
-style:solid;padding-left:1ex;border-left-color:rgb(204,204,204)">We are an=
nouncing the new place where the GRUB repository [1] will be hosted<br>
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

--000000000000efc810064cd9f268--


--===============2822844749101318573==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2822844749101318573==--

