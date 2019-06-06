Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hYnyf-0003sG-30
	for mharc-grub-devel@gnu.org; Thu, 06 Jun 2019 04:42:29 -0400
Received: from eggs.gnu.org ([209.51.188.92]:55443)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hYnyc-0003Zd-8N
	for grub-devel@gnu.org; Thu, 06 Jun 2019 04:42:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hYnv8-0007HW-Qc
	for grub-devel@gnu.org; Thu, 06 Jun 2019 04:38:51 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:43328)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hYnv8-0007Dv-FS
	for grub-devel@gnu.org; Thu, 06 Jun 2019 04:38:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57290 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1910654AbfFFIiq (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 6 Jun 2019 10:38:46 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 6 Jun 2019 10:38:43 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] hostfs: #undef open and close.
Message-ID: <20190606083843.k3ddlpmqk2d72hmg@tomti.i.net-space.pl>
References: <CAEaD8JNv5FyuYTUie=XFhirg=M0fmQ86W8tF4fxUWWVBcROweA@mail.gmail.com>
	<20190326112525.up4i6tieezhisfqs@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190326112525.up4i6tieezhisfqs@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 06 Jun 2019 08:42:27 -0000

On Tue, Mar 26, 2019 at 12:25:25PM +0100, Daniel Kiper wrote:
> On Mon, Mar 25, 2019 at 04:24:50PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> > >From 0cfd6226d200cce722e99230f5564e1bd9e45eff Mon Sep 17 00:00:00 2001
> > From: Vladimir Serbinenko <phcoder@google.com>
> > Date: Mon, 25 Mar 2019 16:14:54 +0100
> > Subject: [PATCH] hostfs: #undef open and close.
> >
> > Unlike in case of disks in this case it's just a single place, so it's easier to
> > just #undef
>
> I would prefer if you do the same think like for disks. Just for consistency.

Chatted about that patch with Vladimir. He told me that
it is not safe to change it before the release. So,
conditional Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>.
Vladimir promised to post updated version after the release.

Daniel

