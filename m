Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKOmW-0007dc-CH
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2020 12:02:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60490)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jKOmR-0007XA-CW
 for grub-devel@gnu.org; Fri, 03 Apr 2020 12:02:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jKOmQ-00013X-E4
 for grub-devel@gnu.org; Fri, 03 Apr 2020 12:02:51 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:49782)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jKOmQ-00010O-34
 for grub-devel@gnu.org; Fri, 03 Apr 2020 12:02:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45880 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1948614AbgDCP5J (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 3 Apr 2020 17:57:09 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 3 Apr 2020 17:57:07 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Olaf Hering <olaf@aepfle.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v1] http: return error on unhandled HTTP error responses
Message-ID: <20200403155707.hcagkkaixoxduchi@tomti.i.net-space.pl>
References: <20200317185614.7506-1-olaf@aepfle.de>
 <20200325185547.2pknd54rlihbrf3v@tomti.i.net-space.pl>
 <20200325203038.0eb13c46.olaf@aepfle.de>
 <20200326193647.wfjjtjcmpftbkzy2@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200326193647.wfjjtjcmpftbkzy2@tomti.i.net-space.pl>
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
X-List-Received-Date: Fri, 03 Apr 2020 16:02:52 -0000

On Thu, Mar 26, 2020 at 08:36:47PM +0100, Daniel Kiper wrote:
> On Wed, Mar 25, 2020 at 08:30:38PM +0100, Olaf Hering wrote:
> > Am Wed, 25 Mar 2020 19:55:47 +0100
> > schrieb Daniel Kiper <dkiper@net-space.pl>:
> >
> > > Should not we do the same for 404, file not found, a few lines above?
> >
> > Maybe. For some reason a 404 returns quickly, while a 400 will request
> > the file 4 times. With this patch there is still some delay, but the
> > request is sent just once. I wonder what the author had in mind, where
> > the error/state is actually supposed to be checked.
>
> May I ask you to do the change for 404 and test it too? If it works
> please post a new patch.

Ping?

Daniel

