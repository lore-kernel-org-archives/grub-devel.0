Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AC0606A334
	for <grub-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=N/IqdkSF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aXtO3Y9M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=lists1p-gnu-org; h=From:To:Subject:Date:In-Reply-To:References:MIME-Version
	; bh=lueOI+8Ql+gbWutetlMdYFV5KzytZJtzBOxq/1PlsAs=; b=N/IqdkSFvIJFoKfN0bvd3aYg
	iyKwcpU7v+GZ50T5orlga2hHu9IuSRuzO1OtwaG4d11/818hedP8S5H4aStx48pEGdxtK+U/TVj5a
	tREE8kiuuNDg9GPe9EpWRKXQLDZOnEfKxEa4rs9/k8Ofi5PhMvJEj+SimR/C2MYMUL6CNeII0+m/m
	Fs5d8+f6j1Kp027win6oXu4k+kakv7cPTd9a/8KZBbg3yIoTgwtmpcw0ZKDU3M0biJHRPbuqpDqVJ
	vWhj+lOsULOf/ZHHl8f4lB8FsoqH7U/z0UX6LgJYTPnkE4XkyeDNl6tyRtsy+YKde5fA48f6/iZ6e
	04xg8pXufg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xg71F-0006nL-GO; Tue, 22 Dec 2026 16:03:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <josherna@redhat.com>)
 id 1xg5vx-0000wK-9B
 for grub-devel@gnu.org; Tue, 22 Dec 2026 14:54:05 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <josherna@redhat.com>)
 id 1xg5vv-00036w-CV
 for grub-devel@gnu.org; Tue, 22 Dec 2026 14:54:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797969242;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=yGDarrVrUuQaMFiet4KxK3TD0OsaA9w05f5fWrARoTI=;
 b=aXtO3Y9MOADUcQZd2pyu4WT0PLbFGBA39rA0Tg3NxiQLDUSxsMl6jXxqhmdawy1PX758JW
 DZPPtJ+g/62PFR9JLO2xKbxbos4aX6t7MvAPDlrhzJL2dH6NN5cexolTGQseikaGtzVHrn
 1y0YOPACp6q7iasAfzeaGnfEL6mt93Q=
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com
 [209.85.215.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-636-ZvlYYlQDNYq0mJfOY_WcLQ-1; Tue, 22 Dec 2026 19:52:46 +0000
X-MC-Unique: ZvlYYlQDNYq0mJfOY_WcLQ-1
X-Mimecast-MFC-AGG-ID: ZvlYYlQDNYq0mJfOY_WcLQ_1797969165
Received: by mail-pg1-f197.google.com with SMTP id
 41be03b00d2f7-cc7361c62b9so846337a12.3
 for <grub-devel@gnu.org>; Tue, 22 Dec 2026 11:52:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797969165; x=1798573965;
 h=content-type:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yGDarrVrUuQaMFiet4KxK3TD0OsaA9w05f5fWrARoTI=;
 b=ba98/lbxjOb/cJuYjlgiYBaLMDLTg7FeqNYrr/8IQvT4RPaxxeyQFyxWQLvhlyX8o7
 haWZAyUmJt67WSACOQIyBR2MR9/PrKu9ywx5jmsTqRiN/ACYGTHp8I/sCqX0Ln/SWyHY
 B9qdOIwi+DlHLYpwXRnpch+ihvq8AtcjMQ2DONktISsqj6QvAhta7bn0GIUOuIKlZwnM
 n2UnHqbpefl/B46oIL1hrA6lYATrDelJKkWo3LQGXspdRG4Z0UIYs9C+WGGOobaOoI7i
 cxgkbKm25xA+EKtjGokMBPSY9rGues3iGEGl42SgG+iTHjlfwpFATuwpql6OJIlXt1Zv
 ZXqQ==
X-Gm-Message-State: AB4q+uGbViaQiUXQ8B24C7PZythXL8QO0fsmNCYc2SYQUXBw0Ip5+Bnp
 dyiC6HBfPihMSmWj6LPsDMg+Rp3aljBHy5R2rIX4soSVIJnIdNctnoKJqNiiyTO6W9fFObHLBQp
 F1mR6GKAqJmKzClDfkwm4FCAZMlrk1vfaBHoEb5bu1wEaGAagz58RDyMiXDcXDaokOtNjF6g07r
 zBSea7ZLfMi8sI0Gx6rD05TycaK/1gYgBM8nKcWA==
X-Gm-Gg: AZFdTZfnhamOtClyACtaUoUmqToBhfomIpKXtBZ/6TNhjValaP0SDnQNkKwDbUoMExs
 VsB6Dc8+BrKNdz8tt0ZiaMwBnzj2A2XxOgD81lnmOXojA3vzHta/4WNrMn2uqSN40i5wgwcOCg2
 hLf2TTwjOuv+RP+Mxi9PxirUIyigHVZuv0zt4kYQCun9B6w3m7+BdlbQ1qxVZf/z03CPw=
X-Received: by 2002:a05:6a20:94cb:b0:414:98ed:1101 with SMTP id
 adf61e73a8af0-430dde037bbmr3321102637.66.1797969164809; 
 Tue, 22 Dec 2026 11:52:44 -0800 (PST)
X-Received: by 2002:a05:6a20:94cb:b0:414:98ed:1101 with SMTP id
 adf61e73a8af0-430dde037bbmr3321082637.66.1797969164271; Tue, 22 Dec 2026
 11:52:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <179785424840.688048.7835551904072928458@otcaix.iscas.ac.cn>
In-Reply-To: <179785424840.688048.7835551904072928458@otcaix.iscas.ac.cn>
Date: Tue, 22 Dec 2026 13:52:32 -0600
X-Gm-Features: Aa3M54r78d4LyNBIAjRS1d3q-LDxHB7qVCo85_EvTODo8uA8ccD5ezClyCWy7sg
Message-ID: <CAAR_y-TkpJcZEVJmq+5a_a57UouFzrVs1LWXOvR1-HUcL5MgqQ@mail.gmail.com>
Subject: Re: [BUG] kern/riscv/dl.c and grub-mkimagexx.c: missing range checks
 on branch/jal relocations
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: AZOsWJ9OSWZIHHELVjWjvsofAKETkg9a7z3m1RuyZ18_1797969165
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=josherna@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 22 Dec 2026 16:03:33 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
From: Josue Hernandez via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Josue Hernandez <josherna@redhat.com>
Content-Type: multipart/mixed; boundary="===============5963999403513610860=="
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5963999403513610860==
Content-Type: multipart/alternative; boundary="0000000000005a990c06633e5188"

--0000000000005a990c06633e5188
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Bugs are now commonly reported on the freedesktop gitlab repository the
project has moved from Savannah there.
Check if the issue is present in the upstream code and if it is not raise a
work item.

Here is a link for contributing on the freedesktop GitLab:
https://gitlab.freedesktop.org/gnu-grub/grub/-/raw/master/CONTRIBUTING

Best Regards
Josue Hernandez

On Mon, Dec 21, 2026 at 9:09=E2=80=AFAM wangyang <wangyang25@otcaix.iscas.a=
c.cn>
wrote:

> In both grub-core/kern/riscv/dl.c (lines 164, 177, 207, 221) and
> util/grub-mkimagexx.c (lines 1425, 1435, 1459, 1470), the RISC-V relocati=
on
> handlers for R_RISCV_BRANCH, R_RISCV_JAL, R_RISCV_RVC_BRANCH, and
> R_RISCV_RVC_JUMP encode the PC-relative offset `off` directly without
> checking alignment or signed immediate range (unlike R_RISCV_CALL /
> CALL_PLT
> right beside them, which check `off !=3D (grub_int32_t) off`).
>
> If `off` exceeds the signed range:
> - R_RISCV_BRANCH: [-4096, 4094] (13-bit signed even)
> - R_RISCV_JAL: [-1048576, 1048574] (21-bit signed even)
> - R_RISCV_RVC_BRANCH: [-256, 254] (9-bit signed even)
> - R_RISCV_RVC_JUMP: [-2048, 2046] (12-bit signed even)
> the upper bits are silently truncated and execution jumps to the wrong PC=
.
>
> Note: verified against rhboot/grub2 fedora-46 (please disregard if alread=
y
> addressed on Savannah master).
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--0000000000005a990c06633e5188
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<div><br></div><div>Bugs are now commonly=C2=A0reported=
 on the freedesktop gitlab repository=C2=A0the project has moved from Savan=
nah there.<br></div><div>Check if the issue is present in the upstream code=
 and if it is not raise a work item.<div><br></div><div>Here is a link for =
contributing on the freedesktop GitLab:</div><div><a href=3D"https://gitlab=
.freedesktop.org/gnu-grub/grub/-/raw/master/CONTRIBUTING" target=3D"_blank"=
>https://gitlab.freedesktop.org/gnu-grub/grub/-/raw/master/CONTRIBUTING</a>=
</div></div><div><br></div><div>Best Regards<br></div><div>Josue Hernandez<=
/div></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D=
"ltr" class=3D"gmail_attr">On Mon, Dec 21, 2026 at 9:09=E2=80=AFAM wangyang=
 &lt;<a href=3D"mailto:wangyang25@otcaix.iscas.ac.cn">wangyang25@otcaix.isc=
as.ac.cn</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-le=
ft:1ex">In both grub-core/kern/riscv/dl.c (lines 164, 177, 207, 221) and<br=
>
util/grub-mkimagexx.c (lines 1425, 1435, 1459, 1470), the RISC-V relocation=
<br>
handlers for R_RISCV_BRANCH, R_RISCV_JAL, R_RISCV_RVC_BRANCH, and<br>
R_RISCV_RVC_JUMP encode the PC-relative offset `off` directly without<br>
checking alignment or signed immediate range (unlike R_RISCV_CALL / CALL_PL=
T<br>
right beside them, which check `off !=3D (grub_int32_t) off`).<br>
<br>
If `off` exceeds the signed range:<br>
- R_RISCV_BRANCH: [-4096, 4094] (13-bit signed even)<br>
- R_RISCV_JAL: [-1048576, 1048574] (21-bit signed even)<br>
- R_RISCV_RVC_BRANCH: [-256, 254] (9-bit signed even)<br>
- R_RISCV_RVC_JUMP: [-2048, 2046] (12-bit signed even)<br>
the upper bits are silently truncated and execution jumps to the wrong PC.<=
br>
<br>
Note: verified against rhboot/grub2 fedora-46 (please disregard if already<=
br>
addressed on Savannah master).<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
<br>
</blockquote></div>

--0000000000005a990c06633e5188--



--===============5963999403513610860==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5963999403513610860==--


