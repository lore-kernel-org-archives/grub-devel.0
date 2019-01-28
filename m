Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1go60T-0002Kt-7u
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2019 07:27:17 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45847)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1go60Q-0002Jb-UA
	for grub-devel@gnu.org; Mon, 28 Jan 2019 07:27:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1go60Q-0003uw-7f
	for grub-devel@gnu.org; Mon, 28 Jan 2019 07:27:14 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:51606)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1go60O-0003ty-En
	for grub-devel@gnu.org; Mon, 28 Jan 2019 07:27:14 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52640 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1782335AbfA1M1J (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 28 Jan 2019 13:27:09 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 28 Jan 2019 13:27:07 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Leif Lindholm <leif.lindholm@linaro.org>,
	Peter Jones <pjones@redhat.com>, Jon Masters <jcm@redhat.com>
Subject: Re: [PATCH v5 3/3] mkimage: Clarify file alignment in efi case
Message-ID: <20190128122707.vzd3mztl5rjj4jfl@tomti.i.net-space.pl>
References: <20190125114516.12127-1-agraf@suse.de>
	<20190125114516.12127-4-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190125114516.12127-4-agraf@suse.de>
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
X-List-Received-Date: Mon, 28 Jan 2019 12:27:15 -0000

On Fri, Jan 25, 2019 at 12:45:16PM +0100, Alexander Graf wrote:
> There are a few spots in the PE generation code for EFI binaries that uses
> the section alignment rather than file alignment, even though the alignment
> is really only file bound.
>
> Replace those cases with the file alignment constant instead.
>
> Reported-by: Daniel Kiper <dkiper@net-space.pl>
> Signed-off-by: Alexander Graf <agraf@suse.de>

Great! However, this patch misses changes for EFI32_HEADER_SIZE
and EFI64_HEADER_SIZE macros. In general I think about
s/GRUB_PE32_SECTION_ALIGNMENT/GRUB_PE32_FILE_ALIGNMENT/
I have asked about that in my earlier emails too...

Daniel

