Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gQ93F-0002N0-Uf
	for mharc-grub-devel@gnu.org; Fri, 23 Nov 2018 05:51:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58163)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gQ93E-0002Mf-5L
	for grub-devel@gnu.org; Fri, 23 Nov 2018 05:51:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gQ939-0002Rg-Gr
	for grub-devel@gnu.org; Fri, 23 Nov 2018 05:51:08 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:32770)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gQ939-0002Gy-59
	for grub-devel@gnu.org; Fri, 23 Nov 2018 05:51:03 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60816 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S898768AbeKWKu4 (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 23 Nov 2018 11:50:56 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 23 Nov 2018 11:50:53 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Matthew Garrett <mjg59@google.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 2/3] verifiers: Core TPM support
Message-ID: <20181123105053.yozycgy5lwpnfw3q@tomti.i.net-space.pl>
References: <20181109234103.207730-1-matthewgarrett@google.com>
	<20181109234103.207730-2-matthewgarrett@google.com>
	<20181114173851.zjonwoyxv76mx54q@tomti.i.net-space.pl>
	<CACdnJutwQVsf4i+Y0E89zDux6_PpQVGWGOeT5GLGrLf582mLsg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CACdnJutwQVsf4i+Y0E89zDux6_PpQVGWGOeT5GLGrLf582mLsg@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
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
X-List-Received-Date: Fri, 23 Nov 2018 10:51:09 -0000

On Thu, Nov 15, 2018 at 12:23:32PM +1300, Matthew Garrett wrote:
> On Thu, Nov 15, 2018 at 6:39 AM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> > Could you be more C-ish? E.g. s/Major/major/, s/Minor/minor/, etc.
>
> These are the spec-defined member names, so I've a mild preference for
> keeping them that way - it makes it easier to compare with the spec
> and update stuff with later spec revisions. I've updated everything
> else, I'll resend now.

OK, but please add the title of spec which you are referring to into the
comment before these structs. This way it will be much easier to
understand why you diverge from the common naming convention.

Daniel

