Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fTnW9-0005gZ-26
	for mharc-grub-devel@gnu.org; Fri, 15 Jun 2018 08:07:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56526)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fTnW6-0005d9-9s
	for grub-devel@gnu.org; Fri, 15 Jun 2018 08:07:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fTnW2-0005sx-TJ
	for grub-devel@gnu.org; Fri, 15 Jun 2018 08:07:46 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:39972)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fTnW2-0005rt-Fx
	for grub-devel@gnu.org; Fri, 15 Jun 2018 08:07:42 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1845083AbeFOMHh (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 15 Jun 2018 14:07:37 +0200
Date: Fri, 15 Jun 2018 14:07:37 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: jame88fane@gmx.de
Cc: grub-devel@gnu.org
Subject: Re: Grub2 EFI: compatibility with wimboot
Message-ID: <20180615120737.GA17811@router-fw-old.local.net-space.pl>
References: <001001d3fcfa$a3abb880$eb032980$@gmx.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <001001d3fcfa$a3abb880$eb032980$@gmx.de>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Fri, 15 Jun 2018 12:07:47 -0000

Hi,

On Tue, Jun 05, 2018 at 08:25:53PM +0200, jame88fane@gmx.de wrote:
> Hello,
>
> I wanted to ask if it would be possible to make the compatibility with
> wimboot in Grub2 EFI? currently only legacy works.
>
> http://ipxe.org/wimboot
>
> that would be really nice.

We are happy to help but first of all we need more info
about your legacy BIOS and UEFI usage. Could you send us
your config files, error messages, etc.?

Daniel

