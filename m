Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gobbZ-0007HU-QH
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2019 17:11:41 -0500
Received: from eggs.gnu.org ([209.51.188.92]:34484)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gobbX-0007HL-Mw
	for grub-devel@gnu.org; Tue, 29 Jan 2019 17:11:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gobbW-0007Xw-LL
	for grub-devel@gnu.org; Tue, 29 Jan 2019 17:11:39 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:57124)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gobbJ-0007Px-D0
	for grub-devel@gnu.org; Tue, 29 Jan 2019 17:11:27 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56022 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1833546AbfA2WLR (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 29 Jan 2019 23:11:17 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 29 Jan 2019 23:11:15 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Leif Lindholm <leif.lindholm@linaro.org>,
	Peter Jones <pjones@redhat.com>, Jon Masters <jcm@redhat.com>,
	julien.robin28@free.fr
Subject: Re: [PATCH v6 0/3] arm64: Support HP Envy X2
Message-ID: <20190129221115.uujczym2nxd7gnbj@tomti.i.net-space.pl>
References: <20190128133529.82445-1-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190128133529.82445-1-agraf@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Tue, 29 Jan 2019 22:11:40 -0000

On Mon, Jan 28, 2019 at 02:35:26PM +0100, Alexander Graf wrote:
> I got a new toy recently: An HP Envy X2 system. This is one of those shiny
> new Qualcomm Snapdragon based Windows tablet/notebook hybrid things.
>
> While running Windows on those is actually not a terribly bad experience now
> that WSL is out, I would like to see Linux run on those as well in the future.
>
> Unfortunately as far as I'm aware so far nobody was able to run self built
> binaries on the built-in UEFI version.
>
> Turns out, it's a problem with aligning the start of the header to 4k. Once
> we do that, binaries can be loaded just fine and run.
>
> The reason behind that is simple: Its firmware tries to ensure NX protection
> flags and can do so only when the code is 4K aligned.
>
> So to maintain compatibility with that device, this patch set just bumps all
> PE alignments to 4K always on all efi targets. This way we improve overall
> compatibility - there surely will be more devices coming with similar
> constraints.
>
> This gets us into alignment with how the MS tools build UEFI applications,
> so we should not run into compatibility problems about alignment going forward.
>
> v1 -> v2:
>
>   - Remove explicit device wording from patch
>   - Use GRUB_EFI_PAGE_SIZE
>
> v2 -> v3:
>
>   - Apply alignment to all architectures
>   - new patch: mkimage: Align efi sections on 4k boundary
>
> v3 -> v4:
>
>   - Reduce everything down to 1 patch which just adapts *all* alignment
>     to GRUB_EFI_PAGE_SIZE (4k).
>
> v4 -> v5:
>
>   - Use GRUB_EFI_PAGE_SIZE
>   - Add include to have above const defined
>   - new patch: mkimage: Clarify file alignment in efi case
>
> v5 -> v6:
>
>   - Change EFIxxHEADER_SIZE macros too
>   - Fix comment
>
> Alexander Graf (3):
>   mkimage: Use EFI32_HEADER_SIZE define in arm-efi case
>   mkimage: Align efi sections on 4k boundary
>   mkimage: Clarify file alignment in efi case
>
>  include/grub/efi/pe32.h | 11 +++++++++--
>  util/mkimage.c          | 19 +++++++------------
>  2 files changed, 16 insertions(+), 14 deletions(-)

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Adding Julien.

Julien, may I ask you to test this patch set on your machine?
This is what I am going to push if you confirm that it works.

Daniel

