Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ohzMD-0002L2-KG
	for mharc-grub-devel@gnu.org; Mon, 10 Oct 2022 16:26:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50046)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ohzMC-0002Kn-QJ
 for grub-devel@gnu.org; Mon, 10 Oct 2022 16:26:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:49821)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ohzMA-00007L-VL
 for grub-devel@gnu.org; Mon, 10 Oct 2022 16:26:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58426 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2156001AbiJJUZG (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 10 Oct 2022 22:25:06 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 10 Oct 2022 22:24:59 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Atish Patra <atishp@rivosinc.com>, grub-devel@gnu.org,
 Daniel Kiper <daniel.kiper@oracle.com>, Fu Wei <tekkamanninja@gmail.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>,
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Andreas Schwab <schwab@linux-m68k.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: Re: [v5 PATCH 0/3] Unify ARM64 & RISC-V Linux Loader
Message-ID: <20221010202459.php76xdlqjrhlbwv@tomti.i.net-space.pl>
References: <20221007085030.341045-1-atishp@rivosinc.com>
 <20221010145324.zxuoasdiojx3qx6m@tomti.i.net-space.pl>
 <CAMj1kXE2exvp9nZeT+o5v5C8jUQKfQ+q5Xj--Fvqq6OK94+OLg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAMj1kXE2exvp9nZeT+o5v5C8jUQKfQ+q5Xj--Fvqq6OK94+OLg@mail.gmail.com>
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
X-List-Received-Date: Mon, 10 Oct 2022 20:26:37 -0000

On Mon, Oct 10, 2022 at 05:51:15PM +0200, Ard Biesheuvel wrote:
> On Mon, 10 Oct 2022 at 16:58, Daniel Kiper <dkiper@net-space.pl> wrote:
> > On Fri, Oct 07, 2022 at 01:50:27AM -0700, Atish Patra wrote:
> > > This series unifies the linux loader for ARM64 & RISC-V. The linux loader
> > > for ARM64 is pretty much arch independent. Thus, this series just moves
> > > it to the common directory and update the make files.
> > >
> > > This series is rebased on top of Ard's LoadFile2 series[1].
> > >
> > > The unification effort was a little mess and I was to blame :(.
> > > I started the effort but couldn't follow up after. Nikita picked it up
> > > and rebased all the patches along with LoadFile2.
> > >
> > > However, Nikita did not follow up after v3 as well. Ard revised his
> > > LoadFile2 series few weeks back. As the ocotober deadline for next grub
> > > release is closing, I decided to rebase the patches so that RISC-V support
> > > can be officially part of the release. Sorry for the mess/confusion.
> >
> > No worries, I know how it works. Thank you for rebase.
> >
> > Ard, Atish, your patch series seem to conflict. I think I would review
> > and take Atish first. Then Ard would need to rebase. Any objections?
>
> Why would you do that? You told me 2 months ago that you were going to
> review the patches in september. Now you are telling me you are first

Sorry for delay but...

> going to review and merge a series that Atish sent out on 7 october,
> forcing me to put in additional work to do the rebase?

Atish said he rebased his own patch set on top of yours and is OK to do
it once again if it is needed. Then I will review and merge Ard's patch
set first. I hope it will happen in the following week or two.

Daniel

