Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mYTQ9-0003pv-8G
	for mharc-grub-devel@gnu.org; Thu, 07 Oct 2021 09:26:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:32768)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mYTQ6-0003oB-CG
 for grub-devel@gnu.org; Thu, 07 Oct 2021 09:26:46 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:44358)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mYTQ4-0000C8-Kx
 for grub-devel@gnu.org; Thu, 07 Oct 2021 09:26:46 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39490 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2106108AbhJGN0k (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 7 Oct 2021 15:26:40 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 7 Oct 2021 15:26:37 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mislav =?utf-8?Q?Stubli=C4=87?= <Mislav.Stublic@logicbricks.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: [PATCH] loader/i386/linux: Add device tree support
Message-ID: <20211007132637.3d2desyqo6ooyn3w@tomti.i.net-space.pl>
References: <6DF2B90AE826754EAEE52A5F86D6E41C787D78CF@mail.xylon.local>
 <20211006122926.px3xu6vly35x7umq@tomti.i.net-space.pl>
 <6DF2B90AE826754EAEE52A5F86D6E41C7B776F39@mail.xylon.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <6DF2B90AE826754EAEE52A5F86D6E41C7B776F39@mail.xylon.local>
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
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 Oct 2021 13:26:46 -0000

Hi Mislav,

First of all, please do not top post and wrap your long lines...

On Thu, Oct 07, 2021 at 09:23:14AM +0000, Mislav Stublić wrote:
> Hi,
>
> There is a lot of duplication as I have used existing implementation
> as a reference (arm, aarch64 and fdt). But refactoring existing
> implementation atop of implementing x86 didn’t seem realistic as those
> modules are quite different... at least when I first looked at this.
> My biggest question is how to unify existing memory allocation
> procedures as those are different, at least  in a sense x86 has
> relocator and the setup around it (or can/should this unification be
> avoided). Also, it seems there is a lot of divergence in UEFI
> implementations for which I'm not sure it can be avoided without
> bigger refactor of both UEFI and x86 code. But I would need to think
> some more on your suggestion, maybe it's not so complicated.

I am not sure you understand what I want. I do not ask you to unify UEFI
device tree code with non-UEFI device tree code. This can be difficult (but
not impossible). So, I want to have two device tree implementations: one
for UEFI platforms and another for non-UEFI platforms (when you start
working on this there is a chance we will see how to merge both into one;
though let's start with two implementations for simplicity). Then every
architecture/CPU implementation should use the former or the latter.
Does it sound OK for you?

Daniel

> Mislav
>
> > -----Original Message-----
> > From: Daniel Kiper [mailto:dkiper@net-space.pl]
> > Sent: Wednesday, October 06, 2021 2:29 PM
> > To: Mislav Stublić
> > Cc: grub-devel@gnu.org
> > Subject: Re: [PATCH] loader/i386/linux: Add device tree support
> >
> > Hi Mislav,
> >
> > On Tue, Sep 21, 2021 at 03:37:45PM +0000, Mislav Stublić wrote:
> > > Hi,
> > >
> > > This implements device tree support for x86. Unfortunately I haven't
> > > been able to test this on latest master but I have tested against 2.04
> > > and it works fine. I will test on master later but I wanted to get
> > > some initial comments if this is going in the right direction. What I
> > > haven't tested is firmware DTB loading support which only calls
> > > grub_efi_get_firmware_fdt from kern/efi implementation as I don't have
> > > hardware to test this scenario.
> >
> > I skimmed through your patch and it seems to me you are duplicating at
> > least some code from grub-core/loader/arm/linux.c. I would do this a bit
> > differently. First of all I would factor out non-UEFI device tree code
> > from grub-core/loader/arm/linux.c to a separate module. This should be
> > a separate patch. Then I would try to unify the interface for UEFI and
> > non-UEFI device tree code (again, separate patch). Of course if needed.
> > Then the last patch should add device tree support to the x86. If you
> > have any questions drop me a line.
> >
> > Anyway, thank you for taking a stab at this.
> >
> > Daniel

