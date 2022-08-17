Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oOQHO-0004ef-Gb
	for mharc-grub-devel@gnu.org; Wed, 17 Aug 2022 17:08:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37756)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mauricio.oliveira@canonical.com>)
 id 1oOQHM-0004dH-4o
 for grub-devel@gnu.org; Wed, 17 Aug 2022 17:08:44 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123]:60296)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mauricio.oliveira@canonical.com>)
 id 1oOQH9-0004u5-6H
 for grub-devel@gnu.org; Wed, 17 Aug 2022 17:08:43 -0400
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com
 [209.85.160.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 95DAC3F13A
 for <grub-devel@gnu.org>; Wed, 17 Aug 2022 21:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1660770505;
 bh=GIxXGkzFC18WmeyxCm4F+yTIErEsCwDsjDFMQe8AnYc=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=t7lf7RkLJlvzTuf1N9ww0d2m6dqdrZC4AlvEzR3Qls/H7+HIYinuV+yLu87i4Ru4R
 zTW8/B7eWzTX7gYM/u5gXumx4f0oiS2E470dxr+MJlvmMPHlVL9STr3UFf9CXINcGN
 qLxDE8XNQnfcqCh22sLB0HtlCQpL1+O5kjOUoEJwNIVYjuMj9AB8i6eGOHE8rvBeru
 MYhpbCV4/rcgW7ov4o87RtmkWa9P52zlQ1g08OtjbvOQ66E1BO0aCx4D8Oh7xq1oIN
 SDXFy6PK52NYRbnKDksFvpyrKxg2P9k4AeEGBMZ6XSU2wx88Ge5PNSB0x7fdFEggL7
 h8TyYqE6DR/YQ==
Received: by mail-oa1-f71.google.com with SMTP id
 586e51a60fabf-11ba59dbdb5so3828480fac.18
 for <grub-devel@gnu.org>; Wed, 17 Aug 2022 14:08:25 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc;
 bh=GIxXGkzFC18WmeyxCm4F+yTIErEsCwDsjDFMQe8AnYc=;
 b=kbZO6aXPSUQP6w5st/bNcbc6RKd5IhcoBU/4XHUSTT8IGDYW4ML+kIDnTpUaSecfbh
 eN02CDrHvBcd+QfLggP+hYpZmNFG8+pcLZZ2luVbBKm18MANFCm/LafvB2c+QHXaCRvC
 C4uL1MmUPkxvFiRNaRAGDhmRJbMvOn4vqDszHVyRm3gAjB9IEyoB/lUNu4ZxzzMjY1YA
 7WRjZHlRumZnGeYZRipBHrwCTMqodcvwzPgUS1la5rNEUaDRCqJxJTQmYG+I14wIn6ZQ
 /tj9bqd2PG87EZvEP0bIj0ZhnNA9VFlRvo5+i8+MWGg13UY/5z97b8TzQBkxfBpt6MWW
 x4LA==
X-Gm-Message-State: ACgBeo0j26jytHaJJNjN+b0EydekkEdAx3ljToa6FNzyJhecuataDe7a
 5v0JCUTwgANPUg0GxJFlckPG148gwLd6pr9yNRbUbLI3086sPa173dWv4MVJpeoSw65XM1/3+AI
 z11foJmL1bB03/nT7l0Q8FLY2WJIBtFe8zQHt8k1sE4Lm
X-Received: by 2002:a54:4598:0:b0:344:e71e:3a13 with SMTP id
 z24-20020a544598000000b00344e71e3a13mr2338307oib.239.1660770504095; 
 Wed, 17 Aug 2022 14:08:24 -0700 (PDT)
X-Google-Smtp-Source: AA6agR4PvXeBnngm39/R48wxOSUfcd+v7N2POtt0dRG2lxdJBkY/fXv2JZZH4va0mmdoov95EnPiHEcFQnyt6qHW4gM=
X-Received: by 2002:a54:4598:0:b0:344:e71e:3a13 with SMTP id
 z24-20020a544598000000b00344e71e3a13mr2338299oib.239.1660770503841; Wed, 17
 Aug 2022 14:08:23 -0700 (PDT)
MIME-Version: 1.0
References: <20220811191014.139882-1-mfo@canonical.com>
 <67aeb4bf-36dd-a775-4b15-c6aaf14eee06@suse.com>
In-Reply-To: <67aeb4bf-36dd-a775-4b15-c6aaf14eee06@suse.com>
From: Mauricio Faria de Oliveira <mfo@canonical.com>
Date: Wed, 17 Aug 2022 18:08:12 -0300
Message-ID: <CAO9xwp2A=929D+NS2kixXfwh_zOyYnzB5fGbC+vFyqpW34ch9g@mail.gmail.com>
Subject: Re: [PATCH 0/2] templates/linux_xen: Properly handle multiple initrd
 files
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, =?UTF-8?B?UGV0ZXIgR3Jvw59l?= <pegro@friiks.de>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mauricio.oliveira@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Wed, 17 Aug 2022 21:08:44 -0000

[removing xen-devel and Juergen Gross]

Hi Daniel,

On Fri, Aug 12, 2022 at 3:05 AM Juergen Gross <jgross@suse.com> wrote:
>
> On 11.08.22 21:10, Mauricio Faria de Oliveira wrote:
> > Adding the xen-devel list as requested in grub-devel [0]:
> >
> > On Thu, Aug 11, 2022 at 1:51 PM Daniel Kiper <dkiper@net-space.pl> wrote:
> >> In general patches LGTM. However, I would prefer to hear an opinion from Xen
> >> folks too. So, please repost the patch set and add xen-devel@lists.xenproject.org
> >> to the list of recipients.
> >
> > [0] https://lists.gnu.org/archive/html/grub-devel/2022-08/msg00115.html
[snip]
>
> For both patches:
>
> Acked-by: Juergen Gross <jgross@suse.com>
>
>
> Juergen

Just following up on this patchset, now that it's been Acked-by in
xen-devel, as you requested.

Thanks,

-- 
Mauricio Faria de Oliveira

