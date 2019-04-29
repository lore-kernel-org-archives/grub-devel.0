Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hLEWo-00057v-VX
	for mharc-grub-devel@gnu.org; Mon, 29 Apr 2019 18:13:38 -0400
Received: from eggs.gnu.org ([209.51.188.92]:39429)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hLEWm-00057o-Sl
	for grub-devel@gnu.org; Mon, 29 Apr 2019 18:13:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hLEWl-0004Tl-1h
	for grub-devel@gnu.org; Mon, 29 Apr 2019 18:13:36 -0400
Received: from zulu616.server4you.de ([188.138.100.120]:51256)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hLEWg-0004Rd-Ju
	for grub-devel@gnu.org; Mon, 29 Apr 2019 18:13:33 -0400
Received: from macbook-2.local (x4d0970ba.dyn.telefonica.de [77.9.112.186])
	by csgraf.de (Postfix) with ESMTPSA id C251F3900309;
	Tue, 30 Apr 2019 00:13:22 +0200 (CEST)
Subject: Re: [PATCH] arm: Align section alignment with manual relocation
	offset code
To: Julien ROBIN <julien.robin28@free.fr>,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, Leif Lindholm <leif.lindholm@linaro.org>,
	Heinrich Schuchardt <xypron.glpk@gmx.de>,
	Steve McIntyre <steve@einval.com>, Colin Watson <cjwatson@ubuntu.com>
References: <20190427225542.15050-1-agraf@csgraf.de>
	<20190429090731.bbd5bszi7yve7l2u@tomti.i.net-space.pl>
	<37f844f5-92b9-6578-b8bb-2f72f5c667c2@free.fr>
From: Alexander Graf <agraf@csgraf.de>
Message-ID: <03d0b1bd-ec6f-28d0-d9ee-cc8be32d6254@csgraf.de>
Date: Tue, 30 Apr 2019 00:13:22 +0200
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.14; rv:60.0)
	Gecko/20100101 Thunderbird/60.6.1
MIME-Version: 1.0
In-Reply-To: <37f844f5-92b9-6578-b8bb-2f72f5c667c2@free.fr>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Mon, 29 Apr 2019 22:13:38 -0000

Hi Julien,

Thanks a lot for the very detailed report!

On 29.04.19 19:35, Julien ROBIN wrote:
>
> Seems that this patch is a step forward for arm-efi (32 bits), and
> doesn't affect others EFI targets (arm64-efi, i386-efi and x86_64-efi
> are still working fine, including the aarch64-laptop). So it's
> definitely better than nothing. However, for arm-efi (32 bits), as
> opposed to the previously suggested revert, this patch fails with some
> QEMU firmwares :
>
>   * --target=3Darm-linux-gnueabihf=C2=A0 --with-platform=3Defi
>       o fine with u-boot
>       o fine with https://efi.akeo.ie/QEMU_EFI/
>       o *not running fine* with "AAVMF32_code.fd" available into
>         Debian "qemu-efi-arm" package (buster and sid) : continuous
>         rain of Exception messages
>       o *not running fine* with recent versions of :
>         http://snapshots.linaro.org/components/kernel/leg-virt-tianocor=
e-edk2-upstream/latest/QEMU-ARM/
>         Welcome to Grub! Followed by 2 exception messages
>

This is because of some breakage with Thumb trampolines which seem to
get written into NX space now. Trying to isolate it down further with
Leif ...


The reason I didn't see the breakage was that both my local as well as
the Travis builds were using ARM mode, rather than Thumb. The reason it
works with U-Boot and the old OVMF version is that it they don't
implement NX.


Thanks a lot again,


Alex



