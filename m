Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP3fd-0004SO-1c
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 08:31:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54793)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jP3fb-0004R1-AU
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:31:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jP3fZ-0000A5-J1
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:31:03 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42769)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jP3fZ-00009I-8j
 for grub-devel@gnu.org; Thu, 16 Apr 2020 08:31:01 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59648 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S83351AbgDPMa7 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 Apr 2020 14:30:59 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Apr 2020 14:30:56 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 2/2] json: Get rid of casts for `jsmntok_t`
Message-ID: <20200416123056.lo5aaw6bag27jvkf@tomti.i.net-space.pl>
References: <cover.1587032061.git.ps@pks.im>
 <0403a1982c2a1dc07b78792cb713bc7e9e23b9f5.1587032061.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0403a1982c2a1dc07b78792cb713bc7e9e23b9f5.1587032061.git.ps@pks.im>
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
X-List-Received-Date: Thu, 16 Apr 2020 12:31:04 -0000

On Thu, Apr 16, 2020 at 12:20:15PM +0200, Patrick Steinhardt wrote:
> With the upstream change having landed that adds a name to the
> previously anonymous `jsmntok` typedef, we can now add a forward
> declaration for that struct in our code. As a result, we no longer have
> to store the `tokens` member of `struct grub_json` as a void pointer but
> can instead use the forward declaration, allowing us to get rid of casts
> of that field.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

