Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1psVfB-0001TL-K9
	for mharc-grub-devel@gnu.org; Fri, 28 Apr 2023 17:29:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1psVf9-0001T4-KH
 for grub-devel@gnu.org; Fri, 28 Apr 2023 17:29:55 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1psVf7-0004wL-4X
 for grub-devel@gnu.org; Fri, 28 Apr 2023 17:29:54 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38448 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2183438AbjD1V3r (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 28 Apr 2023 23:29:47 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 28 Apr 2023 23:29:43 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org
Subject: Re: GRUB 2.12 release - update
Message-ID: <20230428212943.igloaed7ptkvoccr@tomti.i.net-space.pl>
References: <20221026145209.l47qg4rjldxadp74@tomti.i.net-space.pl>
 <20221222185333.aloex63ssvosgie6@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20221222185333.aloex63ssvosgie6@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 28 Apr 2023 21:29:55 -0000

Hey,

Quick update...

On Thu, Dec 22, 2022 at 07:53:33PM +0100, Daniel Kiper wrote:
> Hi,
>
> Quick update below...
>
> On Wed, Oct 26, 2022 at 04:52:09PM +0200, Daniel Kiper wrote:
> > Hi,
> >
> > We are getting closer to the 2.12 release. Sadly we still do not have
> > many of important patch sets in the tree. So, I am going to spend more
> > time on reviews in the following weeks. Below you can find my list of
> > key patch sets which should land in the release:
> >   - Dynamic allocation of memory regions and IBM vTPM v2,
> >   - Unify ARM64 & RISC-V Linux Loader,
> >   - Add support for LoongArch,
> >   - plainmount: Support plain encryption mode,
> >   - Glenn's tests fixes.
> >
> > Of course all patches which got my RB or are under review will be merged too.
> >
> > There is also "nice to have" list but I do not consider lack of this
> > patch sets as release blockers:
> >   - Add support for EFI file system transposition,
> >   - term/serial: Add support for PCI serial devices,
> >   - Add MMIO serial ports support and SPCR detection,
> >   - Glenn's gdb patch set.
> >
> > I hope I will be able to review and merge all patch sets from first list
> > during November. Then if everything goes well we will make code freeze
> > in December and release at the beginning of next year, preferably in January.
>
> Most of the patches from the list above are now under review or (almost)
> ready for merging. I will push all patches which got my RB recently
> after holidays.
>
> (Sadly) we have to add UEFI NX patches to the list above due to
> introduction of new requirements "for all applications to be signed by
> the Microsoft third-party Unified Extensible Firmware Interface (UEFI)
> Certificate Authority (CA)" [1]. I hope relevant patches will appear on
> the grub-devel in January or February.

After discussing the UEFI NX support with distros GRUB maintainers I am
dropping the feature from 2.12 release requirement. Simply speaking it
is still not ready... :-(

Most of the patches from the list above are in upstream right now. I am
still working on getting some important features into 2.12. Though at
this point things look good and I am planning to do the code freeze in
May. So, if you think we should still merge some patches drop me a line
ASAP.

> > I am considering to not block merges for tests and documentation during
> > code freeze.
>
> Nothing changes here...

Still no changes here...

Expect more updates in May...

Daniel

> [1] https://techcommunity.microsoft.com/t5/hardware-dev-center/new-uefi-ca-memory-mitigation-requirements-for-signing/ba-p/3608714

