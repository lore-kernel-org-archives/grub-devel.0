Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP3hF-0005Cn-8o
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 08:32:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54959)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jP3h9-0005Ae-0z
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:32:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jP3h7-00015C-W6
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:32:38 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42776)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jP3h7-00013q-2G
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:32:37 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59650 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S83351AbgDPMcf (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 Apr 2020 14:32:35 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Apr 2020 14:32:33 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Steve Langasek <steve.langasek@ubuntu.com>,
 Dimitri John Ledkov <xnox@ubuntu.com>, Hans de Goede <hdegoede@redhat.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v3] templates: Output a menu entry for firmware setup on
 UEFI FastBoot systems
Message-ID: <20200416123233.crbxh2njpdunzcov@tomti.i.net-space.pl>
References: <20200415103217.1894249-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200415103217.1894249-1-javierm@redhat.com>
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
X-List-Received-Date: Thu, 16 Apr 2020 12:32:43 -0000

On Wed, Apr 15, 2020 at 12:32:17PM +0200, Javier Martinez Canillas wrote:
> From: Steve Langasek <steve.langasek@ubuntu.com>
>
> The fwsetup command allows to reboot into the EFI firmware setup menu, add
> a template to include a menu entry on EFI systems that makes use of that
> command to reboot into the EFI firmware settings.
>
> This is useful for users since the hotkey to enter into the EFI setup menu
> may not be the same on all systems so users can use the menu entry without
> needing to figure out what key needs to be pressed.
>
> Also, if fastboot is enabled in the BIOS then often it is not possible to
> enter the firmware setup menu. So the entry is again useful for this case.
>
> Signed-off-by: Steve Langasek <steve.langasek@ubuntu.com>
> Signed-off-by: Dimitri John Ledkov <xnox@ubuntu.com>
> Signed-off-by: Hans de Goede <hdegoede@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

If there are no objection I will take this patch next week.

Daniel

