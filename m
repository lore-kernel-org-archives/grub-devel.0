Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pefSv-0001f3-St
	for mharc-grub-devel@gnu.org; Tue, 21 Mar 2023 13:08:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pefSu-0001dj-G1
 for grub-devel@gnu.org; Tue, 21 Mar 2023 13:08:04 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pefSs-0006yS-TB
 for grub-devel@gnu.org; Tue, 21 Mar 2023 13:08:04 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37366 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2181742AbjCURHz (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 21 Mar 2023 18:07:55 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 21 Mar 2023 18:07:53 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Atish Patra <atishp@atishpatra.org>,
 Fabian Vogt <fvogt@suse.de>, glin@suse.com
Subject: Re: strange grub error on ARM64
Message-ID: <20230321170753.yyv4cpwndwfthihy@tomti.i.net-space.pl>
References: <CAOnJCUL9uM3hkALn5c=0cayTzwP6qZY-ESjW1WX+xZQCPiLnEA@mail.gmail.com>
 <20230306205923.q3tuox3jesh6v6mu@tomti.i.net-space.pl>
 <3222720.44csPzL39Z@fabians-envy>
 <CAOnJCUK1BNapzrL3J-tRXjei_49HfMoedttMQtSM=fOog+ZNhg@mail.gmail.com>
 <20230307031741.3i5tcmxzeiecxcmj@lore>
 <CAOnJCUJyR=X1t5CA69ucitOne4xgrR56vOdVPw8ttpU_jjEK+w@mail.gmail.com>
 <20230310051540.5tngmy7gu4aa3rjq@lore>
 <20230316110212.jrkbizi34fyrw7ov@lore>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20230316110212.jrkbizi34fyrw7ov@lore>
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
X-List-Received-Date: Tue, 21 Mar 2023 17:08:04 -0000

On Thu, Mar 16, 2023 at 07:02:12PM +0800, Michael Chang via Grub-devel wrote:
> On Fri, Mar 10, 2023 at 01:15:40PM +0800, Michael Chang via Grub-devel wrote:
> > On Thu, Mar 09, 2023 at 02:10:54AM -0800, Atish Patra wrote:
> > > On Mon, Mar 6, 2023 at 7:21 PM Michael Chang <mchang@suse.com> wrote:
>
> [snip]
>
> > > I have a small favor to ask. Is it possible for you to test out the
> > > changes[1] on the ARM64 platform ?
> >
> > Sure. I'll do it next week and come back to you for any result.
>
> It all worked well for me until secure boot was enabled and MOK was used

Great!

> to verify the kernel image. Here is the error message:
>
>   error: ../../grub-core/loader/efi/linux.c:203:cannot load image.
>   Loading Linux 5.14.21-150400.24.46-default ...
>   Loading initial ramdisk ...
>
>   Press any key to continue...
>   [Security] 3rd party image[0] can be loaded after EndOfDxe: MemoryMapped(0x2,0x75754000,0x77A36200).
>   DxeImageVerificationLib: Image is signed but signature is not allowed by DB and SHA256 hash of image is not found in DB/DBX.
>   The image doesn't pass verification: MemoryMapped(0x2,0x75754000,0x77A36200)
>
> It is not a problem in the patch itself, but the LoadImage based
> approach hardly to work with MOK since the UEFI firmware doesn't
> recognize key stores other than the standard KEK and DB of type authvar.

I assume you started the GRUB without the shim. So, this is expected.

Anyway, thank you for doing the tests and confirming Atish's patch set
works as expected.

Daniel

