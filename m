Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p54NU-0005tA-Pj
	for mharc-grub-devel@gnu.org; Tue, 13 Dec 2022 07:27:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeremy.szu@canonical.com>)
 id 1p54NN-0005sN-Vc
 for grub-devel@gnu.org; Tue, 13 Dec 2022 07:27:14 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeremy.szu@canonical.com>)
 id 1p54NL-0002Z0-83
 for grub-devel@gnu.org; Tue, 13 Dec 2022 07:27:13 -0500
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 4270A4433D
 for <grub-devel@gnu.org>; Tue, 13 Dec 2022 12:27:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1670934426;
 bh=XTH+k14fqnms2CgMdgzAupy+vMCdbm/xQTYpWnbcgRk=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=O10olljOPwRdamMaNVT8p8BFLh4gQf+YO6DzGr0Zs4hgG6x8KmerzLYz12TtU+UPk
 uUxVjpRLAk/rJwi0iptzS43Sp/TWoWo6UOF8mhX6C6DlUE36RY1Y66BawkPoDUI0fq
 dv0utJAA7VEQn4fu5ZzPPj3K70nJUqcKxbhIwC0eP+QB1hYIDtgXVSRTkZcIGHeGeW
 340FTV1E9j+ZGKdnrSJ78WB+RK1fQG3yaQNSbuitI766ANYLdgl/TUMpmGdFX7JmWG
 sOEBRoJsqimB6UiXGRFTD7WGSOXfGWV/OU6Vnt7DPnW9jMCjvnU1CQ0xz+ClsLXdi4
 G/QTBx5+PWcJg==
Received: by mail-lf1-f69.google.com with SMTP id
 cf15-20020a056512280f00b004a28ba148bbso1089973lfb.22
 for <grub-devel@gnu.org>; Tue, 13 Dec 2022 04:27:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=XTH+k14fqnms2CgMdgzAupy+vMCdbm/xQTYpWnbcgRk=;
 b=cpOlGu32KZ5KPJwwh0UGjnOUclRBcAbYbo6BAUe7JqJACbhWAYlRKeQ8QkTm3/XXjT
 iKhaCUV7su1v6q2C9WwhhQnj/wKiXS88O130JwMR0P+OG9FGVGTSHNJxMgXrJy+ELxQW
 JaIqCwyd+X6E5Uipzy4dw2Dd4pT3CrMpERRmIpVCHWmSGZYk986HlC5hupZRICh3/aDf
 fnnZAbZotF5/Wz2hheUlzyqtN56ginDcpf/5XrO4uPXuKwD9K3ldpN/XyJJtMmWXW3zd
 BnDonJaVFKFZ6gmcJ3cFT1UY6WoEqTR1wo2s0o4Gaf6HUwofbDeD89BHOM6/yMmmG4nP
 15fg==
X-Gm-Message-State: ANoB5pnw81KzUmxCsixjhTjSQsrQJDTzEnXPqYF4B9c0PBF3pY4cfTF/
 lSK3zVF2BhONhgkI2l+uYGA51SsHE/I9fM595+uEeLW2x/QmT2jm4mee9XUYJmblkjtKU/fYcOJ
 kRxG/XoEJAPDmiVPoMc/iQ3ZmyFtcrusF1G/gQH5vtphI
X-Received: by 2002:a05:6512:2207:b0:4b5:6e4e:971e with SMTP id
 h7-20020a056512220700b004b56e4e971emr494687lfu.435.1670934425724; 
 Tue, 13 Dec 2022 04:27:05 -0800 (PST)
X-Google-Smtp-Source: AA0mqf4tMPXm/ZT7hQ+T7kCwXUIpdqtD+VNpwIE34eVc6VFOqbxBes1ZL+wcY8Oh2apc270LV9ay7tn64VcusHEI18A=
X-Received: by 2002:a05:6512:2207:b0:4b5:6e4e:971e with SMTP id
 h7-20020a056512220700b004b56e4e971emr494682lfu.435.1670934425458; Tue, 13 Dec
 2022 04:27:05 -0800 (PST)
MIME-Version: 1.0
References: <20221209040749.3748-1-jeremy.szu@canonical.com>
 <20221213121001.donusxwflnhhmsyl@tomti.i.net-space.pl>
In-Reply-To: <20221213121001.donusxwflnhhmsyl@tomti.i.net-space.pl>
From: Jeremy Szu <jeremy.szu@canonical.com>
Date: Tue, 13 Dec 2022 20:26:40 +0800
Message-ID: <CAKzWQkx-WQJMg2zes0Bu6GHahg+r0VPCGreLqm0Y+qgm5pzLDA@mail.gmail.com>
Subject: Re: [PATCH] loader/i386/linux.c Correct wrong initrd address for debug
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Jeremy Su <os369510@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=jeremy.szu@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 13 Dec 2022 12:27:14 -0000

Hi Daniel,

On Tue, Dec 13, 2022 at 8:10 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Fri, Dec 09, 2022 at 12:07:49PM +0800, Jeremy Szu wrote:
> > From: Jeremy Su <os369510@gmail.com>
> >
> > The 'addr' is used to request the memory with specific ranges but the
> > real loadable address come from the relocator.
> > Thus, print the final retrieved addresses (virtual and physical) for
> > initrd.
>
> Missing SOB but I can add it on your behalf if you are OK with it.
Sure, please, I apologize for missing it.
>
> Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...
>
> Daniel



-- 
Sincerely,
Jeremy Su

