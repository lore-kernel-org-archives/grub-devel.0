Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gj49D-0003Rl-DB
	for mharc-grub-devel@gnu.org; Mon, 14 Jan 2019 10:27:31 -0500
Received: from eggs.gnu.org ([209.51.188.92]:41446)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gj495-0003MG-Jb
	for grub-devel@gnu.org; Mon, 14 Jan 2019 10:27:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gj492-00089L-B2
	for grub-devel@gnu.org; Mon, 14 Jan 2019 10:27:21 -0500
Received: from mx2.suse.de ([195.135.220.15]:36412 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1gj492-00088f-3O
	for grub-devel@gnu.org; Mon, 14 Jan 2019 10:27:20 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id D2687AF96;
	Mon, 14 Jan 2019 15:27:18 +0000 (UTC)
From: Alexander Graf <agraf@suse.de>
To: grub-devel@gnu.org
Cc: Leif Lindholm <leif.lindholm@linaro.org>, Peter Jones <pjones@redhat.com>,
	Jon Masters <jcm@redhat.com>, Ard Biesheuvel <ard.biesheuvel@linaro.org>,
	Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH v3 0/4] arm64: Support HP Envy X2
Date: Mon, 14 Jan 2019 16:27:14 +0100
Message-Id: <20190114152718.60629-1-agraf@suse.de>
X-Mailer: git-send-email 2.12.3
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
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
X-List-Received-Date: Mon, 14 Jan 2019 15:27:27 -0000

I got a new toy this week: An HP Envy X2 system. This is one of those shiny
new Qualcomm Snapdragon based Windows tablet/notebook hybrid things.

While running Windows on those is actually not a terribly bad experience now
that WSL is out, I would like to see Linux run on those as well in the future.

Unfortunately as far as I'm aware so far nobody was able to run self built
binaries on the built-in UEFI version.

Turns out, it's a problem with aligning the start of the header to 4k. Once
we do that, binaries can be loaded just fine and run.

The reason behind that is simple: Its firmware tries to ensure NX protection
flags and can do so only when the code is 4K aligned.

So to maintain compatibility with that device, this patch set just bumps the
header alignment to 4K always on arm64-efi and other efi targets. This way we
improve overall compatibility - there surely will be more devices coming with
similar constraints.

We also extend that alignemnt to any section that follows afterwards, to
ensure that other protection mechanisms will have a chance to protect
individual sections with page table bits.

This gets us into alignment with how the MS tools build UEFI applications,
so we should not run into compatibility problems about alignment going forward.

v1 -> v2:

  - Remove explicit device wording from patch
  - Use GRUB_EFI_PAGE_SIZE

v2 -> v3:

  - Apply alignment to all architectures
  - new patch: mkimage: Align efi sections on 4k boundary

Alexander Graf (4):
  mkimage: Simplify header size logic
  mkimage: Use EFI32_HEADER_SIZE define in arm-efi case
  mkimage: arm64-efi: Align header to page granularity
  mkimage: Align efi sections on 4k boundary

 util/mkimage.c | 27 ++++++++++-----------------
 1 file changed, 10 insertions(+), 17 deletions(-)

-- 
2.12.3


