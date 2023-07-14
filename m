Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qKPzU-0006b1-Vk
	for mharc-grub-devel@gnu.org; Fri, 14 Jul 2023 17:06:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qKPzO-0006ag-6j
 for grub-devel@gnu.org; Fri, 14 Jul 2023 17:06:11 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qKPzK-0007bJ-MC
 for grub-devel@gnu.org; Fri, 14 Jul 2023 17:06:09 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1689368763;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=/k5ZgSSefErpDepT9f0EOB8YJoSKegS0gtJbQafSJww=;
 b=CFY64ofDU5xh3cW2iYCFLDWwpzgr3chP3xiXhZewk7Zdg8+zlfhWRZtY1TyJWEtp1m16Jc
 ov5dLqiEbBkvroGBpreCWAA25xe01xICKCvW+71QzAbbvpH3WCK7lYTEex/kT+HFnHjV/3
 qHJOWfK4K3BdtoPVloK6o5ugce1KRdY=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-257-XUnFPOM_P1mRsqt-T0Vuvg-1; Fri, 14 Jul 2023 17:04:15 -0400
X-MC-Unique: XUnFPOM_P1mRsqt-T0Vuvg-1
Received: by mail-lf1-f70.google.com with SMTP id
 2adb3069b0e04-4fbcdca8f29so2063780e87.2
 for <grub-devel@gnu.org>; Fri, 14 Jul 2023 14:04:15 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689368654; x=1691960654;
 h=cc:to:subject:message-id:date:user-agent:from:references
 :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/k5ZgSSefErpDepT9f0EOB8YJoSKegS0gtJbQafSJww=;
 b=HN4RUz9vf+ENp3lBRYLwWtJXftBpgwtiVOfnBCbealML92rUFkD/VHb4LfHe1aOKUl
 kP/TEPLPQehmnr5gHbMbSc+t6ndGUVu2hZDABRYZHxK6JBcLxUKRQM/z/+g79qngJoev
 6H/Kh9c/Er82fzYH8a1nEI/sebJlVdE8zCljd8OGySgZjxmhLGfXwqe1ynPyeAGiZ4fj
 7V/c7uvsHl1CKkHR5Icn9ryrri8niGkqiogi20BgYEzcFWSQXGDPN0Ipo4qy/0xzNdPK
 0bSZXYethYj8ihN1SGUT+QN1SJ74CeAHb/Xg0Dz+0kshuEtrKLyYsBR8hkSMGt5t6EK5
 mirg==
X-Gm-Message-State: ABy/qLatdfBMxRt9qe//fRCIVyzh0acGweAl4WnJJD4wyf/yPnSv0Mvk
 iW/pkvqzxnDNlmpqAYM9WzNYCuDY3/N6sVLpfYcySmYHBA3/DNLxyNuiieVS7687d5jmKBqpHz4
 3Pmu6T8Dr3kWEtU/e1Wr09sqxNnU=
X-Received: by 2002:ac2:58ed:0:b0:4f8:7568:e94b with SMTP id
 v13-20020ac258ed000000b004f87568e94bmr4034788lfo.56.1689368654250; 
 Fri, 14 Jul 2023 14:04:14 -0700 (PDT)
X-Google-Smtp-Source: APBJJlF7LNg75YaxyuTr56yZMoLrRAJvuJub8N6FVzO6/QcmEjZf9JnPpqfLpB1ZeXq6ysVksUl2o3PI5ext3DiMZwA=
X-Received: by 2002:ac2:58ed:0:b0:4f8:7568:e94b with SMTP id
 v13-20020ac258ed000000b004f87568e94bmr4034780lfo.56.1689368653887; Fri, 14
 Jul 2023 14:04:13 -0700 (PDT)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 14 Jul 2023 14:04:13 -0700
MIME-Version: 1.0
In-Reply-To: <20230713181640.3zn2ygkgls74qz2s@tomti.i.net-space.pl>
References: <ZKzgz8PhpYaIArK0@dj3ntoo>
 <20230711114452.368ade5d@crass-HP-ZBook-15-G2>
 <20230713181640.3zn2ygkgls74qz2s@tomti.i.net-space.pl>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Fri, 14 Jul 2023 14:04:13 -0700
Message-ID: <CA+bRGFq-me=_ous-9mGSL3OUbsw-5=Qoi0uBDxaf-NLqZVOXYQ@mail.gmail.com>
Subject: Re: [PATCH] util/grub.d/25_bli.in: fix shebang on unmerged-usr
To: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Cc: Oskari Pirhonen <xxc3ncoredxx@gmail.com>, 
 The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 14 Jul 2023 21:06:13 -0000

Quoting Daniel Kiper (2023-07-13 20:16:40)
> On Tue, Jul 11, 2023 at 11:44:52AM -0500, Glenn Washburn wrote:
> > On Mon, 10 Jul 2023 23:55:43 -0500
> > Oskari Pirhonen <xxc3ncoredxx@gmail.com> wrote:
> >
> > > On an unmerged-usr system, grub-mkconfig errors out with the following
> > > error due to /usr/bin/sh not existing:
> > >
> > > /usr/sbin/grub-mkconfig: /etc/grub.d/25_bli: /usr/bin/sh: bad interpreter: No such file or directory
> > >
> > > Use a /bin/sh shebang to fix the error as well as match the other
> > > existing files.
> > >
> > > Signed-off-by: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
> > > ---
> > >  util/grub.d/25_bli.in | 2 +-
> > >  1 file changed, 1 insertion(+), 1 deletion(-)
> > >
> > > diff --git a/util/grub.d/25_bli.in b/util/grub.d/25_bli.in
> > > index 6e4538716..26e27a019 100644
> > > --- a/util/grub.d/25_bli.in
> > > +++ b/util/grub.d/25_bli.in
> > > @@ -1,4 +1,4 @@
> > > -#!/usr/bin/sh
> > > +#! /bin/sh
> > >  set -e
> > >
> > >  # grub-mkconfig helper script.
> >
> > Reviewed-by: Glenn Washburn <development@efficientek.com>
>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>

Yeah, /bin/sh sounds much better.  Thanks for fixing this.

Reviewed-by: Oliver Steffen <osteffen@redhat.com>


