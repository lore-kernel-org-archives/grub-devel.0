Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2CD7A106ACDD
	for <grub-devel@archiver.kernel.org>; Thu, 12 Mar 2026 19:12:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w0lSV-0005CI-Nj; Thu, 12 Mar 2026 15:12:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w0lST-0005BF-Gx
 for grub-devel@gnu.org; Thu, 12 Mar 2026 15:12:33 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w0lSR-00011z-Fs
 for grub-devel@gnu.org; Thu, 12 Mar 2026 15:12:33 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1773342749;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Fx/+3S49YHJcMSBeRV9oV1qRm28xj+Q4LN0yMfjcyiI=;
 b=VfWVFn9QnX0cS/Xqy0qB6NxmY6yMvV3rTSR9PzgnndlJNBctsUCJJFhh6hhvR2b2tliBCz
 8QSSFoihamIuTQzX8D2udr4NeeT9pSyQ9xTWOn3E5vpql6hn+6FJE/4WsDdD2o7AqGsln+
 kSLYfOZfR9cuIVqLPDnE0dBpBpoVu/M=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-631-MVVs6HfxNlaiPuorDeZCgA-1; Thu, 12 Mar 2026 15:12:28 -0400
X-MC-Unique: MVVs6HfxNlaiPuorDeZCgA-1
X-Mimecast-MFC-AGG-ID: MVVs6HfxNlaiPuorDeZCgA_1773342747
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-899e76aa555so114395286d6.2
 for <grub-devel@gnu.org>; Thu, 12 Mar 2026 12:12:27 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1773342747; x=1773947547;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Fx/+3S49YHJcMSBeRV9oV1qRm28xj+Q4LN0yMfjcyiI=;
 b=MCouk3oEjdP6DZqwXO85vOMyMnMU56ifBch+P+nRF/mDtPYxKNVz+CzMhKIayUMJBP
 VT3pizfL2genPBBFNVeSq4tTwyrBAgfbfoYjPCAXUi2xt55thmtUwgqbmG48EM6CKBhH
 W/YotGrP+v1QHdDHcF9Kp7NKb+9V0fw8aDxuDdhHtxv/yJ0Uc0Av4OLLsDq/uBcPyiUR
 cBTrjlU0V5a33e/PocUPXnFeOAUL5i7gDpy0sucwYzmekkgQgCONxR1iT+BAhfNBP/jr
 bpL7Q6LUjEfKFnRtA8Wna91kiJfuN5EFMJYzRiLx1lmlRvcbf0sCymo9GYQTV3RZqYVT
 BWQQ==
X-Gm-Message-State: AOJu0YxMmj1u0s/k8RF+gyImfL7daWQED9RnYqBKpOEuZLfD4TvJj8Dw
 rY7caX+h+pXE2Wke96f1eKu4C09JpyPQcloW28udeEHTpZW8wR6AF0WdY6yAx3BvomC1gn/wiY/
 MORCgjJsrppHiDxy86tA+RhHa125Oo2w3hXLa5TZRC3YDlV7A9IOf0BdD1KLztd4PMJFcUA/NLz
 wC4NxEiiABVzFCAu9QsW/EXWRL6+HggBaVNTjl3Q==
X-Gm-Gg: ATEYQzy6ffkablEnsybLVoHhVBkprFTj+ID4w+oWwfibqQX5C/TEUeq0WoAwk+kxJGi
 576Naa304VsQl3V+CK8tKrICQVx4qw0tZ7n2k3BM7cRxvtUj6MGhLOuiQNFy22P0Cync3LfAcYi
 VdaT0hgZjBpdoBvVPH0kvc/MYVT7uhP3SIx3zWan0rQ/Kib0r7Saah5evKFxahlwT2CpB4RMwf9
 1GtjA==
X-Received: by 2002:a05:6214:cce:b0:89a:13a5:779c with SMTP id
 6a1803df08f44-89a81d30e96mr15212686d6.21.1773342747209; 
 Thu, 12 Mar 2026 12:12:27 -0700 (PDT)
X-Received: by 2002:a05:6214:cce:b0:89a:13a5:779c with SMTP id
 6a1803df08f44-89a81d30e96mr15212136d6.21.1773342746559; Thu, 12 Mar 2026
 12:12:26 -0700 (PDT)
MIME-Version: 1.0
References: <20260312163042.2189685-1-lsandova@redhat.com>
 <20260312163042.2189685-2-lsandova@redhat.com>
 <CAJ0EP41zRm45RD4Qa_NrEw98iWKrgYL4xZ4XjB_ksFHL4-Bpmw@mail.gmail.com>
