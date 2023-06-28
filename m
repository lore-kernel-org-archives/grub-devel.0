Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qEXgL-0003DT-4O
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2023 12:06:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qEXfv-0002j4-U3
 for grub-devel@gnu.org; Wed, 28 Jun 2023 12:05:48 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qEXfr-0005Eh-K6
 for grub-devel@gnu.org; Wed, 28 Jun 2023 12:05:47 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37018 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2183245AbjF1QFh (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 28 Jun 2023 18:05:37 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 28 Jun 2023 18:05:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: "Baksik, Fred [USA]" <fred.baksik@mrcy.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: [EXTERNAL] Re: grub-2.06 fails to load 64bit Multiboot2 ELF with
 regions above 4GiB
Message-ID: <20230628160530.o43yvjwsdxymirsh@tomti.i.net-space.pl>
References: <1d91e73944c94ae6b8f307127ee3b826@BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM>
 <BN2P110MB1190647526DB7DF820B182F19258A@BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM>
 <20230623142453.fpjil55o6nktmaqt@tomti.i.net-space.pl>
 <BN2P110MB1190A69D1D7B83307C15FCB89223A@BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <BN2P110MB1190A69D1D7B83307C15FCB89223A@BN2P110MB1190.NAMP110.PROD.OUTLOOK.COM>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 28 Jun 2023 16:06:01 -0000

On Fri, Jun 23, 2023 at 03:10:36PM +0000, Baksik, Fred [USA] wrote:
> That is only true when boot services is enabled.  Which is not always true.
> The OS we are loading does not include the boot services tag.
>  
> Also it looks like the 4GiB limit was introduced with support of the 3.1.13
> Relocatable header tag.
> It appears that the extra restriction on non-relocatable images was interjected
> as a side effect.

OK, probably it should be done separately. Sorry, my fault. However, if
you do not run GRUB on x86-64 EFI platform how do you want to load the
image above 4 GiB? The Multiboot2 spec clearly states the machine has to
be in 32-bit mode during transition from the bootloader to the kernel.

I think it would be very helpful if you describe your use case in details.

Daniel

