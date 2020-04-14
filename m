Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jORVh-0000XN-5R
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2020 15:46:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42356)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jORVf-0000X4-D0
 for grub-devel@gnu.org; Tue, 14 Apr 2020 15:46:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jORVe-0006uQ-Ff
 for grub-devel@gnu.org; Tue, 14 Apr 2020 15:46:15 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39753)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jORVe-0006uA-4H
 for grub-devel@gnu.org; Tue, 14 Apr 2020 15:46:14 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55686 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1949535AbgDNTqM (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 14 Apr 2020 21:46:12 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 14 Apr 2020 21:46:09 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Hans de Goede <hdegoede@redhat.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v2 0/6] Improvements to EFI console and terminal drivers
 for Flicker Free Boot
Message-ID: <20200414194609.64bcojlxypefopu3@tomti.i.net-space.pl>
References: <20200407090351.50921-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200407090351.50921-1-javierm@redhat.com>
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
X-List-Received-Date: Tue, 14 Apr 2020 19:46:16 -0000

On Tue, Apr 07, 2020 at 11:03:45AM +0200, Javier Martinez Canillas wrote:
> Hello,
>
> This patch series was split from a previously posted patch-set [0]. It contains
> improvements for the EFI console and terminal drivers that allows to avoid the
> switch to text-mode until is needed.
>
> This is part of the patches we have in Fedora to support the Flicker Free Boot
> feature [1], which allows to have a seamless boot experience with no graphical
> transitions that aren't necessary. More info can be found in Hans' blog [2,3].
>
> We have additional patches for this feature, for example template changes that
> makes hiding the menu only when the previous boot was successful, and to make
> GRUB less noisy and not print unnecessary output. But those will be posted in
> the future once the paches on this set land.

Except some nitpicks Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>.
So, feel free to add my RB if you fix them or I can do it for you before
committing...

Daniel

