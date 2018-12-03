Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gTpNU-0001mF-1t
	for mharc-grub-devel@gnu.org; Mon, 03 Dec 2018 09:39:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33616)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gTpNS-0001lN-Jc
	for grub-devel@gnu.org; Mon, 03 Dec 2018 09:39:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gTpNO-0000Ie-Fh
	for grub-devel@gnu.org; Mon, 03 Dec 2018 09:39:14 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:52567)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gTpNO-0000HS-4F
	for grub-devel@gnu.org; Mon, 03 Dec 2018 09:39:10 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43448 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1881773AbeLCOjH (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 3 Dec 2018 15:39:07 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 3 Dec 2018 15:39:05 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Matthew Garrett <matthewgarrett@google.com>
Cc: grub-devel@gnu.org, Matthew Garrett <mjg59@google.com>
Subject: Re: [PATCH V3 2/3] verifiers: Core TPM support
Message-ID: <20181203143905.osgxd54rr5y3b7rs@tomti.i.net-space.pl>
References: <20181129192810.190769-1-matthewgarrett@google.com>
	<20181129192810.190769-2-matthewgarrett@google.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181129192810.190769-2-matthewgarrett@google.com>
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
X-List-Received-Date: Mon, 03 Dec 2018 14:39:15 -0000

On Thu, Nov 29, 2018 at 11:28:09AM -0800, Matthew Garrett wrote:
> From: Matthew Garrett <mjg59@google.com>
>
> Add support for performing basic TPM measurements. Right now this only
> supports extending PCRs statically and only on UEFI. In future we might
> want to have some sort of mechanism for choosing which events get logged
> to which PCRs, but this seems like a good default policy and we can wait
> to see whether anyone  has a use case before adding more complexity.
>
> Signed-off-by: Matthew Garrett <mjg59@google.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

