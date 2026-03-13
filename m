Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1D563103E305
	for <grub-devel@archiver.kernel.org>; Fri, 13 Mar 2026 15:59:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w14ue-0000qD-LU; Fri, 13 Mar 2026 11:58:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1w14ua-0000pr-E9
 for grub-devel@gnu.org; Fri, 13 Mar 2026 11:58:52 -0400
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1w14uX-0001Fc-Ol
 for grub-devel@gnu.org; Fri, 13 Mar 2026 11:58:52 -0400
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-b9734adc503so407028866b.1
 for <grub-devel@gnu.org>; Fri, 13 Mar 2026 08:58:48 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1773417527; cv=none;
 d=google.com; s=arc-20240605;
 b=HRe3pLYfpxSFz9EBQ6hPejjQw5mMzVzQA0qg4D2lDQjrfo+2yaGk57Fz95XOQjPsRN
 yEm4QoSTHt1/VjfL/ZN9pjXky+qNI6w3/02bBd0arOGxJadr5OuoDeM2c5JvFz7P+AnF
 TRx7feR4UIgyRAfDogePvmByfO47Fj+45bLhEi0XfPl08xxENkGb4+ZCvI4I2W/NJv04
 jr7artjcdYRH8yEA8t8i6XXoCzYYe+aMt/HGVUCuE1ngOSFdbZFtnF4yA6vD4R8FfQE8
 LJhw/jXOwYi2d+3n4JXe59XpwXkuRz2JpYMzzD2ppPcHA8omOXY4cdEdfZMaXBUxaOZO
 0TlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=ur85sqeTKN0xsDo+1qlIt1Hrirycn7PEb2P8rC3irP0=;
 fh=cFu7GnvNL1n6D1Di9J3Bu3T2dJUerFXw1xwZVhpyh40=;
 b=HIUZk+nuRr//n31vw0nIC11S3S38+Y/VjJFbvDlPWYzSfO5/7pcBarBtVK/aChYSUv
 etgrfKYL+jy6D9LS5C0L9j74Rx+5lwwPTYHnSfGbipSrmN1M80Qz6oZwFzQGPkSyCZcU
 6PH8U4CUQZAp7Qt/cyDBOIzcGRzbeRjVSbmSavqcf605VT1JfnWb9j+9z2BX/4GxKW0A
 gyoqCkoAlj4nKI34jQ66AkJTgB6zZF+OIpKf9yidDYxJxbz4hritVlFrfGpz5UgR+TOb
 WieihYrwdRpw1UoP3Ga+BYLeNBQbOB/aeYU9h+kE7eVP+gw1YUWgpwX+spQxk4rBpsPJ
 ozmA==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1773417527; x=1774022327; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=ur85sqeTKN0xsDo+1qlIt1Hrirycn7PEb2P8rC3irP0=;
 b=O7TibdiLAV0jKbOKEp08ljrF7zp1MxmiZpE1KPoGyL3C27+S5NtiRjb4C1+B3RqN3U
 BGWDu696Qdor8XK9e+SPbKEHRx9GS13lqqXfo0NWYtAfkNXerDsImBJMOmMVpSuiny60
 art2fyD2KHH2iAMIJfwcKb1Hzu5Dia//8nb08jFHZjzQ1pguNOCTI6vKifRfJ71xUEOD
 7xHlt6PhZc9UOC4N+5Cm/LNPEoHN5lRohmmfVT4vM1voaH65GscEsdRRhumQTrjz0CpL
 sc+TvE1Y3KtVbi2QEjCOZMLNuyu+nVlKKnZVHOaXElww9sM4y+L6rOz+x8YN18ujqoII
 MPSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1773417527; x=1774022327;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ur85sqeTKN0xsDo+1qlIt1Hrirycn7PEb2P8rC3irP0=;
 b=jDxj72yEBCl6vAwzZqczkIbiBbg6K07J6BHNsTIYsmwW4/LPJ44vqlqzlJeyiYBUSO
 rYKWq5ISPth19I4eoqg2g1mvhdeaPAwQ0mydrYkHpOJZKr+Yw5O+/ZHoCcOqog+Z/iLn
 p6j6MHdUyd6oqTjjTW3QjFPNMAxaRE+Ju0n+edbJ/mkilYiuldFCAdGR8eGyDLkRfnuL
 JjkjIH+bE5ARLjoZjR1qDNFblXrCMmQ7AtpyHVnIgEwQWgar9M3VBVzooP6nJiYp//jz
 Tw5t6stNAHN0eZ9m5UkRdPSj4DXtLQT/otGmTEjFYDhvMG4xYrxBNk3hZVgYuPHydNMs
 Vt+A==
