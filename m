Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mAZUo-0007Vk-V6
	for mharc-grub-devel@gnu.org; Mon, 02 Aug 2021 11:04:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59676)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mAZUn-0007Vb-LY
 for grub-devel@gnu.org; Mon, 02 Aug 2021 11:04:49 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38551)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mAZUl-0005Da-98
 for grub-devel@gnu.org; Mon, 02 Aug 2021 11:04:49 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49198 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2110860AbhHBPEn (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 2 Aug 2021 17:04:43 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 2 Aug 2021 17:04:41 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mislav =?utf-8?Q?Stubli=C4=87?= <Mislav.Stublic@logicbricks.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: Device tree support for x86 on Linux
Message-ID: <20210802150441.vuehkatuy6apyg36@tomti.i.net-space.pl>
References: <6DF2B90AE826754EAEE52A5F86D6E41C787A312A@mail.xylon.local>
 <20210730125905.lo3uaz6zcjnkr55j@tomti.i.net-space.pl>
 <6DF2B90AE826754EAEE52A5F86D6E41C787A3743@mail.xylon.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <6DF2B90AE826754EAEE52A5F86D6E41C787A3743@mail.xylon.local>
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
X-List-Received-Date: Mon, 02 Aug 2021 15:04:49 -0000

On Mon, Aug 02, 2021 at 01:18:21PM +0000, Mislav Stublić wrote:
> Hi Daniel,
>
> Sorry, sent an unfinished mail by mistake.

No worries.

> Regarding reusing existing code, there is grub-core/loader/efi/fdt.c
> which is mentioned in git log as not really platform specific (although
> it was part of arm64, and does follow EBBR to a degree), but i'm not
> sure if i can really use this for x86. grub-core/loader/efi/ftd.c uses
> grub_efi_allocate_pages_real which, if i understand correctly, calls
> UEFI to allocate memory in EfiACPIReclaimMemory. Not sure if this would
> work for x86 (regarding ACPI and its handling in Linux) and also it
> doesn't use grub_relocator_alloc_chunk_align as you mention.

Feel free to change anything what you need. Of course your changes
cannot break existing code. If you think a design document/email/...
will be better posting before the patches feel free to do that too.

Daniel

