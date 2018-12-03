Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gTpWR-0007zc-NV
	for mharc-grub-devel@gnu.org; Mon, 03 Dec 2018 09:48:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36412)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gTpWO-0007yu-Sv
	for grub-devel@gnu.org; Mon, 03 Dec 2018 09:48:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gTpWK-000819-Kq
	for grub-devel@gnu.org; Mon, 03 Dec 2018 09:48:28 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:52581)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gTpWK-0007zM-2T
	for grub-devel@gnu.org; Mon, 03 Dec 2018 09:48:24 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43450 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S210697AbeLCOsU (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 3 Dec 2018 15:48:20 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 3 Dec 2018 15:48:17 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Matthew Garrett <matthewgarrett@google.com>
Cc: grub-devel@gnu.org, Matthew Garrett <mjg59@google.com>
Subject: Re: [PATCH V3 3/3] verifiers: Add TPM documentation
Message-ID: <20181203144817.hafb5w6vsxjq2x77@tomti.i.net-space.pl>
References: <20181129192810.190769-1-matthewgarrett@google.com>
	<20181129192810.190769-3-matthewgarrett@google.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181129192810.190769-3-matthewgarrett@google.com>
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
X-List-Received-Date: Mon, 03 Dec 2018 14:48:30 -0000

On Thu, Nov 29, 2018 at 11:28:10AM -0800, Matthew Garrett wrote:
> Describe the behaviour of grub when the TPM module is in use.
>
> Signed-off-by: Matthew Garrett <mjg59@google.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

If there are no objections I will apply the patch series in a week or so.

Thank you for doing the work.

Daniel