X-Gm-Message-State: AOJu0Yy/bDknSiGjKtD1ASDXaDFsm7l6ZIzsDSP6NwnX0Rwc9f+Ce97A
 BvIwDLMPzdgcpLr0aMmUv19KiPNa5NTsJxKDjhup7lKGuSJeDl3WhJC94cHRs6NPbjssVChJYlG
 xu2rgM2jL08RNsikpyOLklnpqP6AadTTHfg==
X-Gm-Gg: ATEYQzxFgxKF+2KoF3wKw1hpNrEIBTNZRW3LiG5YAiaobMcfai1HJCSfJ4FlPWbqp/4
 lhQ2eYR3BvWv3oWUiBm6GhQBI/LFFSlTJZ1WbSmMAdW2qq6UJgtO2Ho6bQCuo9JErpGeR1szABA
 1pTzbocfpH9DWGxX0Xiis+Tq+MSkaSd3OA5qT8s/44HlxO2vuwnduyQUbTgaIU5jnDs+FJCpBZZ
 KBU5CPhimGsorTQFhptOABAcihawVHSLvwd5MH683+Sx8QUOmnN4/JJ4Sh/PG2CCi9pnhXhSKce
 WAF3Xw==
X-Received: by 2002:a17:907:3d87:b0:b93:99a8:c366 with SMTP id
 a640c23a62f3a-b97651e5f64mr243762266b.55.1773417526445; Fri, 13 Mar 2026
 08:58:46 -0700 (PDT)
MIME-Version: 1.0
References: <20260312163042.2189685-1-lsandova@redhat.com>
 <20260312163042.2189685-2-lsandova@redhat.com>
 <CA+04=DZOG5B6uPRF=zPmMj3bQZXtWdpc1vjE3jKquJvFrB7ACA@mail.gmail.com>
 <CACF7NTjk-AABw-Qt8D7HVSnR_aUjuybspUAUgbuQwTmUhYAGgQ@mail.gmail.com>
 <CA+04=DYuLDtV_TKsLzryEjG+zVtNFybK_wGUHO3e4AOT5Qu-Cw@mail.gmail.com>
 <CACF7NTgnbq=9AVszgET-p7MwwQ1AN4+pP368zvYjUV67wgbCiQ@mail.gmail.com>
In-Reply-To: <CACF7NTgnbq=9AVszgET-p7MwwQ1AN4+pP368zvYjUV67wgbCiQ@mail.gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Fri, 13 Mar 2026 10:58:34 -0500
X-Gm-Features: AaiRm5387vkcnNmIFwzpj7cPHfVuRCkjQmVwOZcA4-xJCW4_sj8iuxe5x8_gufc
Message-ID: <CA+04=DYUV6=9cMZC9TB5Kqg+eCY9YFVfdpuZsnDrrk_Zdo+=cQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] MAINTAINERS: update new GRUB git repository and
 mailing list
To: Leo Sandoval <lsandova@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62f.google.com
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
Content-Type: multipart/mixed; boundary="===============7052488629724064432=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7052488629724064432==
Content-Type: multipart/alternative; boundary="000000000000b3c8c6064ce9f15b"

--000000000000b3c8c6064ce9f15b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Great thanks!

I look forward to the new setup!

Reviewed-by: Andrew Hamilton <adhamilt@gmail.com>

