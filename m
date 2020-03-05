Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9r0Y-0000OA-Je
	for mharc-grub-devel@gnu.org; Thu, 05 Mar 2020 08:57:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:56943)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j9r0V-0000KA-Ui
 for grub-devel@gnu.org; Thu, 05 Mar 2020 08:57:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j9r0U-0000Ce-TN
 for grub-devel@gnu.org; Thu, 05 Mar 2020 08:57:47 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:48004)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j9qzm-0007iO-4V
 for grub-devel@gnu.org; Thu, 05 Mar 2020 08:57:46 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57044 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1945152AbgCEN5A (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 5 Mar 2020 14:57:00 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 5 Mar 2020 14:56:59 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Peter Jones <pjones@redhat.com>
Subject: Re: [PATCH v2 10/12] efi/uga: Use video instead of fb as debug
 condition
Message-ID: <20200305135659.akhfyjawwcp5uu64@tomti.i.net-space.pl>
References: <20200304115851.3474263-1-javierm@redhat.com>
 <20200304115851.3474263-11-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200304115851.3474263-11-javierm@redhat.com>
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
X-List-Received-Date: Thu, 05 Mar 2020 13:57:49 -0000

On Wed, Mar 04, 2020 at 12:58:49PM +0100, Javier Martinez Canillas wrote:
> From: Peter Jones <pjones@redhat.com>
>
> All other video drivers use "video" as the debug condition instead of "fb"
> so change this in the efi/uga driver to make it consistent with the others.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

