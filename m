Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hC5bd-0002nX-5K
	for mharc-grub-devel@gnu.org; Thu, 04 Apr 2019 12:52:49 -0400
Received: from eggs.gnu.org ([209.51.188.92]:50473)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hC5ba-0002nB-Bi
	for grub-devel@gnu.org; Thu, 04 Apr 2019 12:52:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hC5bZ-0003jl-Eu
	for grub-devel@gnu.org; Thu, 04 Apr 2019 12:52:46 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:49527)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hC5bY-0003UD-VX
	for grub-devel@gnu.org; Thu, 04 Apr 2019 12:52:45 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47868 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000200AbfDDQwh (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 4 Apr 2019 18:52:37 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 4 Apr 2019 18:52:34 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: WILLIAM NEW <mailist1go@gmail.com>
Cc: grub-devel <grub-devel@gnu.org>
Subject: Re: [PATCH] Optimization calculation expression of Macro
Message-ID: <20190404165234.o3nyle7g7adkr6wi@tomti.i.net-space.pl>
References: <CADnAmiQUv7vcbs2KJ2ZeLph-1uKOeSuh4pt8dT2hQwO+sASy2g@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CADnAmiQUv7vcbs2KJ2ZeLph-1uKOeSuh4pt8dT2hQwO+sASy2g@mail.gmail.com>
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
X-List-Received-Date: Thu, 04 Apr 2019 16:52:47 -0000

On Wed, Apr 03, 2019 at 05:27:18PM +0800, WILLIAM NEW wrote:
> Just to remove the common factor: "sizeof (grub_addr_t)"  from the
> numerator and denominator of the fractional expression of next var.
> Let me explant it:
> Shortly:
> H: struct grub_module_header ;
> B: grub_uint32_t ;
> A: grub_addr_t;
>
> Thus, original expression can be expressed as:
> var = (H *)((B*)var) + ( offset_exp ))
> +++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>              (((H*)var)->size + sizeof(A) - 1)    sizeof(A)  |
> offset_exp = --------------------------------- * ----------- |
>                       sizeof(A)                   sizeof(B)  |
> +++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>
> Remove the common factor "sizeof(A)" of fractional offset_exp, we got
> the result.
> offset_exp_new = ((H*)->size + sizeof(A) - 1) / sizeof(B)
>                    = ((struct grub_module_header *) var)->size +
> sizeof (grub_addr_t) -1) / sizeof (grub_uint32_t)
>
> so:
> var =(H *)(((B*)var) + ( (((H*)var)->size + sizeof(A) - 1) / sizeof(B) ))
>
>
> Still, the new offset express is meaningfull:
> numerator: ((struct grub_module_header *) var)->size + sizeof (grub_addr_t) -1)
>           it present the offset value united by byte.
> denominator: sizeof (grub_uint32_t)
> it's means "struct grub_module_header" alligned by sizeof(grub_uint32_t)
>
> Please feel free to contact me if you need any further information.

Gosh! I missed that somehow. Sorry about that. So,
  Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