On Fri, Mar 13, 2026 at 10:20=E2=80=AFAM Leo Sandoval <lsandova@redhat.com>=
 wrote:

> Thanks Andrew for collecting all these names. We are in contact with most
> of them, except Richard (whom I worked with previously) and Thomas.
>
> The plan is to CC them on the incoming mail to make the transition as
> smooth as possible..
>
> Leo
>
> On Thu, Mar 12, 2026 at 2:53=E2=80=AFPM Andrew Hamilton <adhamilt@gmail.c=
om>
> wrote:
>
>> For Buildroot it looks like they have a DEVELOPERS file in the root of
>> the repo (
>> https://github.com/buildroot/buildroot/blob/master/DEVELOPERS
>> ) and the following is associated with GRUB
>> thomas.petazzoni@bootlin.com
>>
>> Yocto appears to have GRUB in the open embedded-core layer per:
>>
>> https://layers.openembedded.org/layerindex/branch/master/layer/openembed=
ded-core/
>> The maintainer is listed as
>> richard.purdie@linuxfoundation.org
>>
>> For distros it appears Redhat is covered.
>> Debian might be
>> mate.kukri@canonical.com
>>  Per
>> https://salsa.debian.org/grub-team/grub/-/commits/master?ref_type=3DHEAD=
S
>>
>> I saw something from Gentoo on this topic earlier so they seem covered
>>
>> For Suse I found maybe
>> mchang@suse.com from
>>
>> https://build.opensuse.org/projects/openSUSE:Factory/packages/grub2/file=
s/0001-00_header-Omit-loading-efi_uga-on-non-x86-EFI-platfo.patch?expand=3D=
1
>>
>>
>> For Arch I found  eworm@archlinux.org
>>  Per
>> https://archlinux.org/packages/core/x86_64/grub/
>>
>> There are more variants I know but those are the biggest ones I could
>> think of, but feel free to double check me.
>>
>> Thanks
>> Andrew
>>
>> On Thu, Mar 12, 2026 at 2:00=E2=80=AFPM Leo Sandoval <lsandova@redhat.co=
m> wrote:
>>
>>>
>>>
>>> On Thu, Mar 12, 2026 at 11:21=E2=80=AFAM Andrew Hamilton <adhamilt@gmai=
l.com>
>>> wrote:
>>>
>>>> Will this info be updated on the
>>>> https://www.gnu.org/software/grub/
>>>>  site?
>>>>
>>>
>>> Yes, that is the plan. In fact, not just the above but also these
>>>
>>>
>>> - ML https://www.gnu.org/software/grub/grub-mailinglist.html
>>> - Bugs https://savannah.gnu.org/bugs/?group=3Dgrub/
>>> - lore https://lore.kernel.org/grub-devel/
>>>
>>> These may take some time but volunteers are welcome to speed up the
>>> process.
>>>
>>>
>>>> Do you think this patch post will get the attention from all the key
>>>> users of Grub (like distribution maintainers, Buildroot, Yocto, etc.) =
to
>>>> start planning to update their build tools to point to a new place?
>>>>
>>>
>>> I do not think so.
>>>
>>> What do you think is the best way to reach the outside
>>> distro/buildroot/YP community?
>>>
>>> BTW, We will send an email soon with migration details as mentioned in
>>> the commit description.
>>>
>>>
>>>>
>>>> Will some pointer be left in place from the current Git and mailing
>>>> list to the new location, and archive of the current list for future
>>>> reference?
>>>>
>>>
>>> Good points, I'm not sure of the best path but at least you pointed out
>>> what is needed. Let me talk to the team about it.
>>>
>>>
>>>>
>>>> Thanks,
>>>> Andrew
>>>>
>>>> On Thu, Mar 12, 2026 at 12:31=E2=80=AFPM Leo Sandoval via Grub-devel <
>>>> grub-devel@gnu.org> wrote:
>>>>
>>>>> We are announcing the new place where the GRUB repository [1] will be
>>>>> hosted
>>>>> and its corresponding mailing list [2]. The repository at freedesktop
>>>>> [1] would
>>>>> become soon the upstream repository, so new contributions will need t=
o
>>>>> be done through merge-requests.
>>>>>
>>>>> The decision to migrate to a more modern repository system
>>>>> (freedesktop is
>>>>> indeed a gitlab instance) is clear and based on several proposed
>>>>> options, freedesktop turned out to be the best option. More
>>>>> information about this migration is comming soon.
>>>>>
>>>>> [1] https://gitlab.freedesktop.org/gnu-grub/grub/
>>>>> [2]
>>>>> https://lists.freedesktop.org/postorius/lists/grub-devel.lists.freede=
sktop.org/
>>>>>
>>>>> Signed-off-by: Marta Lewandowska <mlewando@redhat.com>
>>>>> Signed-off-by: Leo Sandoval <lsandova@redhat.com>
>>>>> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
>>>>> ---
>>>>>  MAINTAINERS | 10 ++++------
>>>>>  1 file changed, 4 insertions(+), 6 deletions(-)
>>>>>
>>>>> diff --git a/MAINTAINERS b/MAINTAINERS
>>>>> index eeef70f42f..2d7dcc2073 100644
>>>>> --- a/MAINTAINERS
>>>>> +++ b/MAINTAINERS
>>>>> @@ -14,10 +14,9 @@ file to get more information how to properly repor=
t
>>>>> this kind of bugs to
>>>>>  the maintainers.
>>>>>
>>>>>  The GRUB development happens on the grub-devel mailing list [1]. The
>>>>> latest
>>>>> -GRUB source code is available at Savannah git repository [2].
>>>>> -
>>>>> -Users can ask for help on the help-grub mailing list [3].
>>>>> +GRUB source code is available at freedesktop git repository [2].
>>>>>
>>>>> +Users can also ask for help on the same grub-devel mailing list [1].
>>>>>
>>>>>  List of past GRUB maintainers and people who strongly contributed to
>>>>> the project
>>>>>
>>>>>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
>>>>> @@ -32,6 +31,5 @@ strongly contributed to the project:
>>>>>    - Yoshinori K. Okuji.
>>>>>
>>>>>
>>>>> -[1] https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>> -[2]
>>>>> https://git.savannah.gnu.org/gitweb/?p=3Dgrub.git&view=3Dview+git+rep=
ository
>>>>> -[3]
>>>>> <https://git.savannah.gnu.org/gitweb/?p=3Dgrub.git&view=3Dview+git+re=
pository-[3]>
>>>>> https://lists.gnu.org/mailman/listinfo/help-grub
>>>>> +[1]
>>>>> https://lists.freedesktop.org/postorius/lists/grub-devel.lists.freede=
sktop.org/
>>>>> +[2] https://gitlab.freedesktop.org/gnu-grub/grub/
>>>>> --
>>>>> 2.52.0
>>>>>
>>>>>
>>>>> _______________________________________________
>>>>> Grub-devel mailing list
>>>>> Grub-devel@gnu.org
>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>
>>>>

