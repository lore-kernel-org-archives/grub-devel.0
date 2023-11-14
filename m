Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5BF85C4332F
	for <grub-devel@archiver.kernel.org>; Tue, 14 Nov 2023 18:22:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r2y34-000636-IN; Tue, 14 Nov 2023 13:22:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1r2y32-00062p-Lk
 for grub-devel@gnu.org; Tue, 14 Nov 2023 13:22:04 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1r2y30-0004CW-UN
 for grub-devel@gnu.org; Tue, 14 Nov 2023 13:22:04 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-28120aa1c24so4917176a91.0
 for <grub-devel@gnu.org>; Tue, 14 Nov 2023 10:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1699986121; x=1700590921; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=UkLIiFUD4Zls1fjoFQCnt3yDxLFTuuRdh4Wn0Ut5IUs=;
 b=WzTQo1m7Y7sIlV+0pJ48/kiJyT0BXkb05qgpC1c3VypBME2DA/+LRPDs8uwM50MMMk
 zIDYA7kl+KSQo1L4UIDakQ8RgOiXl4+Ask3J25StqllntIcH3IMQt8AR+OO2jNjPSE8g
 TmgjjWXXIr9w7sZFF8+wJ3wwG1k66q0ErQDILauahpik9qOdHcaTOneyAqiBbAbFT+F0
 unTEvHD5vxp4dQzI63Cx/cvfwipIcffvW/oEYuAloebs+Yvzem8CNBtyOLCvmCsQ2tln
 YIDlbNOK4nlUpEYkUl1Q1MQgr7o4hGnCk3sKxV1+CD1jTfhiXI4+JVQ7RQ1pmWawO0Pz
 VhVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1699986121; x=1700590921;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=UkLIiFUD4Zls1fjoFQCnt3yDxLFTuuRdh4Wn0Ut5IUs=;
 b=Cu+ns1Z5mMhL6kcWLzi3KR06ndBfxHSR9ZUEa4hs63OofNEmRMneuQf+GufqSClrAT
 rwD3jxbMlYMhl7+hoFkZ3chlN2LQrqGIrEVhslL4TBb6LLiUsUkSJxkPHEFnn6qOTVck
 2GMQ5ep2q/SFC4vbY8FG6ghiqPu3RuWyiJxIuEh+e9eQOySiukvtSQVlFYfHK6gKdobO
 YCwM+ByKRsI+DPJJcO2g7s8KSa8uaEloHYbxhok1IqpOZsTV8J8ipjXfdxlHUSGo5cnv
 an/aIF1iPbt9g2gyO3WFNPBiOL54RVMqaAsfOC9QpG56DUSzA05pzCGtVS5rikqzYGRh
 2pVA==
X-Gm-Message-State: AOJu0Yw7oFbj3z1M6z7o+qVbRooesGR71w312++IOki2HmT1O1rQ8Az0
 /LJ/fFk60Kkag3AF3fsjZZ27e8PlbcV1twXdQcE=
X-Google-Smtp-Source: AGHT+IFqIms8cZlM3pdD50JLmEoCELk/7hLnLyxbd8AS80CUK9JwJs+Mgcs6VZ/pGRRzi1ExYx/vhQERwHwaHd86pXs=
X-Received: by 2002:a17:90a:188:b0:27d:c36:e12c with SMTP id
 8-20020a17090a018800b0027d0c36e12cmr8893518pjc.9.1699986120804; Tue, 14 Nov
 2023 10:22:00 -0800 (PST)
MIME-Version: 1.0
References: <20231114164453.374438-1-osteffen@redhat.com>
In-Reply-To: <20231114164453.374438-1-osteffen@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 14 Nov 2023 19:21:49 +0100
Message-ID: <CAEaD8JPEj5PU3_vN9N5hZ2R7Ra39pCPevXCXx+YNE6pKaCAQXQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] Bli: fix hidden module dependency
To: Oliver Steffen <osteffen@redhat.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <dkiper@net-space.pl>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=phcoder@gmail.com; helo=mail-pj1-x1031.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============8708178997947052317=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8708178997947052317==
Content-Type: multipart/alternative; boundary="000000000000da9130060a20dc71"

