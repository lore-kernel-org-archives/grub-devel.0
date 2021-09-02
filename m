Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mLm8f-0002BB-CI
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2021 08:48:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37190)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mLm8d-00022M-8h
 for grub-devel@gnu.org; Thu, 02 Sep 2021 08:48:15 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37228)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mLm8b-0006su-J9
 for grub-devel@gnu.org; Thu, 02 Sep 2021 08:48:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50416 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2104723AbhIBMsI (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 2 Sep 2021 14:48:08 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 2 Sep 2021 14:48:06 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Erwan Velu <erwanaliasr1@gmail.com>
Cc: Erwan Velu <e.velu@criteo.com>, grub-devel@gnu.org,
 alexander.burmashev@oracle.com, phcoder@gmail.com
Subject: Re: [PATCH] kern/efi: Adding efi-watchdog command
Message-ID: <20210902124806.wrr35pjsusmxw6bn@tomti.i.net-space.pl>
References: <20210830140807.1328406-1-e.velu@criteo.com>
 <20210901162437.m3olfo74edbwxi5g@tomti.i.net-space.pl>
 <2199b508-68e8-f935-0f07-8d9dc14c869c@criteo.com>
 <20210902114222.otqopynjwbnixtwp@tomti.i.net-space.pl>
 <CAL2JzuwcNvtr6mn9ZAbdESDNoW_zN8B9PMAPq_CRMK-tDRqbfw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAL2JzuwcNvtr6mn9ZAbdESDNoW_zN8B9PMAPq_CRMK-tDRqbfw@mail.gmail.com>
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
X-List-Received-Date: Thu, 02 Sep 2021 12:48:15 -0000

On Thu, Sep 02, 2021 at 02:32:48PM +0200, Erwan Velu wrote:
> [...]
> The ext_cmd change is cool except the linker isn't happy as it cannot find the
> associated symbols.
> I asked a question on the IRC channel on this point.
> I'm not familiar with the dependencies definition in this project, where should
> I work to get ext_cmd being linked with kern/efi ?
> I tried inside grub-core/Makefile.core.def without much luck for now. I even
> wonder if we can linked modules with kern.
> If you can point me in the right direction for this. I checked some other
> commits around ext_cmd but none changes the makefiles.

Ugh... Sorry, I forgot extcmd interface is not available in the GRUB kernel.
So, please ignore this comment.

> I also forgot to mention, your review was high quality for a newcomer. You
> point to the sample commits and that's very useful to see the expectations.
> Thanks for that.

Nice to hear that. Thank you!

Daniel

