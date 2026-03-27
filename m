Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3051010BA451
	for <grub-devel@archiver.kernel.org>; Fri, 27 Mar 2026 08:42:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w62m0-0004c0-25; Fri, 27 Mar 2026 04:42:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1w62ly-0004bp-Hi
 for grub-devel@gnu.org; Fri, 27 Mar 2026 04:42:30 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1w62lw-0003Vi-Uf
 for grub-devel@gnu.org; Fri, 27 Mar 2026 04:42:30 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1774600946;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=zLZzS1aQHPjX/7l0R2BEnYGEkE2L7xPsVh2nO/zNafo=;
 b=OENnYoVhv7qckREE+M0qBHcxFkLTmvt2R0CXnnjRB1zXUc7IyB/ywGDFEL4JrS7McL5wK1
 3pYUu1+yQow0cjDBg+C6qzoGyKDQ3RMwnOHQxKegwGVubRKy0npvds2iu9lBWZHbe2ujtf
 7J9jaHVW2uiBK6P3sSMukERDZW8MzHc=
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com
 [74.125.82.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-517-yac5OqkWOsCNqXWenHnRdQ-1; Fri, 27 Mar 2026 04:42:24 -0400
X-MC-Unique: yac5OqkWOsCNqXWenHnRdQ-1
X-Mimecast-MFC-AGG-ID: yac5OqkWOsCNqXWenHnRdQ_1774600943
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-12711ec96fbso10923855c88.0
 for <grub-devel@gnu.org>; Fri, 27 Mar 2026 01:42:24 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1774600943; x=1775205743;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=zLZzS1aQHPjX/7l0R2BEnYGEkE2L7xPsVh2nO/zNafo=;
 b=H9I6h9DQ8JjA4QL9eZN/+8qYkXbN77zbbXaK/J33sn4mnQejn0BSahsRYOpPcuu2Ov
 TCCxoQbIZpejrW492Dkbf9bcJFUnM4zEGrU4VQow+NpaWuogGyityFYCcWuASsa+GcbH
 e0yN7kuBx9eFHSF21PTyepVCTnZunFJUUpxrtAnarTSJfvx84uqIPgq/2xeCc+jONyC4
 TW0LQ8mTjytMX0foRW/hcrPMOW1fwi5XvFc9Y9+6FS4AZieSP3MEFkK9bje8N7jandOD
 SlKcJepc+r8KswffsNlsSMpq9TPixZmJ+kluMxIF52Jf6JXUsMvjjsw9ZGVbyFYOl41K
 bLRg==
X-Gm-Message-State: AOJu0YzMsRy4PWieqmGD8Yw8RaxLlZ0e4lwAKJ72z2Ic0K4qng4/CP4b
 9yWZYnA9Jr9/FiaxkOU7fGN2n3lui/kgw0mqdsIJ5xfo1TAz+/hLZdoDKoBmom+nJ7Jnn2vpbDH
 NJq17jRimgjGnhBuHBjT/t+yB1SV4T5uPMamJs9WJgWlgfCVrVYCW3mNgBXdCbjYhR8IyBMdDnX
 3B7CmUblObIxXsRi/urqFFyKv68vA=
X-Gm-Gg: ATEYQzxTa5EItM8rORlom0EnpgziBkEYFJtTx/j07P34pnCuxXm3B8rrOhOgcvvA+Ud
 PqUVstM06CL52397wnIVxwzJ1oKOMWIhi9N+Ep2MKll9eft+/Sb3UnoEmTq4jmtz+O5J3DfseOD
 PFViqnciIzh7ubBAKEIClrv0qyYFzhriCaVOdPoaIPn24J8o4kYeMQ3J0hvcKNAA2zgqjm5TGA5
 lX5boFhzIz8N+9yu7oDwR5UZFheDAgx2VZYetcyvcw7nYy+SPFngf521tAV86+95qE=
X-Received: by 2002:a05:7301:2f8f:b0:2ae:55ac:3ff6 with SMTP id
 5a478bee46e88-2c185c91335mr1058792eec.1.1774600942954; 
 Fri, 27 Mar 2026 01:42:22 -0700 (PDT)
X-Received: by 2002:a05:7301:2f8f:b0:2ae:55ac:3ff6 with SMTP id
 5a478bee46e88-2c185c91335mr1058775eec.1.1774600942390; Fri, 27 Mar 2026
 01:42:22 -0700 (PDT)
MIME-Version: 1.0
References: <20260327012759.21b09e38@gmail.com>
In-Reply-To: <20260327012759.21b09e38@gmail.com>
Date: Fri, 27 Mar 2026 09:42:11 +0100
X-Gm-Features: AQROBzDXNKWFNDyb9KnAc-PW8sApbfxWOVCnIHwon9kecd6UUS9UeP5H0wiSmmk
Message-ID: <CA+tGYp6JzTT2Qbz1TLdQR+9-WkfTrREfspw3bdOwy+thrMg8Bw@mail.gmail.com>
Subject: Re: GRUB repository moved to freedesktop
To: Aaron Rainbolt <arraybolt3@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: RB8RPmGoz2tFGxi12fSkAjoI9MniVMi42Z2vHr2NAnY_1774600943
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mlewando@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Marta Lewandowska via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Marta Lewandowska <mlewando@redhat.com>, grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="===============7495880487072989037=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7495880487072989037==
Content-Type: multipart/alternative; boundary="000000000000ca1e41064dfd7a92"

--000000000000ca1e41064dfd7a92
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Aaron,

That's perfect, thank you.

Even though bug tracking on savannah was much easier to follow than the
patch workflow, we want to transition to gitlab completely.

thanks!
marta

On Fri, Mar 27, 2026 at 6:29=E2=80=AFAM Aaron Rainbolt <arraybolt3@gmail.co=
m> wrote:

> > Effective immediately, you can open MRs on gitlab instead of sending
> > patches here. We will continue to monitor this list for about a
> > month, but encourage all GRUB contributors to use the new workflow
> > instead.
>
> Has the bug tracker moved to Freedesktop's GitLab as well, or should
> mailing lists still be used for that? I assumed the bug tracker was the
> right place now because "work items" weren't disabled, so I just used
> the GitLab bugtracker a bit ago to file a bug/feature request that I
> intend on implementing [1]. I'm not sure if that's where I should have
> posted it though.
>
> --
> Aaron
>
> [1] https://gitlab.freedesktop.org/gnu-grub/grub/-/work_items/4
>

--000000000000ca1e41064dfd7a92
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi Aaron,</div><div><br></div><div>That&#39;s perfect=
, thank you.</div><div><br></div><div>Even though bug tracking on savannah =
was much easier to follow than the patch workflow, we want to transition to=
 gitlab completely.</div><div><br></div><div>thanks!</div><div>marta</div><=
/div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" =
class=3D"gmail_attr">On Fri, Mar 27, 2026 at 6:29=E2=80=AFAM Aaron Rainbolt=
 &lt;<a href=3D"mailto:arraybolt3@gmail.com">arraybolt3@gmail.com</a>&gt; w=
rote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0p=
x 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">&gt; Effec=
tive immediately, you can open MRs on gitlab instead of sending<br>
&gt; patches here. We will continue to monitor this list for about a<br>
&gt; month, but encourage all GRUB contributors to use the new workflow<br>
&gt; instead.<br>
<br>
Has the bug tracker moved to Freedesktop&#39;s GitLab as well, or should<br=
>
mailing lists still be used for that? I assumed the bug tracker was the<br>
right place now because &quot;work items&quot; weren&#39;t disabled, so I j=
ust used<br>
the GitLab bugtracker a bit ago to file a bug/feature request that I<br>
intend on implementing [1]. I&#39;m not sure if that&#39;s where I should h=
ave<br>
posted it though.<br>
<br>
--<br>
Aaron<br>
<br>
[1] <a href=3D"https://gitlab.freedesktop.org/gnu-grub/grub/-/work_items/4"=
 rel=3D"noreferrer" target=3D"_blank">https://gitlab.freedesktop.org/gnu-gr=
ub/grub/-/work_items/4</a><br>
</blockquote></div>

--000000000000ca1e41064dfd7a92--



--===============7495880487072989037==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7495880487072989037==--


