Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lMpHI-0004Z7-4i
	for mharc-grub-devel@gnu.org; Thu, 18 Mar 2021 05:49:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43760)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cjwatson@debian.org>)
 id 1lMpHG-0004Xi-Jt
 for grub-devel@gnu.org; Thu, 18 Mar 2021 05:49:14 -0400
Received: from b-painless.mh.aa.net.uk ([2001:8b0:0:30::52]:42187)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cjwatson@debian.org>)
 id 1lMpHE-0005HY-S2
 for grub-devel@gnu.org; Thu, 18 Mar 2021 05:49:14 -0400
Received: from
 f.b.1.7.2.1.e.f.f.f.a.c.5.0.a.6.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
 ([2001:8b0:bff2:eb14:6a05:caff:fe12:71bf] helo=riva.pelham.vpn.ucam.org)
 by painless-b.tch.aa.net.uk with esmtps
 (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.92)
 (envelope-from <cjwatson@debian.org>)
 id 1lMpHB-0001ye-O1; Thu, 18 Mar 2021 09:49:09 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
 by riva.pelham.vpn.ucam.org with esmtp (Exim 4.92)
 (envelope-from <cjwatson@debian.org>)
 id 1lMpH6-0005fN-42; Thu, 18 Mar 2021 09:49:04 +0000
Date: Thu, 18 Mar 2021 09:49:04 +0000
From: Colin Watson <cjwatson@debian.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, mchang@suse.com,
 javierm@redhat.com, ionic@ionic.de, didier@slint.fr
Subject: Re: [PATCH v5 2/2] Document new limitations on MBR gap support
Message-ID: <20210318094904.GB18653@riva.ucam.org>
References: <CAEaD8JMSuuVVzmJS6Vb-R0xDe-7SPa7915SoaQzTwDjfZsfHmQ@mail.gmail.com>
 <20201204135700.mmcqlgfgm7cnw66h@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20201204135700.mmcqlgfgm7cnw66h@tomti.i.net-space.pl>
User-Agent: Mutt/1.10.1 (2018-07-13)
Received-SPF: none client-ip=2001:8b0:0:30::52;
 envelope-from=cjwatson@debian.org; helo=b-painless.mh.aa.net.uk
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 18 Mar 2021 09:49:14 -0000

On Fri, Dec 04, 2020 at 02:57:00PM +0100, Daniel Kiper wrote:
> On Fri, Nov 13, 2020 at 09:28:16PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> > From 4bd2f59773bec11ad7be1ced5b49edbf44d711f2 Mon Sep 17 00:00:00 2001
> > From: Vladimir Serbinenko <phcoder@gmail.com>
> > Date: Tue, 10 Nov 2020 20:23:56 +0100
> > Subject: [PATCH 2/2] Document new limitations on MBR gap support
> >
> > Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
> 
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> This is last chance to complain! I am going to take this patch next week...

I only just saw this, sorry.

I agree with warning people, of course, and I agree that at some point
in the future it may simply no longer be possible to make other
configurations fit.  This has been at least a bit difficult for as long
as I've been working on GRUB, and I'm more than aware of the technical
problems.  I also of course agree that partitioning tools should leave a
generous region for the boot loader; as far as I'm aware all systems I
work on have done this for quite some time.

But we have to remember that the "fix" for an upgraded system already in
this situation is, realistically, to reinstall the system from scratch
(unless you're an expert capable of moving things around by hand, in
which case chances are you would have known better than to get into this
situation in the first place).  This is a very bad situation to leave
users in.  We should make strenuous attempts to avoid taking other
configurations over the critical threshold when they were previously
under it, even if that makes our code uglier.

We should be careful that we do not use this documentation change as an
excuse to reject bug reports about upgrade regressions out of hand.  It
may of course be that they turn out to be unfixable, but the difficulty
of repairing a system in this state means that we should have a very
high bar for giving up.

-- 
Colin Watson (he/him)                              [cjwatson@debian.org]