In-Reply-To: <CAJ0EP41zRm45RD4Qa_NrEw98iWKrgYL4xZ4XjB_ksFHL4-Bpmw@mail.gmail.com>
Date: Thu, 12 Mar 2026 13:12:15 -0600
X-Gm-Features: AaiRm53xU6poLITV94rgv5oMnxOutzVWOXKL-a78YfdKxdXB10F7ePoJrJgBt0w
Message-ID: <CACF7NTjuutjC_rtwRLvbP0PO8m+podTuZ1_UxUevdbOwXXWvYQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] MAINTAINERS: update new GRUB git repository and
 mailing list
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: DV5Khi4c9Nri1I4SDpBsfHBrPvOeu8ad_u7rYGs-u5s_1773342747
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
Cc: Leo Sandoval <lsandova@redhat.com>
Content-Type: multipart/mixed; boundary="===============8401632381725844556=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8401632381725844556==
Content-Type: multipart/alternative; boundary="00000000000079573c064cd88851"

--00000000000079573c064cd88851
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Mar 12, 2026 at 12:21=E2=80=AFPM Mike Gilbert <floppym@gentoo.org> =
wrote:

> On Thu, Mar 12, 2026 at 12:30=E2=80=AFPM Leo Sandoval via Grub-devel
> <grub-devel@gnu.org> wrote:
> >
> > We are announcing the new place where the GRUB repository [1] will be
> hosted
> > and its corresponding mailing list [2]. The repository at freedesktop
> [1] would
> > become soon the upstream repository, so new contributions will need to
> > be done through merge-requests.
> >
> > The decision to migrate to a more modern repository system (freedesktop
> is
> > indeed a gitlab instance) is clear and based on several proposed
> > options, freedesktop turned out to be the best option. More
> > information about this migration is comming soon.
>
> This is certainly a welcome change!
>

> However, I am curious who was involved in the decision and where it
> was discussed?
>

Daniel formed a keybase channel where we discussed the transition and at
some point we focused on a more modern tracker and CI for the project. The
discussion took place mostly this year, but I have been involved in the CI
aspect since  last year (working closely with Glenn W.). The people who
discussed the options include Canonical & RHEL GRUB maintainers, Daniel,
Vladimir and Glenn Washburn. I am sure I'm missing a few others, but I've
covered most.



>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000079573c064cd88851
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Mar 12,=
 2026 at 12:21=E2=80=AFPM Mike Gilbert &lt;<a href=3D"mailto:floppym@gentoo=
.org">floppym@gentoo.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204=
,204);padding-left:1ex">On Thu, Mar 12, 2026 at 12:30=E2=80=AFPM Leo Sandov=
al via Grub-devel<br>
&lt;<a href=3D"mailto:grub-devel@gnu.org" target=3D"_blank">grub-devel@gnu.=
org</a>&gt; wrote:<br>
&gt;<br>
&gt; We are announcing the new place where the GRUB repository [1] will be =
hosted<br>
&gt; and its corresponding mailing list [2]. The repository at freedesktop =
[1] would<br>
&gt; become soon the upstream repository, so new contributions will need to=
<br>
&gt; be done through merge-requests.<br>
&gt;<br>
&gt; The decision to migrate to a more modern repository system (freedeskto=
p is<br>
&gt; indeed a gitlab instance) is clear and based on several proposed<br>
&gt; options, freedesktop turned out to be the best option. More<br>
&gt; information about this migration is comming soon.<br>
<br>
This is certainly a welcome change!<br></blockquote><blockquote class=3D"gm=
ail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,=
204,204);padding-left:1ex"><br>
However, I am curious who was involved in the decision and where it<br>
was discussed?<br></blockquote><div><br></div><div>Daniel formed a keybase =
channel where we discussed the transition and at some point we focused on a=
 more modern tracker and CI for the project. The discussion took place most=
ly this year, but I have been involved in the CI aspect since=C2=A0 last ye=
ar (working closely with Glenn W.). The people who discussed the options in=
clude Canonical &amp; RHEL GRUB maintainers, Daniel, Vladimir and Glenn Was=
hburn. I am sure I&#39;m missing a few others, but I&#39;ve covered most.</=
div><div><br></div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex">
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--00000000000079573c064cd88851--



--===============8401632381725844556==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8401632381725844556==--


