Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j1chd-0006sl-8X
	for mharc-grub-devel@gnu.org; Tue, 11 Feb 2020 16:04:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51995)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j1cha-0006sZ-KQ
 for grub-devel@gnu.org; Tue, 11 Feb 2020 16:04:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j1chZ-0003Wp-FM
 for grub-devel@gnu.org; Tue, 11 Feb 2020 16:04:14 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:33708)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j1chZ-0003HQ-3z
 for grub-devel@gnu.org; Tue, 11 Feb 2020 16:04:13 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56184 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1833677AbgBKVEE (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 11 Feb 2020 22:04:04 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 11 Feb 2020 22:04:01 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Jonathan Lebon <jlebon@redhat.com>, Adam Jackson <ajax@redhat.com>
Subject: Re: [RESEND PATCH v4 2/2] Make editenv chase symlinks including
 those across devices
Message-ID: <20200211210401.bofc2p3nsxdylirc@tomti.i.net-space.pl>
References: <20200117161043.3474202-1-javierm@redhat.com>
 <20200117161043.3474202-2-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200117161043.3474202-2-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Tue, 11 Feb 2020 21:04:15 -0000

On Fri, Jan 17, 2020 at 05:10:43PM +0100, Javier Martinez Canillas wrote:
> From: Peter Jones <pjones@redhat.com>
>
> The grub-editenv create command will wrongly overwrite /boot/grub2/grubenv
> with a regular file if grubenv is a symbolic link. But instead, it should
> create a new file in the path the symlink points to.
>
> This lets /boot/grub2/grubenv be a symlink to /boot/efi/EFI/fedora/grubenv
> even when they're different mount points, which allows grub2-editenv to be
> the same across platforms (i.e. UEFI vs BIOS).
>
> For example, in Fedora the GRUB EFI builds have prefix set to /EFI/fedora
> (on the EFI System Partition), but for BIOS machine it'll be /boot/grub2
> (which may or may not be its own mountpoint).
>
> With this patch, on EFI machines we can make /boot/grub2/grubenv a symlink
> to /boot/efi/EFI/fedora/grubenv, and the same copy of grub-set-default will
> work on both kinds of systems.
>
> Windows doesn't implement a readlink primitive, so the current behaviour is
> maintained for this operating system.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> Signed-off-by: Jonathan Lebon <jlebon@redhat.com>
> Reviewed-by: Adam Jackson <ajax@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

