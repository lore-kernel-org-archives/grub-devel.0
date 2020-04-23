Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jRZOZ-00032z-F3
	for mharc-grub-devel@gnu.org; Thu, 23 Apr 2020 06:47:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35554)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jRZOQ-00031M-WD
 for grub-devel@gnu.org; Thu, 23 Apr 2020 06:47:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jRZOP-0005re-Ig
 for grub-devel@gnu.org; Thu, 23 Apr 2020 06:47:42 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:57410)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jRZOP-0005r9-78
 for grub-devel@gnu.org; Thu, 23 Apr 2020 06:47:41 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52218 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1947218AbgDWKQm (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 23 Apr 2020 12:16:42 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 23 Apr 2020 12:16:38 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Hans Ulrich Niedermann <hun@n-dimensional.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 2/3] docs: Remove docs for non-existing pxe_unload command
Message-ID: <20200423101638.vfpq3kiuq56sfxnw@tomti.i.net-space.pl>
References: <20200422212913.67453657@infty.fritz.box>
 <20200422193241.319718-1-hun@n-dimensional.de>
 <20200422193241.319718-2-hun@n-dimensional.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200422193241.319718-2-hun@n-dimensional.de>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/23 06:47:34
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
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
X-List-Received-Date: Thu, 23 Apr 2020 10:47:43 -0000

On Wed, Apr 22, 2020 at 09:32:41PM +0200, Hans Ulrich Niedermann wrote:
> Remove the documentation for the pxe_unload command from
> the docs/grub.texi file.
>
> The pxe_unload command is not implemented in the grub
> source at all and appears to have been removed in commit
> 71a78acb0648d3d73c95ab0f021f907499aacc0 (from 2011-07-05).
>
> Signed-off-by: Hans Ulrich Niedermann <hun@n-dimensional.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

