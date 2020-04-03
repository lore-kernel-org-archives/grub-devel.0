Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKS0H-00012p-EJ
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2020 15:29:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52530)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jKS0E-000126-H2
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:29:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jKS0D-0002Xr-4F
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:29:18 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:50224)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jKS0C-0002SM-Ow
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:29:17 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46218 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1948638AbgDCT3O (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 3 Apr 2020 21:29:14 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 3 Apr 2020 21:29:11 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Peter Jones <pjones@redhat.com>
Subject: Re: [PATCH 10/10] module-verifier: make it possible to run checkers
 on grub-module-verifierxx.c
Message-ID: <20200403192911.sky7ioibmt3ddrqg@tomti.i.net-space.pl>
References: <20200313191717.829225-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200313191717.829225-1-javierm@redhat.com>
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
X-List-Received-Date: Fri, 03 Apr 2020 19:29:19 -0000

On Fri, Mar 13, 2020 at 08:17:17PM +0100, Javier Martinez Canillas wrote:
> From: Peter Jones <pjones@redhat.com>
>
> This makes it so you can treat grub-module-verifierxx.c as a file you can
> build directly, so syntax checkers like vim's "syntastic" plugin, which uses
> "gcc -x c -fsyntax-only" to build it, will work.
>
> One still has to do whatever setup is required to make it pick the right
> include dirs, which -W options we use, etc., but this makes it so you can do
> the checking on the file you're editing, rather than on a different file.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>
> ---
>
>  util/grub-module-verifier32.c | 2 ++
>  util/grub-module-verifier64.c | 2 ++
>  util/grub-module-verifierXX.c | 9 +++++++++
>  3 files changed, 13 insertions(+)

Comments for this patch are here:
  https://lists.gnu.org/archive/html/grub-devel/2018-09/msg00006.html

Daniel