--000000000000da9130060a20dc71
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

In general series looks good. Few comments:
* I'm unsure about the name. It seems to suggest that people put the
dependencies there by default while in fact it's the last place for it.
Maybe extra_deps.lst?
* EFI supports both GPT and msdos. GPT is a more common choice but I still
think that a dependency on part_msdos is warranted
* Please elaborate commit message as to why bli needs those mods rather
than "not functions properly". Detail that it needs to identify partitions.


Le mar. 14 nov. 2023, 17:45, Oliver Steffen <osteffen@redhat.com> a =C3=A9c=
rit :

> The bli module has a hidden/implicit dependency on the part_gpt module.
> The part_gpt module has to be loaded before the bli module.
> This dependency is not picked up automatically by the build system
> because the bli module does not use any function of part_gpt. It just
> expects Grub to be able to parse GPT formatted disks.
>
> This series introduces a mechanism that allows specifying module
> dependencies explicitly in a new file called explicit_dependencies.lst.
>
> An explicit dependency is then added for the bli module on the part_gpt
> module.
>
> Oliver Steffen (2):
>   Allow explicit module dependencies
>   bli: Add explicit dependency on the part_gpt module
>
>  grub-core/Makefile.am               | 4 ++--
>  grub-core/explicit_dependencies.lst | 1 +
>  grub-core/genmoddep.awk             | 4 ++++
>  3 files changed, 7 insertions(+), 2 deletions(-)
>  create mode 100644 grub-core/explicit_dependencies.lst
>
> --
> 2.41.0
>
>

--000000000000da9130060a20dc71
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>In general series looks good. Few comments:<div dir=
=3D"auto">* I&#39;m unsure about the name. It seems to suggest that people =
put the dependencies there by default while in fact it&#39;s the last place=
 for it. Maybe extra_deps.lst?</div><div dir=3D"auto">* EFI supports both G=
PT and msdos. GPT is a more common choice but I still think that a dependen=
cy on part_msdos is warranted=C2=A0</div><div dir=3D"auto">* Please elabora=
te commit message as to why bli needs those mods rather than &quot;not func=
tions properly&quot;. Detail that it needs to identify partitions.</div><br=
><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le ma=
r. 14 nov. 2023, 17:45, Oliver Steffen &lt;<a href=3D"mailto:osteffen@redha=
t.com">osteffen@redhat.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex">The bli module has a hidden/implicit dependency on the =
part_gpt module.<br>
The part_gpt module has to be loaded before the bli module.<br>
This dependency is not picked up automatically by the build system<br>
because the bli module does not use any function of part_gpt. It just<br>
expects Grub to be able to parse GPT formatted disks.<br>
<br>
This series introduces a mechanism that allows specifying module<br>
dependencies explicitly in a new file called explicit_dependencies.lst.<br>
<br>
An explicit dependency is then added for the bli module on the part_gpt<br>
module.<br>
<br>
Oliver Steffen (2):<br>
=C2=A0 Allow explicit module dependencies<br>
=C2=A0 bli: Add explicit dependency on the part_gpt module<br>
<br>
=C2=A0grub-core/Makefile.am=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0| 4 ++--<br>
=C2=A0grub-core/explicit_dependencies.lst | 1 +<br>
=C2=A0grub-core/genmoddep.awk=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0| 4 ++++<br>
=C2=A03 files changed, 7 insertions(+), 2 deletions(-)<br>
=C2=A0create mode 100644 grub-core/explicit_dependencies.lst<br>
<br>
-- <br>
2.41.0<br>
<br>
</blockquote></div></div></div>

--000000000000da9130060a20dc71--


--===============8708178997947052317==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8708178997947052317==--

