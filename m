Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j45VU-0001fq-TM
	for mharc-grub-devel@gnu.org; Tue, 18 Feb 2020 11:13:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43453)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j45VQ-0001dP-AN
 for grub-devel@gnu.org; Tue, 18 Feb 2020 11:13:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j45VP-00031P-5V
 for grub-devel@gnu.org; Tue, 18 Feb 2020 11:13:52 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43558)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j45VO-0002zW-Pw
 for grub-devel@gnu.org; Tue, 18 Feb 2020 11:13:51 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39274 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1943117AbgBRQNp (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 18 Feb 2020 17:13:45 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 18 Feb 2020 17:13:43 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Juergen Gross <jgross@suse.com>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH] normal: Move common datetime functions out of the normal
 module
Message-ID: <20200218161343.vlo5e6rc4pyplc62@tomti.i.net-space.pl>
References: <20200214114414.1843607-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200214114414.1843607-1-javierm@redhat.com>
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
X-List-Received-Date: Tue, 18 Feb 2020 16:13:53 -0000

On Fri, Feb 14, 2020 at 12:44:14PM +0100, Javier Martinez Canillas wrote:
> The common datetime helper functions are currently included in the normal
> module, but this makes any other module that calls these functions to have
> a dependency with the normal module only for this reason.
>
> Since the normal module does a lot of stuff, it calls functions from other
> modules. But since other modules may depend on it for calling the datetime
> helpers, this could lead to circular dependencies between modules.
>
> As an example, when platform == xen the grub_get_datetime() function from
> the datetime module calls to the grub_unixtime2datetime() helper function
> from the normal module. Which leads to the following module dependency:
>
>     datetime -> normal
>
> and send_dhcp_packet() from the net module calls the grub_get_datetime()
> function, which leads to the following module dependency:
>
>     net -> datetime -> normal
>
> but that means that the normal module is not allowed to depend on net or
> any other module that depends on it due the transitive dependency caused
> by datetime. A recent patch attempted to add support to fetch the config
> file over the network, which leads to the following circular dependency:
>
>     normal -> net -> datetime -> normal
>
> So having the datetime helpers in the normal module makes it quite fragile
> and easy to add circular dependencies like these, that break the build due
> the genmoddep.awk script catching the issues.
>
> Fix this by taking the datetime helper functions out of the normal module
> and instead add them to the datetime module itself. Besides fixing these
> issues, it makes more sense to have these helper functions there anyways.
>
> Reported-by: Daniel Kiper <daniel.kiper@oracle.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

...and pushed with the rest of your patches...

Thank you for doing the work!

Daniel

