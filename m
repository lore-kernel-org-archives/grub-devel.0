Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oMDdt-0000up-V3
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2022 15:14:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35400)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mauricio.oliveira@canonical.com>)
 id 1oMDdj-0000rk-FV
 for grub-devel@gnu.org; Thu, 11 Aug 2022 15:14:45 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122]:47428)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mauricio.oliveira@canonical.com>)
 id 1oMDdg-0001iE-Ox
 for grub-devel@gnu.org; Thu, 11 Aug 2022 15:14:42 -0400
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com
 [209.85.167.197])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 60DA13FB91
 for <grub-devel@gnu.org>; Thu, 11 Aug 2022 19:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1660245278;
 bh=m48GXp1Gcpr/aMdQxUGRjCEJWNXfCdxDvOzB3EZS6AQ=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=Y92xsZMf8QjtZ1WBPBcppfho7ltuTCK1g3t1T1kMlFScYl2IafTgFwuk3DPd6LWfu
 PxzV9K65mGaZKHwcD8fkQXlZhHhkBWosEWgxK8NWF3tAMr+0rbkHuKrLvdK/DcogjX
 zQO9cbWtghosL6A1cUYKeOZWoToP1IjAmoHVMvvsrh3S8SAyyLcoqpvdf/+V6qKGWU
 R/IHiludzdoARW4FhOhVDW41j5rKz49PXSCFsIzJ8w38t5+LhdRl/tf+FCowo988D8
 eFPfA2ZcpzYkex7Pt2HWFaJRAnEIrdg3WLZrujeK9RfRzlgigdJ/yHKoVTQHvZMJS9
 Dz5XBSNDBTzhQ==
Received: by mail-oi1-f197.google.com with SMTP id
 bj34-20020a05680819a200b00343644f7ddeso339781oib.2
 for <grub-devel@gnu.org>; Thu, 11 Aug 2022 12:14:38 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc;
 bh=m48GXp1Gcpr/aMdQxUGRjCEJWNXfCdxDvOzB3EZS6AQ=;
 b=DrovAA0yEzW0GpOuumzr3bZ8XamBUlE6w9YeEYh3ydYX9OWxwX+dNaNSTWl5006dmg
 6kMAqTk0AaA58LvJDdPfsph+P1xEdxP9Dy1eM7W6K2Opy+t9KbvD4eL3WEmI+xRBFDGO
 E7TuMmqktMQWYg5DWgA1DC2t2qPR6v2n0IROYULd2EfZnTfOp72fOFj2tZWhBe6q0sBt
 wW2OAT4cP0gEfnfbLitbdz9OCvQVXpF1ePLIUSBg5wB7FzDB8+bmApOi2on1KEn/NV2z
 TuvyJQNBDfQ9RM2osh5DScyHR2z/wwSrXvTOEx1/sIyvUj6dTQU56cqj3TIGTs6z0pyI
 Bb8w==
X-Gm-Message-State: ACgBeo24cVx3+rtPuM6iI8H1qQJrax2LcbGCxCig78ilhVUmGpdPadYJ
 P4pZqQJSzxmNZ0y8DH3u14uPO+Gf6zXK1l20JrJpCrGjX3Ntq9vl9yCedqoNu3fK/+y98pIIfnn
 CVVXWHSxjcRWiiVzkPX6FYtxOTcjQVjxEVNTW/PteQ/Mg
X-Received: by 2002:a05:6870:33a5:b0:f5:febe:1b27 with SMTP id
 w37-20020a05687033a500b000f5febe1b27mr4070678oae.229.1660245276873; 
 Thu, 11 Aug 2022 12:14:36 -0700 (PDT)
X-Google-Smtp-Source: AA6agR4KcIBmDudlTdRKezZbawY6wqncXi4wzDBCa2GAUXKrKdOHRsZbiosl0mPRHlvMpoaNnyl3sg4Vjsg2cuPV9KY=
X-Received: by 2002:a05:6870:33a5:b0:f5:febe:1b27 with SMTP id
 w37-20020a05687033a500b000f5febe1b27mr4070619oae.229.1660245276307; Thu, 11
 Aug 2022 12:14:36 -0700 (PDT)
MIME-Version: 1.0
References: <20220808220425.2544313-1-mfo@canonical.com>
 <20220811165122.v2psa3kyabym7hy4@tomti.i.net-space.pl>
In-Reply-To: <20220811165122.v2psa3kyabym7hy4@tomti.i.net-space.pl>
From: Mauricio Faria de Oliveira <mfo@canonical.com>
Date: Thu, 11 Aug 2022 16:14:24 -0300
Message-ID: <CAO9xwp3VDiiehgU8P26HaRO8YDeJFq8BDNEq2OnzLjNWC83RYw@mail.gmail.com>
Subject: Re: [PATCH 0/2] templates/linux_xen: Properly handle multiple initrd
 files
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, =?UTF-8?B?UGV0ZXIgR3Jvw59l?= <pegro@friiks.de>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mauricio.oliveira@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Thu, 11 Aug 2022 19:14:45 -0000

On Thu, Aug 11, 2022 at 1:51 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Mon, Aug 08, 2022 at 07:04:23PM -0300, Mauricio Faria de Oliveira wrote:
> > The linux_xen template seems to be broken for multiple initrd files.
> > Linux fails to boot when it needs a real initrd but early/microcode
> > initrd(s) are found by grub-mkconfig.
> >
> > Patch 1 allows initrd(s) other than the first early/microcode initrd
> > to be loaded at all, fixing an implementation error for multiboot[2].
> >
> > Patch 2 allows Linux to get the real initrd as initrd (vs. an early/
> > microcode-only initrd), thus being able to boot if it needs a initrd.
>
> In general patches LGTM. However, I would prefer to hear an opinion from Xen
> folks too. So, please repost the patch set and add xen-devel@lists.xenproject.org
> to the list of recipients.

Sure, I just reposted it with the xen-devel list added. Thanks for the
initial review.

>
> Daniel



-- 
Mauricio Faria de Oliveira

