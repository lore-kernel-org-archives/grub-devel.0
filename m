Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lqkqr-0007xd-I1
	for mharc-grub-devel@gnu.org; Tue, 08 Jun 2021 19:09:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52526)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <benh@kernel.crashing.org>)
 id 1lqkqp-0007xM-Rp
 for grub-devel@gnu.org; Tue, 08 Jun 2021 19:09:39 -0400
Received: from gate.crashing.org ([63.228.1.57]:50230)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <benh@kernel.crashing.org>) id 1lqkqm-0006PE-TM
 for grub-devel@gnu.org; Tue, 08 Jun 2021 19:09:39 -0400
Received: from ip6-localhost (localhost.localdomain [127.0.0.1])
 by gate.crashing.org (8.14.1/8.14.1) with ESMTP id 158N7QBT017388;
 Tue, 8 Jun 2021 18:07:27 -0500
Message-ID: <c592fd7a75e9dad9aebeb216a560ef25708373e5.camel@kernel.crashing.org>
Subject: Re: GRUB 2.06 is out - what next?
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: alexander.burmashev@oracle.com, phcoder@gmail.com
Date: Wed, 09 Jun 2021 09:07:26 +1000
In-Reply-To: <20210608175818.dq4pwlpc2xpfwnzl@tomti.i.net-space.pl>
References: <20210608175818.dq4pwlpc2xpfwnzl@tomti.i.net-space.pl>
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.36.5-0ubuntu1 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Received-SPF: permerror client-ip=63.228.1.57;
 envelope-from=benh@kernel.crashing.org; helo=gate.crashing.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, T_SPF_HELO_PERMERROR=0.01,
 T_SPF_PERMERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 08 Jun 2021 23:09:40 -0000

On Tue, 2021-06-08 at 19:58 +0200, Daniel Kiper wrote:
> As you may saw the GRUB 2.06 is out! This means, among others, code
> unfreeze... :-) I am going to start reviewing all the patches which are
> lingering in my mailbox since 2020 in July (yeah, this year if somebody
> wants to ask ;-) ). I will be going backwards. So, I will be looking at
> the latest patches first. If you think some patches are more important
> than others please reply to this email. I will try to take your voice
> into account. I hope I will be able to clear whole backlog by the end of
> this year. Of course your help is appreciated. Especially if you feel
> you are able to review a given set of patches. This should offload me
> a bit. In parallel I will be looking at the new patches which will be
> posted on the grub-devel. This way we should avoid new backlog in the
> future...

Hi Daniel, thanks for all this !

I'll be rebasing, testing and re-sending the MMIO serial patches, but
feel free to review the existing lot as i don't expect to change them
fundamentally other than minor rebase related glitches.

Cheers,
Ben.


