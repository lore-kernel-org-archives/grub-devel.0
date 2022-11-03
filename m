Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oqeVW-0001ZV-3T
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2022 14:00:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oqeVU-0001Yo-Ex
 for grub-devel@gnu.org; Thu, 03 Nov 2022 14:00:00 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oqeVS-0008RK-Pa
 for grub-devel@gnu.org; Thu, 03 Nov 2022 14:00:00 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42488 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2155767AbiKCR7w (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 3 Nov 2022 18:59:52 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 3 Nov 2022 18:59:47 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Pete Batard via Grub-devel <grub-devel@gnu.org>
Cc: Pete Batard <pete@akeo.ie>
Subject: Re: GRUB 2.12 release - update
Message-ID: <20221103175947.x5qx5w3zrcvtitvc@tomti.i.net-space.pl>
References: <20221026145209.l47qg4rjldxadp74@tomti.i.net-space.pl>
 <529d3d6c-0aea-f8ac-5099-a7c1668756d6@akeo.ie>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <529d3d6c-0aea-f8ac-5099-a7c1668756d6@akeo.ie>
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
X-List-Received-Date: Thu, 03 Nov 2022 18:00:00 -0000

Hi Pete,

On Fri, Oct 28, 2022 at 01:42:39PM +0100, Pete Batard via Grub-devel wrote:
> Hi Daniel,
>
> Thanks for keeping us updated on your the release progress and release
> plans.
>
> On 2022.10.26 15:52, Daniel Kiper wrote:
> > We are getting closer to the 2.12 release. Sadly we still do not have
> > many of important patch sets in the tree. So, I am going to spend more
> > time on reviews in the following weeks. Below you can find my list of
> > key patch sets which should land in the release:
> >    - Dynamic allocation of memory regions and IBM vTPM v2,
> >    - Unify ARM64 & RISC-V Linux Loader,
> >    - Add support for LoongArch,
> >    - plainmount: Support plain encryption mode,
> >    - Glenn's tests fixes.
> >
> > Of course all patches which got my RB or are under review will be merged too.
> >
> > There is also "nice to have" list but I do not consider lack of this
> > patch sets as release blockers:
> >    - Add support for EFI file system transposition,
>
> I'm afraid I will have to strongly disagree about this being a mere "nice to
> have".
>
> Lack of support for EFI file system transposition needs to be considered as
> blocking as if grub-mkrescue was producing ISOs that *broke* the ability to
> write them in dd mode. In other words, if someone came to this list and told
> you that grub-mkrescue in its current state was unable to produce functional
> ISOHybrid images that can be copied in dd mode, I am pretty sure that it
> would be treated as a showstopper.
>
> Well, it is exactly that. Except the showstopping happens with the
> alternative to dd mode.
>
> It is that simple.
>
> And it is exceedingly disheartening for folks who are ultimately advocating
> for the end-users' welfare (rather than the distro maintainer's welfare,
> because these two do not always entirely overlap) to see that, yet again,
> the ability to create ISOHybrid media using EFI file system transposition is
> being treated as a simple "nice to have" feature, instead of the "SHOULD
> have equal footing as dd" that it should arguably be viewed as.
>
> In my submission from 2022-06-06, I have provided more than a dozen direct
> examples of how having a casual approach to EFI File system transposition is
> very negatively impacting end users, and I could easily pick a dozen more
> examples that intervened since I submitted the series. So I will kindly
> remind folks that we're not talking about an alleged or estimated negative
> impact here. The negative impact of not supporting EFI file system
> transposition is happening. It is affecting thousands of ISOHybrid end
> users. And the failure of grub-mkrescue to produce ISOHybrids that can be
> used in file system transposition mode is going to continue to be a major
> contributor to it.
>
> So, let me go over the main points yet again, so that, maybe, it'll start to
> make sense why this issue needs to be treated as as the showstopper it
> actually is.

[...]

Thank you for detailed explanation. I can consider your patches as more
than "nice to have" but it may mean we will have to delay code freeze
and maybe release date. To reduce impact on dates please be ready to
reply to my comments as quickly as possible when I start reviewing your
patches. Probably I will start doing that in a few weeks. I hope it
is OK for you...

Daniel

