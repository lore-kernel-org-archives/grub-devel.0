Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9C8D5F5A8C6
	for <grub-devel@archiver.kernel.org>; Mon, 20 Apr 2026 21:08:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1wEvrB-0001l1-AE; Mon, 20 Apr 2026 17:08:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1wEvr9-0001ka-Cr
 for grub-devel@gnu.org; Mon, 20 Apr 2026 17:08:35 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1wEvr7-0003rR-Tm
 for grub-devel@gnu.org; Mon, 20 Apr 2026 17:08:35 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1776719311;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=PGWuFt4c0ijQC5JfqWCz0XTRJmDx+CL2YT74fONWe7c=;
 b=aHE7fMjdohHBL++jznov2xrHUfwuUkV3AYYUB4eraaySdR8b6dr9P+kzCkzSHp4qR+po9i
 utK0VKCm81lcTMFp/H3OG7XNQFM/JY8jt47Ey78QSi98tanymZdNtViePG8DZxCOiB+fE9
 o+hKhvXUI/Qw7gL06yU1eTIUs31rRz4=
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-176-m-kphXTUMdyxjckjhD2gpA-1; Mon, 20 Apr 2026 17:08:29 -0400
X-MC-Unique: m-kphXTUMdyxjckjhD2gpA-1
X-Mimecast-MFC-AGG-ID: m-kphXTUMdyxjckjhD2gpA_1776719309
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-50d812c898cso97972351cf.1
 for <grub-devel@gnu.org>; Mon, 20 Apr 2026 14:08:29 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1776719309; x=1777324109;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=PGWuFt4c0ijQC5JfqWCz0XTRJmDx+CL2YT74fONWe7c=;
 b=k1uTxtMErfv6xRAmwRVZlFyJaKHE3Sfv/ZcoXjUrW2jEyU568tmAVA6i7ZyX74njT9
 rgJ2uHlxIYwGFInMjSfdytP0IjVt+QXxG2M8YTq96x8Dxtwr6amTzkNr14g6tV/tdR7G
 hDT10kM7SmoVjVdTM5fPVSNvdqk2MFugazWaob5Qp3K7N52LtC0MO03lVd1yQxKLejb2
 U30AQrlPbkusWFSr9LV55aZ2hcZgSRqmPT12LwGMAxGSmn9IZ1EItRFQK6LWFsDpKcsC
 MzjIbBvruGyt+A+/HcUwizeHJRxJnImcCbpXnhSRZfszL166x4ig50SdOXzGsGcEQbrr
 HPYw==
X-Gm-Message-State: AOJu0YzYt9AbkpHAKRWrhv7ppGJzFDS5SYhdoRcQLoNEz0DK+DJcT28w
 AmWJZZ5jV7kIl/JqLYim2L2jXCUTdD+XdoLhFhPlLpvmJJ76wG97qCTSyJ7LLVANpZlit3ziG/y
 D/gt6K1mCz6Fa3SlS0vgWHx9qM8LFyChLVWfFs0ZKRGtHUIG2wEwAx9scDPCQbl4rmkiRaMJs0P
 yey5/lBY34Ks8EshgryVK8oPT4MI6V9xyrVPs=
X-Gm-Gg: AeBDietBx8h9cknBW+Gb1o61jXIZgmgz6AOxn3/ceC06Gp3I3Q7mK1sua0SSg5ox2+m
 Z8YSPpfHH5Z6Lp8EZjHrxTWvz5jo/gpm5TE9X06MZXKVooigHHlAfq73SsVads4CnvPxir9FRi1
 9dpjN+arFtWuc2vewp00zw28AUrVdFQuPTFIX8c6+ALLZ2/KQBVtBOu4JJ+P2jgok8M2SxNchnx
 zSdYaKndgRZAaj12G9cWu3Y3QgNamp125VywABjtDWGvqHlD/J3Np+UG8BWvvdf7zDbmWOsVH0y
 Hhf/4ezCu5/4SEulsQ==
X-Received: by 2002:a05:622a:82:b0:50d:91e3:b668 with SMTP id
 d75a77b69052e-50e36bf6b6cmr220824501cf.20.1776719309109; 
 Mon, 20 Apr 2026 14:08:29 -0700 (PDT)
