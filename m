Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oPME5-0000jG-RV
	for mharc-grub-devel@gnu.org; Sat, 20 Aug 2022 07:01:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57296)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oPME2-0000j5-6b
 for grub-devel@gnu.org; Sat, 20 Aug 2022 07:01:11 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56096)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oPME0-00086P-BF
 for grub-devel@gnu.org; Sat, 20 Aug 2022 07:01:09 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40384 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2155519AbiHTLAu (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 20 Aug 2022 13:00:50 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 20 Aug 2022 13:00:48 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Wei Zhang <zhangweilst@gmail.com>
Cc: Wei Zhang <zhangweilst@126.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH V2] i386: Using 64-bit boot protocol for 64-bit linux
 kernel
Message-ID: <20220820110048.z6c44vislr2gerfj@tomti.i.net-space.pl>
References: <20220723112042.43157-1-zhangweilst@126.com>
 <20220803153305.heiwfxtmv74wwme2@tomti.i.net-space.pl>
 <CAOWMExzqWrJnRYGanTqAXeRbAQXD6PfzF5jUM-PdaqDJcc=37w@mail.gmail.com>
 <20220811171828.bvozp7vsoiqj2d2x@tomti.i.net-space.pl>
 <CAOWMExwKMQ8pXKDDH0gtvAPD+o=t79dFBAHpqWbjRfo3s=e6uA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOWMExwKMQ8pXKDDH0gtvAPD+o=t79dFBAHpqWbjRfo3s=e6uA@mail.gmail.com>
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
X-List-Received-Date: Sat, 20 Aug 2022 11:01:12 -0000

On Fri, Aug 12, 2022 at 01:39:42PM +0800, Wei Zhang wrote:
> On Fri, Aug 12, 2022 at 1:18 AM Daniel Kiper <dkiper@net-space.pl> wrote:
> > On Thu, Aug 04, 2022 at 11:07:30PM +0800, Wei Zhang wrote:
> > > On Wed, Aug 3, 2022 at 11:33 PM Daniel Kiper <dkiper@net-space.pl> wrote:
> > > > On Sat, Jul 23, 2022 at 07:20:43PM +0800, Wei Zhang wrote:
> > > > > From: Wei Zhang <zhangweilst@gmail.com>
> > > > >
> > > > > Currently GRUB boots linux with 32-bit protocol for 64 bit kernel.
> > > > > Thus if both GRUB and linux kernel are in 64-bit, we'll have to go
> > > > > through 64-bit grub -> 32-bit boot protocol -> 64-bit kernel
> > > > > transitions, and extra instructions have to be executed in the kernel.
> > > > >
> > > > > Since linux has long ago supported 64-bit boot protocol, we can take
> > > > > advantage of that to directly boot to 64-bit kernel.
> > > > >
> > > > > To do this, first we determine whether the kernel is 64-bit by
> > > > > xloadflags (since linux boot protocol 2.12), then we build the
> > > > > identity-mapped page table required by the 64-bit kernel, and that's
> > > > > it. The memory needed by the page table is allocated after the
> > > > > protected kernel image proper.
> > > > >
> > > > > So if we're in 32-bit GRUB to boot a 64-bit kernel, the transition
> > > > > will happen before handing over to the kernel, and if we're in 64-bit
> > > > > GRUB, we don't have to go down to 32-bit and back to 64-bit. The
> > > > > 32-bit kernel boot process will not be affected.
> > > > >
> > > > > Tested on my 64-bit machine and QEMU.
> > > >
> > > > Could you tell us what target and platform you configure for the GRUB?
> > > > Or send us full GRUB configure command you use?
> > >
> > > Sure, I mainly focused on x86, and my configure command is:
> > > ./configure --target=x86_64 --with-platform=efi
> >
> > This is what I expected. I appreciate your work. Sadly this is not
> > a direction which we are heading. So, I have to NAK your patch.
>
> That's OK. This is just a random thought I had when I was going
> through the kernel boot code, and I'm happy that you took a look.
>
> > However,
> > if you want to improve the EFI boot protocol in the GRUB please take
> > a look at [1] and my comments starting at [2]. I would really want to
> > see the patch set at [1] updated and at some point merged into the GRUB
> > upstream.
>
> I haven't looked into it, but I'll take it if it's not too far beyond my scope:)

FYI, Ard reposted it [1].

Daniel

[1] https://lists.gnu.org/archive/html/grub-devel/2022-08/msg00187.html

