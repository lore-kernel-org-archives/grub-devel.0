Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gToxl-0007bs-7P
	for mharc-grub-devel@gnu.org; Mon, 03 Dec 2018 09:12:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50362)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gToxg-0007Zb-L2
	for grub-devel@gnu.org; Mon, 03 Dec 2018 09:12:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gToxc-0000l5-UN
	for grub-devel@gnu.org; Mon, 03 Dec 2018 09:12:36 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:52513)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gToxa-0000Yi-LO
	for grub-devel@gnu.org; Mon, 03 Dec 2018 09:12:32 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43436 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1871684AbeLCOMW (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 3 Dec 2018 15:12:22 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 3 Dec 2018 15:12:20 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Matthew Garrett <matthewgarrett@google.com>
Cc: grub-devel@gnu.org, Matthew Garrett <mjg59@google.com>
Subject: Re: [PATCH V3 1/3] verifiers: Verify commands executed by grub
Message-ID: <20181203141220.jwwhaxqsdbfzt2ms@tomti.i.net-space.pl>
References: <20181129192810.190769-1-matthewgarrett@google.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181129192810.190769-1-matthewgarrett@google.com>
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
X-List-Received-Date: Mon, 03 Dec 2018 14:12:37 -0000

On Thu, Nov 29, 2018 at 11:28:08AM -0800, Matthew Garrett wrote:
> From: Matthew Garrett <mjg59@google.com>
>
> Pass all commands executed by grub to the verifiers layer. Most
> verifiers will ignore this, but some (such as the TPM verifier) want to
> be able to measure and log each command executed in order to ensure that
> the boot state is as expected.
>
> Signed-off-by: Matthew Garrett <mjg59@google.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

