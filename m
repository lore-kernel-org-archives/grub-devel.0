Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gZxjt-0005YA-DO
	for mharc-grub-devel@gnu.org; Thu, 20 Dec 2018 07:47:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35488)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gZxjr-0005Y2-NL
	for grub-devel@gnu.org; Thu, 20 Dec 2018 07:47:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gZxjl-0008LD-Qf
	for grub-devel@gnu.org; Thu, 20 Dec 2018 07:47:42 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:50259)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gZxji-0008Dm-Ov
	for grub-devel@gnu.org; Thu, 20 Dec 2018 07:47:36 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36194 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1134007AbeLTMKE convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Thu, 20 Dec 2018 13:10:04 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 20 Dec 2018 13:10:02 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Peter =?iso-8859-1?Q?Gro=DFe?= <pegro@friiks.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] grub-mkconfig/20_linux_xen: Support multiple early
	initrd images
Message-ID: <20181220121002.7gfnh6kj7ercfjid@tomti.i.net-space.pl>
References: <20181208133503.32309-1-pegro@friiks.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <20181208133503.32309-1-pegro@friiks.de>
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
X-List-Received-Date: Thu, 20 Dec 2018 12:47:45 -0000

On Sat, Dec 08, 2018 at 02:35:03PM +0100, Peter Gro=DFe wrote:
> Add support for multiple, shared, early initrd images. These early
> images will be loaded in the order declared, and all will be loaded
> before the initrd image.
>
> While many classes of data can be provided by early images, the
> immediate use case would be for distributions to provide CPU
> microcode to mitigate the Meltdown and Spectre vulnerabilities.
>
> Xen has also support to load microcode updates provided as additional
> modules by the bootloader.
>
> There are two environment variables provided for declaring the early
> images.
>
> * GRUB_EARLY_INITRD_LINUX_STOCK is for the distribution declare
>   images that are provided by the distribution or installed packages.
>   If undeclared, this will default to a set of common microcode image
>   names.
>
> * GRUB_EARLY_INITRD_LINUX_CUSTOM is for user created images. User
>   images will be loaded after the stock images.
>
> These separate configurations allow the distribution and user to
> declare different image sets without clobbering each other.
>
> This also makes a minor update to ensure that UUID partition labels
> stay disabled when no initrd image is found, even if early images are
> present.
>
> This is basically a copy of a698240d "grub-mkconfig/10_linux: Support
> multiple early initrd images" by Matthew S. Turnbull.
>
> Signed-off-by: Peter Gro=DFe <pegro@friiks.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

