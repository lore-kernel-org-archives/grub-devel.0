Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1miIPq-0004GL-L5
	for mharc-grub-devel@gnu.org; Wed, 03 Nov 2021 11:43:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37960)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1miIPp-0004Fs-6n
 for grub-devel@gnu.org; Wed, 03 Nov 2021 11:43:05 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37735)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1miIPn-0001lR-Cx
 for grub-devel@gnu.org; Wed, 03 Nov 2021 11:43:04 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57372 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2116726AbhKCPnA (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 3 Nov 2021 16:43:00 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 3 Nov 2021 16:42:56 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Chris Plant <chris@monkeyircd.org>
Cc: grub-devel@gnu.org
Subject: Re: Multiboot ELF Loader - Alignment
Message-ID: <20211103154256.xnsjmyevywdvbmvt@tomti.i.net-space.pl>
References: <20211026123413.7ykln34h66dvvd3i@tomti.i.net-space.pl>
 <6D313D4F-96C8-4852-BA46-89FFD989E761@monkeyircd.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <6D313D4F-96C8-4852-BA46-89FFD989E761@monkeyircd.org>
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
X-List-Received-Date: Wed, 03 Nov 2021 15:43:05 -0000

On Tue, Oct 26, 2021 at 02:51:20PM +0100, Chris Plant wrote:
> Thanks for the detailed reply, I think I’ve got to the bottom of this now, I realised what I missed just after I sent this email.
> > On 26 Oct 2021, at 13:35, Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > ﻿Hey,
> >
> >> On Thu, Oct 21, 2021 at 08:46:06PM +0100, Chris Plant wrote:
> >> Hello,
> >>
> >> I'm continuing to play with Multiboot2 on ARM64 on a Raspberry Pi, and
> >> I've run into something which I'm trying to understand.
> >
> > Why do you use Multiboot2 on ARM64?
>
> I guess the question is why wouldn’t I?  Is the assumption that I should use ARM32 and switch after booting?

It is difficult to say anything if I do not know the details about your
use case. That is why I am asking. And I am in particular interested in
what kind of "firmware" you are using for your project. UEFI? Anything
else?

Daniel

