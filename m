Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKQt1-0006g7-Ue
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2020 14:17:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40118)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jKQt0-0006eo-3Z
 for grub-devel@gnu.org; Fri, 03 Apr 2020 14:17:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jKQsz-0006MH-1X
 for grub-devel@gnu.org; Fri, 03 Apr 2020 14:17:45 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:50061)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jKQsy-0006IJ-10
 for grub-devel@gnu.org; Fri, 03 Apr 2020 14:17:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46106 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1948582AbgDCSRm (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 3 Apr 2020 20:17:42 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 3 Apr 2020 20:17:37 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Hans de Goede <hdegoede@redhat.com>
Subject: Re: [PATCH 06/10] kern/term: Make grub_getkeystatus helper funtion
 available everywhere
Message-ID: <20200403181737.vs46afqha6eig3qz@tomti.i.net-space.pl>
References: <20200313191441.827475-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200313191441.827475-1-javierm@redhat.com>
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
X-List-Received-Date: Fri, 03 Apr 2020 18:17:47 -0000

On Fri, Mar 13, 2020 at 08:14:41PM +0100, Javier Martinez Canillas wrote:
> From: Hans de Goede <hdegoede@redhat.com>
>
> Move the grub_getkeystatus helper function from
> grub-core/commands/keystatus.c to grub-core/kern/term.c
> and export it so that it can be used outside of the
> keystatus command code too.
>
> Signed-off-by: Hans de Goede <hdegoede@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Again, why? And it would be nice if you mention in the patches like this
that the logic is unchanged.

Additionally, please put all code shuffling patches at the beginning of
the patchset.

If you do that you can add my RB.

Daniel

