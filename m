Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qDmjp-00056l-W0
	for mharc-grub-devel@gnu.org; Mon, 26 Jun 2023 09:58:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qDmjo-00052R-Eq
 for grub-devel@gnu.org; Mon, 26 Jun 2023 09:58:40 -0400
Received: from dfw.source.kernel.org ([139.178.84.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qDmjm-0007EV-PW
 for grub-devel@gnu.org; Mon, 26 Jun 2023 09:58:40 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 5694A60CBB
 for <grub-devel@gnu.org>; Mon, 26 Jun 2023 13:58:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA46EC433C8
 for <grub-devel@gnu.org>; Mon, 26 Jun 2023 13:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1687787908;
 bh=CDSM7a0m0EPrc+4mThD/sY5/BEjj+sn9101EoJOcTzY=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=l/fvCSuQf+boK602al3hHdOMYkr5JVu6oWhtMCV7XrjaWJsBvVxV8l6kcGLtrkePG
 XVPwRB5mo2iaDmQbYm5h1BXPwnlqeQfHL92g3iC42kr5NolqHqY9pL/85ljeXaq0YH
 YPv79qFXFyFkn4eQS7Mury5Ec5Z6fEOIACDJJBMoqYxUoOzy/uBpfaZ+0VVx3vSbSt
 9C6iLhlisIaI8TAPr+Z/bLfr0Opa4MKXSeF5WwFoeVOixZFI9vW4EBTUZA39nlxArU
 h2J8gjXY6xZNro3QVeyP8ON4SqBsVTX+uvF9wBoxSOStdsb0UgYjQYwpzgo5eTZgmU
 ZTXg7RZgN7h0A==
Received: by mail-lf1-f53.google.com with SMTP id
 2adb3069b0e04-4fa48b5dc2eso2557583e87.1
 for <grub-devel@gnu.org>; Mon, 26 Jun 2023 06:58:28 -0700 (PDT)
X-Gm-Message-State: AC+VfDwXrIxuV3edsmhw4pnJxfTcZvVmThwB57aAJYBAe2QHp9AuyZjh
 j5TdEm3+CletEKdVcX4c/qYSsfNdTct6XqVndP8=
X-Google-Smtp-Source: ACHHUZ4sYugROhI5b+RCKMvHOYeXHWQnAV15oo7RMhJmqt673Yub9Zm3v8qnLJ+JtenRw1sDGOmPU8bqpV+3CsmHSBg=
X-Received: by 2002:a05:6512:1284:b0:4f9:5ca5:f1a6 with SMTP id
 u4-20020a056512128400b004f95ca5f1a6mr10039605lfs.17.1687787906786; Mon, 26
 Jun 2023 06:58:26 -0700 (PDT)
MIME-Version: 1.0
References: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
 <CAChj19NW+TsbNC0ZfDQ4czpqeAzKimVU-xiE2xWa3EnN1OW5Xg@mail.gmail.com>
 <CAHfPjO_O1RvU_oKQDrhfLMZUkd2_dMSxi2tPGr2KEFF-srs=Eg@mail.gmail.com>
 <20230626122835.ezpunlwozix2pcy6@tomti.i.net-space.pl>
 <CAHfPjO_n2oaZoLHb_0_dw0cm8=1BRrPLwx_PQkHLp=UPXw3xnA@mail.gmail.com>
 <20230626135612.74gm5owbxccjjjhe@tomti.i.net-space.pl>
In-Reply-To: <20230626135612.74gm5owbxccjjjhe@tomti.i.net-space.pl>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Mon, 26 Jun 2023 15:58:15 +0200
X-Gmail-Original-Message-ID: <CAMj1kXEKOi9dvUathOM5C+diRt9O5G6_8KaX_EOgReivObkxFw@mail.gmail.com>
Message-ID: <CAMj1kXEKOi9dvUathOM5C+diRt9O5G6_8KaX_EOgReivObkxFw@mail.gmail.com>
Subject: Re: Bad shim signature on kernel loading with patchset from
 25.05.2023 and up
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Tobias Powalowski <tobias.powalowski@googlemail.com>, grub-devel@gnu.org, 
 Thomas Frauendorfer <thomas.frauendorfer@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=139.178.84.217; envelope-from=ardb@kernel.org;
 helo=dfw.source.kernel.org
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Mon, 26 Jun 2023 13:58:40 -0000

On Mon, 26 Jun 2023 at 15:56, Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Mon, Jun 26, 2023 at 03:14:18PM +0200, Tobias Powalowski via Grub-devel wrote:
> > Am Mo., 26. Juni 2023 um 14:28 Uhr schrieb Daniel Kiper <dkiper@net-space.pl>:
> >      Hey,
> >
> >      Thomas, good point. I completely missed that.
> >
> >      Tobias, please try Ard patch with the change suggested by Thomas. If
> >      you
> >      have not done that yet...
> >

Which change is that? I am seeing only half of the discussion.


> >      Daniel
> >
> > Hi Daniel, Thomas and Ard,
> > yes both together work :)
>
> Great! Thanks a lot for the report and testing. I will prepare fixes in
> the following days. They can be different then the ones proposed here
> due to other reports about LoadFile2 failures. You will be CC-ed.
>
> > Sorry haven't tested it earlier with both enabled.
>
> No worries.
>
> Daniel

