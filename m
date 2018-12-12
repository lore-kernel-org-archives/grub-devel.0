Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gX5Y5-0001je-LC
	for mharc-grub-devel@gnu.org; Wed, 12 Dec 2018 09:31:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38709)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gX5Y3-0001iH-5r
	for grub-devel@gnu.org; Wed, 12 Dec 2018 09:31:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gX5Xz-0005rV-12
	for grub-devel@gnu.org; Wed, 12 Dec 2018 09:31:39 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:36563)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gX5Xy-0005lx-Jy
	for grub-devel@gnu.org; Wed, 12 Dec 2018 09:31:34 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56562 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1886759AbeLLOb1 (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 12 Dec 2018 15:31:27 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 12 Dec 2018 15:31:25 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Matthew Garrett <matthewgarrett@google.com>
Cc: grub-devel@gnu.org, Matthew Garrett <mjg59@google.com>
Subject: Re: [PATCH V3 3/3] verifiers: Add TPM documentation
Message-ID: <20181212143125.y6gi64xlk536apjy@tomti.i.net-space.pl>
References: <20181129192810.190769-1-matthewgarrett@google.com>
	<20181129192810.190769-3-matthewgarrett@google.com>
	<20181203144817.hafb5w6vsxjq2x77@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181203144817.hafb5w6vsxjq2x77@tomti.i.net-space.pl>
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
X-List-Received-Date: Wed, 12 Dec 2018 14:31:40 -0000

On Mon, Dec 03, 2018 at 03:48:17PM +0100, Daniel Kiper wrote:
> On Thu, Nov 29, 2018 at 11:28:10AM -0800, Matthew Garrett wrote:
> > Describe the behaviour of grub when the TPM module is in use.
> >
> > Signed-off-by: Matthew Garrett <mjg59@google.com>
>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> If there are no objections I will apply the patch series in a week or so.

Pushed. However, I have had to change "enable = efi;" to "enable = x86_64_efi;"
in grub-core/Makefile.core.def. Otherwise ARM EFI builds would be broken.
I hope that this is not a problem for you.

Daniel