--000000000000b3c8c6064ce9f15b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Great thanks!<br></div><div dir=3D"auto"><br></div><div d=
ir=3D"auto">I look forward to the new setup!</div><div dir=3D"auto"><br></d=
iv><div dir=3D"auto">Reviewed-by: Andrew Hamilton &lt;<a href=3D"mailto:adh=
amilt@gmail.com">adhamilt@gmail.com</a>&gt;</div><div><br><div class=3D"gma=
il_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fr=
i, Mar 13, 2026 at 10:20=E2=80=AFAM Leo Sandoval &lt;<a href=3D"mailto:lsan=
dova@redhat.com">lsandova@redhat.com</a>&gt; wrote:<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex"><div dir=3D"ltr">Thanks Andrew for collecting all these na=
mes. We are in contact with most of them, except Richard (whom I worked wit=
h previously) and Thomas.<div><br></div><div>The plan is to CC them on the =
incoming mail to make the transition as smooth as possible..</div></div><di=
v dir=3D"ltr"><div><br></div><div>Leo</div></div><br><div class=3D"gmail_qu=
ote"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Mar 12, 2026 at 2:53=E2=
=80=AFPM Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com" target=
=3D"_blank">adhamilt@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D=
"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(2=
04,204,204);padding-left:1ex"><div><div><div dir=3D"auto">For Buildroot it =
looks like they have a DEVELOPERS file in the root of the repo ( <div style=
=3D"font-size:inherit"><a href=3D"https://github.com/buildroot/buildroot/bl=
ob/master/DEVELOPERS" style=3D"font-size:inherit" target=3D"_blank">https:/=
/github.com/buildroot/buildroot/blob/master/DEVELOPERS</a></div>) and the f=
ollowing is associated with GRUB<br></div><div dir=3D"auto"><div style=3D"f=
ont-size:inherit"><a href=3D"mailto:thomas.petazzoni@bootlin.com" target=3D=
"_blank">thomas.petazzoni@bootlin.com</a></div><br></div></div><div><div di=
r=3D"auto">Yocto appears to have GRUB in the open embedded-core layer per:=
=C2=A0<div style=3D"font-size:inherit"><a href=3D"https://layers.openembedd=
ed.org/layerindex/branch/master/layer/openembedded-core/" style=3D"font-siz=
e:inherit" target=3D"_blank">https://layers.openembedded.org/layerindex/bra=
nch/master/layer/openembedded-core/</a></div><div style=3D"font-size:inheri=
t" dir=3D"auto">The maintainer is listed as=C2=A0<div style=3D"font-size:in=
herit" dir=3D"auto"><a href=3D"mailto:richard.purdie@linuxfoundation.org" s=
tyle=3D"font-size:inherit" target=3D"_blank">richard.purdie@linuxfoundation=
.org</a></div></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">For=
 distros it appears Redhat is covered.=C2=A0<br></div><div dir=3D"auto">Deb=
