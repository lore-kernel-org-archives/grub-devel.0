Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jJFAZ-00043D-BM
	for mharc-grub-devel@gnu.org; Tue, 31 Mar 2020 07:34:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57470)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jJFAW-00042W-Mk
 for grub-devel@gnu.org; Tue, 31 Mar 2020 07:34:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jJFAV-0004yX-Lr
 for grub-devel@gnu.org; Tue, 31 Mar 2020 07:34:56 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:44133)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jJFAV-0004vL-BX
 for grub-devel@gnu.org; Tue, 31 Mar 2020 07:34:55 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39368 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1943117AbgCaLeu (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 31 Mar 2020 13:34:50 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 31 Mar 2020 13:34:46 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: tianjia.zhang@linux.alibaba.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	javierm@redhat.com
Subject: Re: [PATCH] efi/tpm: Fix memory leak in grub_tpm1/2_log_event()
Message-ID: <20200331113446.hlqu7jzvqc3ei2mu@tomti.i.net-space.pl>
References: <20200323115251.5827-1-tianjia.zhang@linux.alibaba.com>
 <7d92a74c-3ffe-70b1-62f5-3c867cc6ccfe@redhat.com>
 <20200325173500.ueritvdt4o3qfarz@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200325173500.ueritvdt4o3qfarz@tomti.i.net-space.pl>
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
X-List-Received-Date: Tue, 31 Mar 2020 11:34:57 -0000

On Wed, Mar 25, 2020 at 06:35:00PM +0100, Daniel Kiper wrote:
> On Mon, Mar 23, 2020 at 07:22:43PM +0100, Javier Martinez Canillas wrote:
> > Hello Tianjia,
> >
> > On 3/23/20 12:52 PM, Tianjia Zhang wrote:
> > > The memory requested for the event is not released here,
> > > causing memory leaks. This patch fixes this problem.
> > >
> > > Signed-off-by: Jia Zhang <zhang.jia@linux.alibaba.com>
> > > Signed-off-by: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
> > > ---
> >
> > Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

I have just pushed this patch. Thanks a lot for fixing this issue.

Daniel

