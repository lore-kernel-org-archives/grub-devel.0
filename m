Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gZwZ7-00070N-4D
	for mharc-grub-devel@gnu.org; Thu, 20 Dec 2018 06:32:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44528)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gZwZ4-00070F-7a
	for grub-devel@gnu.org; Thu, 20 Dec 2018 06:32:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gZwYz-0004Jr-9e
	for grub-devel@gnu.org; Thu, 20 Dec 2018 06:32:30 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:50136)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gZwYy-0004Fu-Re
	for grub-devel@gnu.org; Thu, 20 Dec 2018 06:32:25 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36162 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1880717AbeLTL1W (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 20 Dec 2018 12:27:22 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 20 Dec 2018 12:27:19 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, eric.snowberg@oracle.com
Subject: Re: Fixing GRUB build issues on SPARC
Message-ID: <20181220112719.2q755vhvxymqycca@tomti.i.net-space.pl>
References: <87918ec6-6246-5f43-e334-ba25957a9bf9@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87918ec6-6246-5f43-e334-ba25957a9bf9@physik.fu-berlin.de>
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
X-List-Received-Date: Thu, 20 Dec 2018 11:32:31 -0000

Hey,

CC-ing Eric.

On Tue, Dec 18, 2018 at 12:24:43PM +0100, John Paul Adrian Glaubitz wrote:
> Hello!
>
> Since GRUB is still failing to build from source on SPARC targets due the
> fact that binutils upstream dropped support for a.out on SPARC [1, 2, 3],
> I have begun working on integrating the elftoaout [4] utility into the GRUB
> source tree to use the tool to convert ELF images to a.out during boot.
>
> Would integrating elftoaout into the GRUB source tree be an acceptable solution
> to address the build issue or would anyone rather like to see a different
> approach to address the build issue?

I am afraid that we do not have better solution here. So, let's try
that. However, there is another question. Should we use elftoaout tool
even if older binutils package is installed in the system? Should not we
fallback to binutils then? Hmmm... Probably it is batter to have an
uniform build method regardless of the version of binutils installed.
Hence, elftoaout is the way to go...

Daniel

