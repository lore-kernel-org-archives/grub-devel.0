Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oTNtH-0005sl-PP
	for mharc-grub-devel@gnu.org; Wed, 31 Aug 2022 09:36:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52208)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <morten@linderud.pw>)
 id 1oTLiv-0007s3-JK
 for grub-devel@gnu.org; Wed, 31 Aug 2022 07:17:35 -0400
Received: from linderud.dev ([163.172.10.146]:32902 helo=linderud.pw)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <morten@linderud.pw>)
 id 1oTLis-00085C-Dz
 for grub-devel@gnu.org; Wed, 31 Aug 2022 07:17:33 -0400
Received: from linderud.pw (localhost [127.0.0.1])
 by linderud.pw (Postfix) with ESMTP id 8AA4BC02A0;
 Wed, 31 Aug 2022 13:16:25 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=linderud.pw;
 s=linderud; t=1661944585;
 bh=4c0934qnPmKntwfAI07sBNK8y6mNGfxWN5mM6KLHAuo=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=IUFjUmscEqYLTaU8F7de06fRTzIsFgAybFwlYSumex5loCAcozeG+KCURcHYW2YMu
 BK+yka63HiUSmoqerToA8zcoWFsAiDaapgx2pVr6bSp+HynwvDehKFsex0NPElkGHI
 wTtZLGb9T4blDWjkRLphCopXv6rl8/C5kb8s2ws5S5i6eVb+ste4ykaz7GcQqqIkCt
 BhyxMo6Y0vmAjuqsGrt+QNyCMo7X0THdy5DiTsqpDtCCIAJb6pqyAJGkwEmqghHCMy
 Jrke+MUpK/Rn5kv1g6e7Y5eCE1P3PCr3bpw7QtVL4Fkewt3Trel/3hi/dqljrR/0aG
 Re/7DCUFFiiRADkUZZoqwrQsdF46aYXZihien8VbLUKkVfJmd8BM51Dp9OFtvQEu8a
 ToASpzsW1hjDOItKiXNGb1Fsp7dRql3cS6b+qoP9UCS49ZcEP8QUf/JZ2BXPk8VKEo
 z4mYGbP/FRDEdxSue8EgsMTGCeQKWheNUX55p0XGTosf+O0VlmKzuT4Rx7J+jP54EL
 kcZ5ZuPNZSA/WllFkSurPXc1wgnm0aNAQTgTnBMr3VTa5uxfwW1v+nKAYbdTTRVDFa
 IwAnYEygPyfnxfbeSuYRrgYoxJseCNqNz2BMy9Lcwz9hWrgapCQ8fyexSy4qycxa8W
 obAnY9CE3ShAYjzXrov0AXvM=
Received: from localhost (unknown [192.36.80.8])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: morten)
 by linderud.pw (Postfix) with ESMTPSA id 43212C0279;
 Wed, 31 Aug 2022 13:16:25 +0200 (CEST)
Date: Wed, 31 Aug 2022 13:16:15 +0200
From: Morten Linderud <morten@linderud.pw>
To: Philip =?utf-8?Q?M=C3=BCller?= <philm@manjaro.org>
Cc: Javier Martinez Canillas <javierm@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Mike Gilbert <floppym@gentoo.org>, Daniel Kiper <daniel.kiper@oracle.com>,
 Bernhard Landauer <bernhard@manjaro.org>,
 Mark Wagie <mark@manjaro.org>, Robbie Harwood <rharwood@redhat.com>
Subject: Re: [Regression] efi: Don't display a uefi-firmware entry if it's
 not supported
Message-ID: <20220831111615.cg5wwdqbh2jrunc6@framework>
References: <9274cc62-1922-76c8-925b-b172389b6c3d@manjaro.org>
 <897c60aa-a254-09e3-9efa-a221cd58d2a9@manjaro.org>
 <jlgtu5tbi6e.fsf@redhat.com>
 <CAJ0EP42xbM9ZLx+-yu4jbx2p9HBs=3zhfxP+JgGgpoAAYatyXw@mail.gmail.com>
 <7207213e-e5ee-d44e-150e-c70bde9a4fd2@redhat.com>
 <617d8190-0999-9b5f-f809-c4fccf7572cc@manjaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <617d8190-0999-9b5f-f809-c4fccf7572cc@manjaro.org>
Received-SPF: pass client-ip=163.172.10.146; envelope-from=morten@linderud.pw;
 helo=linderud.pw
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 31 Aug 2022 09:36:22 -0400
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
X-List-Received-Date: Wed, 31 Aug 2022 11:17:35 -0000

On Wed, Aug 31, 2022 at 12:07:33AM +0200, Philip Müller wrote:
> On 30.08.22 23:34, Javier Martinez Canillas wrote:
> > > You could add a feature flag, which causes grub-core to set an
> > > environment variable when a new feature is supported. See the features
> > > array in grub-core/normal/main.c.
> > > 
> > > You would then check for this feature flag in the grub.d snippet
> > > before calling fwsetup --is-supported.
> > > 
> > Please don't. As mentioned, I think we should aim to simplify the grub.cfg
> > instead of making it more complicated.
> 
> Well I think it would be the best approach to add backward compatibility as
> most users don't even know on how to install grub via grub-install. That is
> done via the graphical installer Calamares on most Arch-based Distributions.
> Updating the grub menu is common if you install multiple kernels or use
> snapshots via BTRFS.

Lets make a clear distinction between how Arch, the package upstream in this
case, and how derivative distros like Manjaro, the downstream user of this
package, uses grub though. The intent behind the packaging on our end does not
match up with what you the expectations you are conveying here.

Arch doesn't make assumptions about the users system and since `grub-install` is
a complicated command we can't automate this for users. If they use Secure Boot
they need to include modules, where is the ESP located and so on.

Arch requires the users to know how this command works, and it's a fair
assumption as it's documented in our install instructions. The fact that
derivative distros relies on this decision from Arch is their problem and should
not necessarily be a grub upstream issue.

Other distros build and ship monolithic grub.efi binaries for Secure Boot and
shim setups. From what I understand this entails that the configuration and the
binary stays in sync. This is not the case for Arch currently but might change
in the future.


If grub needs the configuration and grub.efi binaries to stay in sync, then it
would be much better for `grub-install` to support a config file like how people
have wound up using `grub-mkconfig`. Then shipping a hook that simply runs
`grub-install` would be simpler.

I think this is a good future solution as it would remove the need for distros
to ship `grub-install` wrappers anyway.

-- 
Morten Linderud
PGP: 9C02FF419FECBE16

