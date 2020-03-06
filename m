Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jAB9b-000374-Hc
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2020 06:28:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45998)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jAB9Y-000336-A0
 for grub-devel@gnu.org; Fri, 06 Mar 2020 06:28:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jAB9X-0008Bn-7s
 for grub-devel@gnu.org; Fri, 06 Mar 2020 06:28:28 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:49972)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jAB9W-00081l-S0
 for grub-devel@gnu.org; Fri, 06 Mar 2020 06:28:27 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58754 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1042264AbgCFL2M (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 6 Mar 2020 12:28:12 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 6 Mar 2020 12:28:06 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Mike Gilbert <floppym@gentoo.org>
Subject: Re: [PATCH] Enable the datetime module for the emu platform
Message-ID: <20200306112806.vljtossx2vyjnrn5@tomti.i.net-space.pl>
References: <20200305215218.2996938-1-floppym@gentoo.org>
 <dc1314b8-0ce1-631f-f6b4-afb464da631e@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <dc1314b8-0ce1-631f-f6b4-afb464da631e@redhat.com>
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
X-List-Received-Date: Fri, 06 Mar 2020 11:28:29 -0000

On Fri, Mar 06, 2020 at 11:09:08AM +0100, Javier Martinez Canillas wrote:
> Hello Mike,
>
> On 3/5/20 10:52 PM, Mike Gilbert wrote:
> > Fixes a build failure:
> >
> > grub-core/commands/date.c:49: undefined reference to `grub_get_weekday_name'
> > grub-core/commands/ls.c:155: undefined reference to `grub_unixtime2datetime'
> >
> > Bug: https://bugs.gentoo.org/711512
> > Signed-off-by: Mike Gilbert <floppym@gentoo.org>
> > ---
>
> Patch looks good to me and it fixes the issue.
>
> Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
> Tested-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

