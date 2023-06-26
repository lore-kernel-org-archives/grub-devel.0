Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qDnlK-0002rp-Gd
	for mharc-grub-devel@gnu.org; Mon, 26 Jun 2023 11:04:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qDnlJ-0002rf-1j
 for grub-devel@gnu.org; Mon, 26 Jun 2023 11:04:17 -0400
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qDnlH-0003v2-Bx
 for grub-devel@gnu.org; Mon, 26 Jun 2023 11:04:16 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 5F11660C08
 for <grub-devel@gnu.org>; Mon, 26 Jun 2023 15:04:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1F4FC433CB
 for <grub-devel@gnu.org>; Mon, 26 Jun 2023 15:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1687791852;
 bh=k3APLAYe8VBQc3oftrvXggthvy/9iGQDDWtmtYuu4UY=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=O3US6APVYbFinw98B2hB+zafwGfwB51iNdAAVahu8GP5YLchYlNX1UCjSl8xroJzP
 HXxrF1h/2XAwmbMgRCY0/uQU/yf08rwogp1CDgMepyOo4h5Ork9y4e9vbMX5BGKEW5
 7tbRqndi38hZqRcdxdjsTQUoT/AWCsA5wE0M7oW3tevbnJVMnO+xV9DOZiHxo5olTq
 8TadedgybndY2IAfllC684dzURxftlPtEHMwYCfybkhYzAT73QtW8RGt3kSK5JDMio
 1RpIFC2g1ZqTC6qf6h3+hhonEBoZwL30NrZacfegjpR5sr72mZSRc4wZyVGqa9+dzx
 Gj6BnAjkRPwQg==
Received: by mail-lf1-f48.google.com with SMTP id
 2adb3069b0e04-4f973035d60so4196263e87.3
 for <grub-devel@gnu.org>; Mon, 26 Jun 2023 08:04:12 -0700 (PDT)
X-Gm-Message-State: AC+VfDzAb9odr1fu2hNidBO8+fKrHaWxkD2FwEdKS0hvuDNv87DlV5s9
 YxJ18vk+ylTzE/eYNcNIMdDCU22n8tpi087oaxo=
X-Google-Smtp-Source: ACHHUZ4S7xZAujj8r2MDfOpS0DBEetzkvNsbC9ds8Bg71k/b+Ehy8yzjczqC4VWFSud596pOVp0cWDqRm+qmT1Z86ps=
X-Received: by 2002:a05:6512:1c7:b0:4f8:6255:9e78 with SMTP id
 f7-20020a05651201c700b004f862559e78mr14358345lfp.60.1687791850758; Mon, 26
 Jun 2023 08:04:10 -0700 (PDT)
MIME-Version: 1.0
References: <CAHfPjO9XLrVO-rDtdxN2MwwuruZ7dg3OsSFSeo8p6JRiAxJwxg@mail.gmail.com>
 <CAChj19NW+TsbNC0ZfDQ4czpqeAzKimVU-xiE2xWa3EnN1OW5Xg@mail.gmail.com>
 <CAHfPjO_O1RvU_oKQDrhfLMZUkd2_dMSxi2tPGr2KEFF-srs=Eg@mail.gmail.com>
 <20230626122835.ezpunlwozix2pcy6@tomti.i.net-space.pl>
 <CAHfPjO_n2oaZoLHb_0_dw0cm8=1BRrPLwx_PQkHLp=UPXw3xnA@mail.gmail.com>
 <20230626135612.74gm5owbxccjjjhe@tomti.i.net-space.pl>
 <CAMj1kXEKOi9dvUathOM5C+diRt9O5G6_8KaX_EOgReivObkxFw@mail.gmail.com>
 <20230626141352.dxeyixnxtwj66neo@tomti.i.net-space.pl>
In-Reply-To: <20230626141352.dxeyixnxtwj66neo@tomti.i.net-space.pl>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Mon, 26 Jun 2023 17:03:58 +0200
X-Gmail-Original-Message-ID: <CAMj1kXGsGQV-kcngS20jWLPUs8Zx-8Rv_bP6=aJ-iOQNbFghhg@mail.gmail.com>
Message-ID: <CAMj1kXGsGQV-kcngS20jWLPUs8Zx-8Rv_bP6=aJ-iOQNbFghhg@mail.gmail.com>
Subject: Re: Bad shim signature on kernel loading with patchset from
 25.05.2023 and up
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Tobias Powalowski <tobias.powalowski@googlemail.com>, grub-devel@gnu.org, 
 Thomas Frauendorfer <thomas.frauendorfer@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2604:1380:4641:c500::1;
 envelope-from=ardb@kernel.org; helo=dfw.source.kernel.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-List-Received-Date: Mon, 26 Jun 2023 15:04:17 -0000

On Mon, 26 Jun 2023 at 16:14, Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Mon, Jun 26, 2023 at 03:58:15PM +0200, Ard Biesheuvel wrote:
> > On Mon, 26 Jun 2023 at 15:56, Daniel Kiper <dkiper@net-space.pl> wrote:
> > >
> > > On Mon, Jun 26, 2023 at 03:14:18PM +0200, Tobias Powalowski via Grub-devel wrote:
> > > > Am Mo., 26. Juni 2023 um 14:28 Uhr schrieb Daniel Kiper <dkiper@net-space.pl>:
> > > >      Hey,
> > > >
> > > >      Thomas, good point. I completely missed that.
> > > >
> > > >      Tobias, please try Ard patch with the change suggested by Thomas. If
> > > >      you
> > > >      have not done that yet...
> > > >
> >
> > Which change is that? I am seeing only half of the discussion.
>
> Sorry, removal of unnecessary __grub_efi_api from the verify function of
> grub_efi_shim_lock_protocol. Here are details [1].
>

Ugh, really? EFI protocols using SysV calling convention? What a mess.

