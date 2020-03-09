Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jBHZd-0000pK-E9
	for mharc-grub-devel@gnu.org; Mon, 09 Mar 2020 08:31:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59705)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jBHZX-0000fr-K5
 for grub-devel@gnu.org; Mon, 09 Mar 2020 08:31:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jBHZW-0007gf-Fw
 for grub-devel@gnu.org; Mon, 09 Mar 2020 08:31:51 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:54742)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jBHZW-0007YO-45
 for grub-devel@gnu.org; Mon, 09 Mar 2020 08:31:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35922 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S390551AbgCIMbi (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 9 Mar 2020 13:31:38 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 9 Mar 2020 13:31:35 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Olaf Hering <olaf@aepfle.de>
Subject: Re: [PATCH 1/2] build: Fix option to explicitly disable memory
 debugging
Message-ID: <20200309123135.syqbwhrqzbssnpwu@tomti.i.net-space.pl>
References: <cover.1583584285.git.ps@pks.im>
 <ac2ba1a933732086633927f7423002c928d7adff.1583584285.git.ps@pks.im>
 <ed3b287c-2648-1ae4-61b5-518f594d78c7@molgen.mpg.de>
 <20200309122234.GA5843@ncase>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200309122234.GA5843@ncase>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Mon, 09 Mar 2020 12:31:53 -0000

On Mon, Mar 09, 2020 at 01:22:34PM +0100, Patrick Steinhardt wrote:
> On Mon, Mar 09, 2020 at 12:18:41PM +0100, Paul Menzel wrote:
> > Dear Patrick,
> >
> > On 2020-03-07 17:29, Patrick Steinhardt wrote:
> > > The memory management system supports a debug mode that can be enabled
> > > at build time by passing "--enable-mm-debug" to the configure script.
> > > Passing the option will cause us define MM_DEBUG as expected, but in
> > > fact the reverse option "--disable-mm-deubg" will do the exact same
> >
> > s/deubg/debug/
>
> Thanks for pointing this out! Daniel, you want me to send out a v2 of
> this to fix the typo or will you fix it up locally?

I will fix it locally...

Daniel

