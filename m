Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9E413F531CA
	for <grub-devel@archiver.kernel.org>; Mon, 13 Apr 2026 19:57:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1wCNPV-00087g-Aq; Mon, 13 Apr 2026 15:57:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1wCNPT-00087F-70
 for grub-devel@gnu.org; Mon, 13 Apr 2026 15:57:27 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1wCNPR-0004Lt-0s
 for grub-devel@gnu.org; Mon, 13 Apr 2026 15:57:26 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1776110242;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
 bh=9JWHcLxuNhVfdEEl5qOXdZASupijT7sTMS3s80T4VRQ=;
 b=D4yAjgb73eK/av4CD4pe8uRnV4syEtN4Royq4PNs5EtyooIq9rQdOF8O7TM1xudLxC7vVz
 qM8xr1dp9D6p96holAKrbjwwB1mkl8XjkUtJpHNPJIvN1G3R4I4KwM8/KipAAcEIRbWTTE
 1NxIi6QFhQsQ4Zya0eEyg/DX+k9zNE4=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-261-1Wr7S5miOs6IZkWzusEzHw-1; Mon, 13 Apr 2026 15:57:20 -0400
X-MC-Unique: 1Wr7S5miOs6IZkWzusEzHw-1
X-Mimecast-MFC-AGG-ID: 1Wr7S5miOs6IZkWzusEzHw_1776110239
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-8aca3b7b536so42501196d6.3
 for <grub-devel@gnu.org>; Mon, 13 Apr 2026 12:57:19 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1776110239; x=1776715039;
 h=cc:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=9JWHcLxuNhVfdEEl5qOXdZASupijT7sTMS3s80T4VRQ=;
 b=ZPjIcBmNxNJ1P7fg6HSrurriD8w+NNnnHraHlBrH7bpAH18DVCqm0LOH5SGnxcRBAZ
 uzE+2Bwy64vuZH+F90n/taRBMKNlxiY/E3Ctvvw5KKmLh/o47C4yd97BjNrApyH2orwS
 ejeTF+gQqUa6XfP2nJ5pVEdqiGQEgflubebJ4gtfTP/sw2iHjjdIYC0VofGn3fZjGzoG
 8m3kjnbU/+Ca98Dw+YCRppeFHWmXKtDD4/4JChDm3iGXhvpj5MrpZWM421bH7KOQ2ZAf
 JMLozIi2Rb96IOoLKMN+z2gF4V+LiLJikv7XqjuKdYYhdSX9C8wZddxDg5jIpKGWh8Ah
 F4ew==
X-Gm-Message-State: AOJu0YylGwWW/LGxpTRqRc1gyx4Z/ILt1RID//nEFp6sSnYlBtKsYyJp
 7kPzBEHsDb2+7I/m8OXnzxBm1BUVg1hI3ABFwA+9ZnT51mhJmMB7iTj/cHSr57iKv/pVEFkZBT5
 RbiCTMv+4PgZWCr0yYj3f8LCkGsTtf0w55Hw81RtK3owdRFk2Ua4yXIK3LPDGWLPL1jT1PYcHo5
 uVyRGJFjH+oMLOUsgVAedK5Ugj888=
X-Gm-Gg: AeBDietkjLBewHjjT6EX3eKGsa7KZ8hzo6ssnEQlX7MCTLIBfKBNnrwpbfcGH/hiwxW
 Yap6sGRkfTdY+rG09w2Ji7GwvczUSCWE/6Axfw4iQiq/JknTXyIJGm7U3z5mlVTg3u0YegpBBwb
 X/AXmrtFttRotNy9aybokUDoxJMm9WDutEtpSuzMhlmpmThBTiIqwE2CF6AI30kFVRL9KKEMTeB
 /sX6h+AP6wAvXMBtzCqLmOKUnfgNO2npX+VFxhSapo+/QhtvrOdiqG46bYQ232C9eActibT8Ode
 L8UVPo4=
X-Received: by 2002:a05:6214:e86:b0:8ac:b677:c3fc with SMTP id
 6a1803df08f44-8acb677caf0mr50221546d6.51.1776110238419; 
 Mon, 13 Apr 2026 12:57:18 -0700 (PDT)
X-Received: by 2002:a05:6214:e86:b0:8ac:b677:c3fc with SMTP id
 6a1803df08f44-8acb677caf0mr50220786d6.51.1776110237658; Mon, 13 Apr 2026
 12:57:17 -0700 (PDT)
MIME-Version: 1.0
Date: Mon, 13 Apr 2026 13:57:07 -0600
X-Gm-Features: AQROBzBAjf0EFVKgZVwsM1w-xCeyIrdBnXkkEV9CMD_hA7Nc2hoJFkGDd6Cr4c0
Message-ID: <CACF7NTgLgnbduT4_HgOOscZ1VaWKY52B=XR-XQSwPV1zEqxnMA@mail.gmail.com>
Subject: GRUB MR status at freedesktop: Reviewed-by and Tested-by not yet on
 merge commits
To: grub-devel@lists.freedesktop.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: WVo2mdSIKeG1zBfgxSW94Eaue1OEFaJXVOitr-URVTQ_1776110239
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.54,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============5415394382887813508=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5415394382887813508==
Content-Type: multipart/alternative; boundary="000000000000cc3f82064f5ce37a"

--000000000000cc3f82064f5ce37a
Content-Type: text/plain; charset="UTF-8"

As you may have noticed, several MRs have been merged but several others
are still pending. MR merge rate has been delayed because we are still
working to include Git commit trailers, such as `Reviewed-by:` and
`Tested-by:`. Including this metadata in every merge commit is quite
important as you know. BTW, The `Signed-off` is now part of the CI, so if
it's missing, the MR's pipeline will fail soon.

Fortunately on fdo (freedesktop) there is a bot (marge-bot) that can help
us include this data, but it is still not fully working as expected. You
can see the latest status at [1].

If you know of a better way to, please include your feedback at [1].

Leo

[1] https://gitlab.freedesktop.org/gnu-grub/grub/-/work_items/3

--000000000000cc3f82064f5ce37a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">As you may have noticed, several MRs have been merged but =
several others are still pending. MR merge rate has been delayed because we=
 are still working to include Git commit trailers, such as `Reviewed-by:` a=
nd `Tested-by:`. Including this metadata in every merge commit is quite imp=
ortant as you know.=C2=A0BTW, The `Signed-off` is now part of the CI, so if=
 it&#39;s missing, the MR&#39;s pipeline will fail soon.<br><br>Fortunately=
 on fdo (freedesktop) there is a bot (marge-bot) that can help us include t=
his data, but it is still not fully working as expected. You can see the la=
test status at [1].<br><br>If you know of a better way to, please include y=
our feedback at [1].<div><br></div><div>Leo<br><br>[1] <a href=3D"https://g=
itlab.freedesktop.org/gnu-grub/grub/-/work_items/3">https://gitlab.freedesk=
top.org/gnu-grub/grub/-/work_items/3</a></div></div>

--000000000000cc3f82064f5ce37a--



--===============5415394382887813508==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5415394382887813508==--


