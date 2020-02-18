Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j45X3-0003vP-ES
	for mharc-grub-devel@gnu.org; Tue, 18 Feb 2020 11:15:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43637)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j45X1-0003vD-PZ
 for grub-devel@gnu.org; Tue, 18 Feb 2020 11:15:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j45X0-0003oF-U3
 for grub-devel@gnu.org; Tue, 18 Feb 2020 11:15:31 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43575)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j45X0-0003ni-Jg
 for grub-devel@gnu.org; Tue, 18 Feb 2020 11:15:30 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39276 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1396490AbgBRQP3 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 18 Feb 2020 17:15:29 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 18 Feb 2020 17:15:27 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: mchang@suse.com, fmartine@redhat.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] verifiers: fix calling uninitialized function pointer
Message-ID: <20200218161527.jvdujc2dfske3zxa@tomti.i.net-space.pl>
References: <20200218100818.28840-1-mchang@suse.com>
 <53c2377c-90bb-40bf-c661-cf9cf41db466@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <53c2377c-90bb-40bf-c661-cf9cf41db466@redhat.com>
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
X-List-Received-Date: Tue, 18 Feb 2020 16:15:32 -0000

On Tue, Feb 18, 2020 at 12:44:30PM +0100, Javier Martinez Canillas wrote:
> On 2/18/20 11:08 AM, Michael Chang wrote:
> > The necessary check for null before use of function ver->close is not
> > taking place in the failure path. This patch simply adds the missing
> > check and fixes the problem that grub hangs indefinitely after booting
> > rogue image without valid signature if secure boot turned on.
> >
> > Now it displays like this for booting rogue uefi image.
> >
> > error: bad shim signature
> > error: you need to load the kernel first
> >
> > Press any key to continue...
> >
> > and then you can go back to boot menu by pressing any key or after a few
> > seconds expired.
> >
> > Signed-off-by: Michael Chang <mchang@suse.com>
> > ---
>
> Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> and pushed...

Thanks,

Daniel

