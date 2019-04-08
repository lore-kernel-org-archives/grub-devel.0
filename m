Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hDQXa-00023g-Ja
	for mharc-grub-devel@gnu.org; Mon, 08 Apr 2019 05:26:10 -0400
Received: from eggs.gnu.org ([209.51.188.92]:39589)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hDQXY-0001o1-2M
	for grub-devel@gnu.org; Mon, 08 Apr 2019 05:26:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hDQRR-00032M-GM
	for grub-devel@gnu.org; Mon, 08 Apr 2019 05:19:50 -0400
Received: from zulu616.server4you.de ([188.138.100.120]:35606)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hDQRR-00030M-3I
	for grub-devel@gnu.org; Mon, 08 Apr 2019 05:19:49 -0400
Received: from macbook-2.local (x5f753d91.dyn.telefonica.de [95.117.61.145])
	by csgraf.de (Postfix) with ESMTPSA id 27F9D390037D;
	Mon,  8 Apr 2019 11:19:46 +0200 (CEST)
Subject: Re: [RFC] arm64/linux/loader: Use EFI CODE allocations for the linux
	kernel
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Jeffrey Hugo <jeffrey.l.hugo@gmail.com>,
	Ard Biesheuvel <ard.biesheuvel@linaro.org>
References: <20190404145455.25872-1-jeffrey.l.hugo@gmail.com>
	<20190404165729.ffjrumfp63yq3g6t@tomti.i.net-space.pl>
	<20190405030657.5vmqjvr2dtex6vvi@bivouac.eciton.net>
From: Alexander Graf <agraf@csgraf.de>
Message-ID: <a6bc0b5c-6274-b465-5903-e5cdc0889c9b@csgraf.de>
Date: Mon, 8 Apr 2019 12:19:05 +0300
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.14; rv:60.0)
	Gecko/20100101 Thunderbird/60.6.1
MIME-Version: 1.0
In-Reply-To: <20190405030657.5vmqjvr2dtex6vvi@bivouac.eciton.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 188.138.100.120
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
X-List-Received-Date: Mon, 08 Apr 2019 09:26:09 -0000


On 05.04.19 06:06, Leif Lindholm wrote:
> On Thu, Apr 04, 2019 at 06:57:29PM +0200, Daniel Kiper wrote:
>> On Thu, Apr 04, 2019 at 07:54:55AM -0700, Jeffrey Hugo wrote:
>>> Some UEFI implementations for ARM64 devices apply strict permissions on
>>> the different allocation types.  In these implementations, DATA
>>> allocations have XN (execute never) permissions, preventing code execution
>>> from those pages.
>>>
>>> On these implementations, the Linux kernel is loaded to DATA pages, which
>>> causes a permission fault when GRUB attempts to kick off the kernel.  This
>>> results in a device crash.
>>>
>>> Fix this by allocating CODE pages for the Linux kernel.
>>>
>>> Signed-off-by: Jeffrey Hugo <jeffrey.l.hugo@gmail.com>
>> Make sense for me but I would like to hear Leif's opinion too. I treat
>> this a fix and if he is OK with it I am happy to take it into release.
> This complements f826330683675f0deb55b58fd229afd7d65fb053
> ("efi: change heap allocation type to GRUB_EFI_LOADER_CODE"), so I'm
> all for it.
>
> Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>
>
> This does bring to mind the clunkiness of the above. Marking
> *everything* executable bypasses the improved security provided by the
> firmware. Should I register a bug on Savannah to address this?
> (blatantly not for the upcoming release)


I quite frankly don't understand why we need to mark the PE binary as
CODE in the first place. I thought the whole point of invoking the UEFI
loader protocol was to ensure that the placement of sections from that
binary into CODE/DATA happens properly?

Or are we not calling LoadImage?


Alex