ian might be <div style=3D"font-size:inherit" dir=3D"auto"><a href=3D"mailt=
o:mate.kukri@canonical.com" style=3D"font-size:inherit" target=3D"_blank">m=
ate.kukri@canonical.com</a></div>=C2=A0Per=C2=A0<div style=3D"font-size:inh=
erit"><a href=3D"https://salsa.debian.org/grub-team/grub/-/commits/master?r=
ef_type=3DHEADS" style=3D"font-size:inherit" target=3D"_blank">https://sals=
a.debian.org/grub-team/grub/-/commits/master?ref_type=3DHEADS</a></div><br>=
</div><div dir=3D"auto">I saw something from Gentoo on this topic earlier s=
o they seem covered</div></div></div><div><div><div dir=3D"auto"><br></div>=
<div dir=3D"auto">For Suse I found maybe=C2=A0<div style=3D"font-size:inher=
it" dir=3D"auto"><a href=3D"mailto:mchang@suse.com" target=3D"_blank">mchan=
g@suse.com</a> from=C2=A0<div style=3D"font-size:inherit"><a href=3D"https:=
//build.opensuse.org/projects/openSUSE:Factory/packages/grub2/files/0001-00=
_header-Omit-loading-efi_uga-on-non-x86-EFI-platfo.patch?expand=3D1" style=
=3D"font-size:inherit" target=3D"_blank">https://build.opensuse.org/project=
s/openSUSE:Factory/packages/grub2/files/0001-00_header-Omit-loading-efi_uga=
-on-non-x86-EFI-platfo.patch?expand=3D1</a></div><div style=3D"font-size:in=
herit" dir=3D"auto"><br></div><div style=3D"font-size:inherit" dir=3D"auto"=
><br></div></div>For Arch I found =C2=A0<span style=3D"font-size:inherit"><=
a href=3D"mailto:eworm@archlinux.org" target=3D"_blank">eworm@archlinux.org=
</a></span><br><span style=3D"font-size:inherit">=C2=A0Per=C2=A0</span><div=
 style=3D"font-size:inherit"><a href=3D"https://archlinux.org/packages/core=
