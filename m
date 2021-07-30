Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m9S6c-0004Cl-JT
	for mharc-grub-devel@gnu.org; Fri, 30 Jul 2021 08:59:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47394)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1m9S6b-0004Cc-Az
 for grub-devel@gnu.org; Fri, 30 Jul 2021 08:59:13 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33659)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1m9S6Z-00072r-Gd
 for grub-devel@gnu.org; Fri, 30 Jul 2021 08:59:12 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43786 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2110792AbhG3M7I (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 30 Jul 2021 14:59:08 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 30 Jul 2021 14:59:05 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mislav =?utf-8?Q?Stubli=C4=87?= <Mislav.Stublic@logicbricks.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: Device tree support for x86 on Linux
Message-ID: <20210730125905.lo3uaz6zcjnkr55j@tomti.i.net-space.pl>
References: <6DF2B90AE826754EAEE52A5F86D6E41C787A312A@mail.xylon.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <6DF2B90AE826754EAEE52A5F86D6E41C787A312A@mail.xylon.local>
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
X-List-Received-Date: Fri, 30 Jul 2021 12:59:13 -0000

Hi Mislav,

On Thu, Jul 29, 2021 at 08:43:45AM +0000, Mislav Stublić wrote:
> Hi,
>
> I am planning to add support for device tree loading on x86 with
> UEFI and Linux as i understand this is currently not supported. We need
> this for a board we are developing so i would test my patches in our
> development environment.
>
> I have gone through current x86 loader code and some similar use cases
> so i  believe i could provide a patch but i also have some questions.
>
> Is this a feature you would accept upstream?

I do not see any issues with it. It would be nice if you could reuse
existing code as much as possible. And please remember that current GRUB
code does not allow you to load device tree files if UEFI Secure Boot is
enabled. You can find more info here: grub-core/kern/lockdown.c.

> As for technical questions, for this to work grub would need to set
> setup_data pointer (part of setup_header for linux kernel) that points
> to memory holding loaded dtb. But i'm not sure if such memory can
> just be allocated with grub_zalloc or is there some other allocation

The grub_zalloc() et consortes can be used for the GRUB "runtime" only.

> mechanism that would guarantee this will be preserved once control is
> handed over to linux kernel.

There are two functions in the GRUB which are doing what you want:
grub_relocator_alloc_chunk_align() and grub_relocator_alloc_chunk_addr().
It seems to me the former should be better for you.

Daniel

