Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dmlW8-0003Tl-9R
	for mharc-grub-devel@gnu.org; Tue, 29 Aug 2017 14:45:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51383)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1dmlW5-0003TU-PN
	for grub-devel@gnu.org; Tue, 29 Aug 2017 14:45:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1dmlW2-0000zf-Ij
	for grub-devel@gnu.org; Tue, 29 Aug 2017 14:45:37 -0400
Received: from mx2.suse.de ([195.135.220.15]:47293 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1dmlW2-0000z0-8e
	for grub-devel@gnu.org; Tue, 29 Aug 2017 14:45:34 -0400
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id E50BEADFE;
	Tue, 29 Aug 2017 18:45:32 +0000 (UTC)
Subject: Re: [PATCH v3 2/2] efi: Free malloc regions on exit
To: Leif Lindholm <leif.lindholm@linaro.org>,
	The development of GNU GRUB <grub-devel@gnu.org>
References: <20170829160035.11987-1-agraf@suse.de>
	<20170829160035.11987-3-agraf@suse.de>
	<20170829182549.yc4wpdvbuvqzoayl@bivouac.eciton.net>
Cc: phcoder@gmail.com, mchang@suse.com, Daniel Kiper <dkiper@net-space.pl>,
	elliott@hpe.com
From: Alexander Graf <agraf@suse.de>
Message-ID: <4856f3b7-0dff-de6a-2f0d-f156a19ba80e@suse.de>
Date: Tue, 29 Aug 2017 20:45:32 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.6.0
MIME-Version: 1.0
In-Reply-To: <20170829182549.yc4wpdvbuvqzoayl@bivouac.eciton.net>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 195.135.220.15
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 29 Aug 2017 18:45:38 -0000

On 08/29/2017 08:25 PM, Leif Lindholm wrote:
> On Tue, Aug 29, 2017 at 06:00:35PM +0200, Alexander Graf wrote:
>> When we exit grub, we don't free all the memory that we allocated earlier
>> for our heap region. This can cause problems with setups where you try
>> to descend the boot order using "exit" entries, such as PXE -> HD boot
>> scenarios.
>>
>> Signed-off-by: Alexander Graf <agraf@suse.de>
> Really happy to see this, but repeating a comment here from irc:
> This deals with the biggest problem with returning to UEFI - GRUB
> allocates 25% of available RAM, which before this patch we don't
> release. However, various operations may allocate EFI memory directly,
> and those allocations are not currently being tracked.
>
> If further allocations could be tracked from
> grub_efi_allocate_pages_real, these could be unwound in
> _memory_fini(). Those can safely be allocated from the heap.

I'm using pool allocations now which *usually* go into a malloc like 
pool on the UEFI side anyway, hence I don't think we should complicate 
the logic even more and differentiate between heap and non-heap 
allocations. I'll just add all allocations from 
efi_allocate_pages_real() to the list and free them on exit - that 
should be safest.


Alex