/x86_64/grub/" style=3D"font-size:inherit" target=3D"_blank">https://archli=
nux.org/packages/core/x86_64/grub/</a></div></div><div dir=3D"auto"><br></d=
iv><div dir=3D"auto">There are more variants I know but those are the bigge=
st ones I could think of, but feel free to double check me.<br></div><div d=
ir=3D"auto"><br></div><div dir=3D"auto">Thanks<br></div><div dir=3D"auto">A=
ndrew</div><div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gm=
ail_attr">On Thu, Mar 12, 2026 at 2:00=E2=80=AFPM Leo Sandoval &lt;<a href=
=3D"mailto:lsandova@redhat.com" target=3D"_blank">lsandova@redhat.com</a>&g=
t; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0p=
x 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div d=
ir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote"><div d=
ir=3D"ltr" class=3D"gmail_attr">On Thu, Mar 12, 2026 at 11:21=E2=80=AFAM An=
drew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com" target=3D"_blank">a=
dhamilt@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);p=
adding-left:1ex"><div dir=3D"auto">Will this info be updated on the=C2=A0<d=
iv style=3D"font-size:inherit"><a href=3D"https://www.gnu.org/software/grub=
/" style=3D"font-size:inherit" target=3D"_blank">https://www.gnu.org/softwa=
re/grub/</a></div>=C2=A0site?</div></blockquote><div><br></div><div>Yes, th=
at is the plan. In fact, not just the above but also these</div><div><br></=
div><div><br>- ML <a href=3D"https://www.gnu.org/software/grub/grub-mailing=
list.html" target=3D"_blank">https://www.gnu.org/software/grub/grub-mailing=
list.html</a><br>- Bugs <a href=3D"https://savannah.gnu.org/bugs/?group=3Dg=
rub/" target=3D"_blank">https://savannah.gnu.org/bugs/?group=3Dgrub/</a><br=
>- lore <a href=3D"https://lore.kernel.org/grub-devel/" target=3D"_blank">h=
ttps://lore.kernel.org/grub-devel/</a><br></div><div><br></div><div>These m=
ay take some time but volunteers are welcome to speed up the process.</div>=
<div><br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0p=
x 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=
=3D"auto"><br></div><div dir=3D"auto">Do you think this patch post will get=
 the attention from all the key users of Grub (like distribution maintainer=
s, Buildroot, Yocto, etc.) to start planning to update their build tools to=
 point to a new place?</div></blockquote><div><br></div><div>I do not think=
 so.=C2=A0</div><div><br></div><div>What do=C2=A0you think is the best way =
to reach the outside distro/buildroot/YP community?</div><div><br></div><di=
v>BTW, We will send an email soon with migration details as mentioned in th=
e commit description.</div><div>=C2=A0</div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204)=
;padding-left:1ex"><div dir=3D"auto"><br></div><div dir=3D"auto">Will some =
pointer be left in place from the current Git and mailing list to the new l=
ocation, and archive of the current list for future reference?</div></block=
quote><div><br></div><div>Good points, I&#39;m not sure of the best path bu=
t at least you pointed out what is needed. Let me talk to the team about it=
.</div></div></div><div dir=3D"ltr"><div class=3D"gmail_quote"><div>=C2=A0<=
/div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bo=
rder-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><b=
r></div><div dir=3D"auto">Thanks,</div><div dir=3D"auto">Andrew</div><div><=
br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Thu,=
 Mar 12, 2026 at 12:31=E2=80=AFPM Leo Sandoval via Grub-devel &lt;<a href=
=3D"mailto:grub-devel@gnu.org" target=3D"_blank">grub-devel@gnu.org</a>&gt;=
 wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px =
0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">We are a=
nnouncing the new place where the GRUB repository [1] will be hosted<br>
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
</blockquote></div></div>

--000000000000b3c8c6064ce9f15b--


--===============7052488629724064432==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7052488629724064432==--

