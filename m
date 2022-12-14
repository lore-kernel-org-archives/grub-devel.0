Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p5T9l-0008HC-3w
	for mharc-grub-devel@gnu.org; Wed, 14 Dec 2022 09:54:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p5T9i-0008Fj-6b
 for grub-devel@gnu.org; Wed, 14 Dec 2022 09:54:46 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p5T9g-0006k5-Dq
 for grub-devel@gnu.org; Wed, 14 Dec 2022 09:54:45 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50108 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2170172AbiLNOmT (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 14 Dec 2022 15:42:19 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 14 Dec 2022 15:42:17 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Atish Patra <atishp@atishpatra.org>
Cc: Xiaotian Wu <wuxiaotian@loongson.cn>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Ard Biesheuvel <ardb@kernel.org>, Fu Wei <tekkamanninja@gmail.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>,
 Nikita Ermakov <arei@altlinux.org>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: Re: [v6 PATCH 2/3] RISC-V: Update image header
Message-ID: <20221214144217.tv2upndb4nainjv4@tomti.i.net-space.pl>
References: <20221104232607.1938285-1-atishp@rivosinc.com>
 <20221104232607.1938285-3-atishp@rivosinc.com>
 <20221108155621.m4c3ir5x3wvxfktc@tomti.i.net-space.pl>
 <CAHBxVyHP67U0MyyvLgb+EbxtPmUu5XNqygD4+1LoVVMLuS00-w@mail.gmail.com>
 <bdc5a92d67cc3d3b8f29c00f6fcc85973996ad52.camel@loongson.cn>
 <CAOnJCUKJd4VWy4fMh6Y4u_f3zkAGp0rRFAeDtYuXL=6Wayq+oQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOnJCUKJd4VWy4fMh6Y4u_f3zkAGp0rRFAeDtYuXL=6Wayq+oQ@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 14 Dec 2022 14:54:47 -0000

On Tue, Dec 06, 2022 at 01:24:30AM -0800, Atish Patra wrote:
> On Wed, Nov 23, 2022 at 1:11 AM Xiaotian Wu <wuxiaotian@loongson.cn> wrote:
> >
> > Is there a new patch?
>
> Not sure if you are asking about this series or Ard's series [1].
> I got busy with other day jobs and did not get time to revise this
> series as that requires a bit of work
> to make sure that it doesn't break ARM64 (by removing the arch
> specific header files).
> I am planning to look into this during the holidays. If anybody else
> has some free cycles to revise
> the series, please let me know. Apologies for the delay.

No worries. If nobody jumps in we will wait for you. Though it will be
perfect if you post the patches after holidays.

Daniel