X-Received: by 2002:a05:622a:82:b0:50d:91e3:b668 with SMTP id
 d75a77b69052e-50e36bf6b6cmr220824011cf.20.1776719308569; Mon, 20 Apr 2026
 14:08:28 -0700 (PDT)
MIME-Version: 1.0
References: <CACF7NTgLgnbduT4_HgOOscZ1VaWKY52B=XR-XQSwPV1zEqxnMA@mail.gmail.com>
In-Reply-To: <CACF7NTgLgnbduT4_HgOOscZ1VaWKY52B=XR-XQSwPV1zEqxnMA@mail.gmail.com>
Date: Mon, 20 Apr 2026 15:08:17 -0600
X-Gm-Features: AQROBzBnwE-jrTT0PDLPW3_keJU15uBNWEMhM2yLPMQ6qzFn5drcwrAS2ygwr0g
Message-ID: <CACF7NTiS7p2sWiakTE86ZN9E93twVbj=y8n5FqYb7imp6U-WeQ@mail.gmail.com>
Subject: Re: GRUB MR status at freedesktop: Reviewed-by and Tested-by not yet
 on merge commits
To: grub-devel@lists.freedesktop.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: JtGMazZCRs6LtskQEsrRcgTgPJuRi9awfg72vryLvDU_1776719309
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
Content-Type: multipart/mixed; boundary="===============1630097435119595907=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1630097435119595907==
Content-Type: multipart/alternative; boundary="00000000000040d3bf064feab36d"

--00000000000040d3bf064feab36d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

If you have pending MRs to be merged, please manually add the corresponding
Git commit trailers to your commit descriptions for the moment.

The marge-bot, which in theory would handle these additions based on
approver data,  isn't ready yet. I'll keep you updated if anything changes.

Leo


On Mon, Apr 13, 2026 at 1:57=E2=80=AFPM Leo Sandoval <lsandova@redhat.com> =
wrote:

> As you may have noticed, several MRs have been merged but several others
> are still pending. MR merge rate has been delayed because we are still
> working to include Git commit trailers, such as `Reviewed-by:` and
> `Tested-by:`. Including this metadata in every merge commit is quite
> important as you know. BTW, The `Signed-off` is now part of the CI, so if
> it's missing, the MR's pipeline will fail soon.
>
> Fortunately on fdo (freedesktop) there is a bot (marge-bot) that can help
> us include this data, but it is still not fully working as expected. You
> can see the latest status at [1].
>
> If you know of a better way to, please include your feedback at [1].
>
> Leo
>
> [1] https://gitlab.freedesktop.org/gnu-grub/grub/-/work_items/3
>

--00000000000040d3bf064feab36d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>If you have pending MRs to be merged, please manually=
=C2=A0add the corresponding Git commit trailers to your commit descriptions=
 for the moment.</div><div><br></div><div>The marge-bot, which in theory wo=
uld handle these additions based on approver data,=C2=A0 isn&#39;t ready ye=
t. I&#39;ll keep you updated if anything changes.</div><div><br></div><div>=
Leo</div><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote gmail_quo=
te_container"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Apr 13, 2026 at=
 1:57=E2=80=AFPM Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com">ls=
andova@redhat.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);p=
adding-left:1ex"><div dir=3D"ltr">As you may have noticed, several MRs have=
 been merged but several others are still pending. MR merge rate has been d=
elayed because we are still working to include Git commit trailers, such as=
 `Reviewed-by:` and `Tested-by:`. Including this metadata in every merge co=
mmit is quite important as you know.=C2=A0BTW, The `Signed-off` is now part=
 of the CI, so if it&#39;s missing, the MR&#39;s pipeline will fail soon.<b=
r><br>Fortunately on fdo (freedesktop) there is a bot (marge-bot) that can =
help us include this data, but it is still not fully working as expected. Y=
ou can see the latest status at [1].<br><br>If you know of a better way to,=
 please include your feedback at [1].<div><br></div><div>Leo<br><br>[1] <a =
href=3D"https://gitlab.freedesktop.org/gnu-grub/grub/-/work_items/3" target=
=3D"_blank">https://gitlab.freedesktop.org/gnu-grub/grub/-/work_items/3</a>=
</div></div>
</blockquote></div></div>

--00000000000040d3bf064feab36d--



--===============1630097435119595907==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1630097435119595907==--


