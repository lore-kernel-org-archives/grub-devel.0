Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gRdQ5-0000MF-Jp
	for mharc-grub-devel@gnu.org; Tue, 27 Nov 2018 08:28:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41132)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gRdQ3-0000Jt-7J
	for grub-devel@gnu.org; Tue, 27 Nov 2018 08:28:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gRdPy-0001Zt-4D
	for grub-devel@gnu.org; Tue, 27 Nov 2018 08:28:51 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:41323)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gRdPx-0001WY-J4
	for grub-devel@gnu.org; Tue, 27 Nov 2018 08:28:46 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37490 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1880664AbeK0N2m (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 27 Nov 2018 14:28:42 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 27 Nov 2018 14:28:40 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Christopher Lucas <christopher.lucas@rz.uni-freiburg.de>
Cc: grub-devel@gnu.org
Subject: Re: Network boot
Message-ID: <20181127132840.5mydcwfvgmzx47sm@tomti.i.net-space.pl>
References: <d9ba180b-2204-cf8f-0090-027d14cf4712@rz.uni-freiburg.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d9ba180b-2204-cf8f-0090-027d14cf4712@rz.uni-freiburg.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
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
X-List-Received-Date: Tue, 27 Nov 2018 13:28:52 -0000

Hi Christopher,

Re-adding grub-devel. Next time please do not drop it if it is not
required. Other people may learn something from your experience too.

On Fri, Nov 16, 2018 at 01:34:51PM +0100, Christopher Lucas wrote:
> Hello,
>
> No problem for the delay. That's good to clarify because I couldn't find a
> clear answer if it was possible to load a 64-bit UEFI from a 32-bit UEFI.
>
> However, I still found a work around. Very complex, for nothing much. I
> ended up loading a custom 32-bit kernel and initramfs from a 32-bit efi
> script. I just use kexec in the 32-bit kernel to load a 64-bit.
>
> It works, it's the most important thing. Thanks for the clarification.

Another option is CONFIG_EFI_MIXED in Linux kernel. If your kernel is
build with it enabled then...

  Enabling this feature allows a 64-bit kernel to be booted on
  a 32-bit firmware, provided that your CPU supports 64-bit mode.

  Note that it is not possible to boot a mixed-mode enabled
  kernel via the EFI boot stub - a bootloader that supports
  the EFI handover protocol must be used.

Above thing is an excerpt from CONFIG_EFI_MIXED help.

I hope that helps.

Daniel

