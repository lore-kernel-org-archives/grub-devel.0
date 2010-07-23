Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OcMAO-0004ai-L1
	for mharc-grub-devel@gnu.org; Fri, 23 Jul 2010 13:36:12 -0400
Received: from [140.186.70.92] (port=42059 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OcMAM-0004a4-4E
	for grub-devel@gnu.org; Fri, 23 Jul 2010 13:36:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OcMAK-0003rT-V4
	for grub-devel@gnu.org; Fri, 23 Jul 2010 13:36:10 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:36788)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OcMAK-0003rN-Sb
	for grub-devel@gnu.org; Fri, 23 Jul 2010 13:36:08 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 2B0D1C4F0
	for <grub-devel@gnu.org>; Fri, 23 Jul 2010 13:36:08 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 1752BC50D; Fri, 23 Jul 2010 13:36:08 -0400 (EDT)
Date: Fri, 23 Jul 2010 13:36:08 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100723173608.GM2632@caffeine.csclub.uwaterloo.ca>
References: <20100722212326.GJ2632@caffeine.csclub.uwaterloo.ca>
	<4C492F0B.6020701@gmail.com>
	<20100723135737.GK2632@caffeine.csclub.uwaterloo.ca>
	<20100723153925.GL2632@caffeine.csclub.uwaterloo.ca>
	<4C49CB17.5040307@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4C49CB17.5040307@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub2 on power6 box.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 23 Jul 2010 17:36:11 -0000

On Fri, Jul 23, 2010 at 07:02:15PM +0200, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> Right now grub2 lists only aliased devices. You can either alias your
> disk or directly use:

Unfortunately I think IBM doesn't generate aliases at all.  I have no
idea how to set one (I can't find any documentation on what commands
are available on IBM's openfirmware).

> prefix=3D(/pci@800000020000200/pci1014\,02BD@1/sas/disk@20000,4)/
> I have some code on ls issue but the problem is to reliably determine i=
f 2 nodes are really the same device

So that syntax should work?

I tried doing something like:
ls (/pci@800000020000200/pci1014\,02BD@1/sas/disk@20000,4)/

It didn't like it.

ls (/pci@800000020000200/pci1014\,02BD@1/sas/disk@20000:4)/

didn't work either as far as I recall.

I will keep trying though.

--=20
Len Sorensen

