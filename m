Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lUWYE-0005hz-Ae
	for mharc-grub-devel@gnu.org; Thu, 08 Apr 2021 11:26:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60548)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lUWYD-0005hr-0h
 for grub-devel@gnu.org; Thu, 08 Apr 2021 11:26:33 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35955)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lUWYB-0003m1-CB
 for grub-devel@gnu.org; Thu, 08 Apr 2021 11:26:32 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58798 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2095877AbhDHP0Y (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 8 Apr 2021 17:26:24 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 8 Apr 2021 17:26:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Nikita Ermakov <arei@altlinux.org>
Cc: Atish Patra <Atish.Patra@wdc.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 GRUB development mailing list <grub-devel@gnu.org>
Subject: Re: GRUB loader support for RISC-V Linux
Message-ID: <20210408152621.vnmteb3v7wzzl5i7@tomti.i.net-space.pl>
References: <38C8B1A2-FCC0-4472-BE47-2A4AABD355F7@wdc.com>
 <CANA1cB+8yO-T-GMU7naFf2PozZjoyM-0zzAQL+Bz1tZL8VjyWg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANA1cB+8yO-T-GMU7naFf2PozZjoyM-0zzAQL+Bz1tZL8VjyWg@mail.gmail.com>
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
X-List-Received-Date: Thu, 08 Apr 2021 15:26:33 -0000

Hey,

On Wed, Apr 07, 2021 at 06:48:54PM +0300, Nikita Ermakov wrote:
> Hi Atish,
>
> Thank you for the answer.
>
> On Sun, 4 Apr 2021 at 18:42, Atish Patra <Atish.Patra@wdc.com> wrote:
> > Hi Nikita,
> > Yes. It was discussed earlier that we should consolidate riscv &
> > ARM64 implementation as the ARM64 has a very generic implementation.
> > RISC-V should also use LOAD_FILE2 always.

I was going to ask about it at some point. So, I am happy that you
brought this up guys.

> > However, I couldn’t get time to revise the patches. I am on leave
> > until May. Is it possible to revise your patch series based on above
> > suggestions ? You can takeover my patches if you want or just start
> > from the scratch.
>
> Yes, I will try to implement these suggestions.

May I ask you to take a look at [1] too? This patch set waits for review
but I think it is good starting point. Or at least reference point...

Daniel

[1] https://lists.gnu.org/archive/html/grub-devel/2020-10/msg00124.html

