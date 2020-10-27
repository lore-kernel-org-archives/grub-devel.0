Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kXVJR-0006CJ-8B
	for mharc-grub-devel@gnu.org; Tue, 27 Oct 2020 16:11:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58666)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kXVJP-0006Bj-80
 for grub-devel@gnu.org; Tue, 27 Oct 2020 16:11:19 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58037)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kXVJN-0002cB-OL
 for grub-devel@gnu.org; Tue, 27 Oct 2020 16:11:18 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57808 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2052079AbgJ0ULQ (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 27 Oct 2020 21:11:16 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 27 Oct 2020 21:11:13 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Subject: Re: [PATCH] shim_lock: Enable module for all EFI platforms
Message-ID: <20201027201113.pbkp4x4sld4zcxed@tomti.i.net-space.pl>
References: <20200729071109.48906-1-tianjia.zhang@linux.alibaba.com>
 <20200917145857.u5zo5h74qyraimvn@tomti.i.net-space.pl>
 <feaa72ad-f2cd-61df-ee46-1dd3fc3c6a8f@linux.alibaba.com>
 <20200918213824.o6pqpiitrcwvz5pt@tomti.i.net-space.pl>
 <a484da61-c592-5923-225b-5a226549dcc7@physik.fu-berlin.de>
 <20200919115843.ia65a6yvk5umqhjf@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20200919115843.ia65a6yvk5umqhjf@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/10/27 14:03:44
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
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
X-List-Received-Date: Tue, 27 Oct 2020 20:11:19 -0000

On Sat, Sep 19, 2020 at 01:58:43PM +0200, Daniel Kiper wrote:
> On Sat, Sep 19, 2020 at 12:38:24AM +0200, John Paul Adrian Glaubitz wrote:
> > On 9/18/20 11:38 PM, Daniel Kiper wrote:
> > >> It is tested on x86_64-efi and arm64-efi platforms. I don’t have an
> > >> environment for x86 32-bit EFI, and I haven’t tested on this platform.
> > >
> > > It looks that this patch does not break any builds. So, I took it.
> >
> > Don't forget ia64 is an EFI platform as well. Would it break the build
> > or the boot process in case it's not compatible.
>
> It looks that all EFI stuff, including IA-64, build without any issue.
> However, if you could test IA-64 GRUB binary that would be great.

John, did you have a chance to run GRUB with shim_lock module on IA-64?

Daniel

