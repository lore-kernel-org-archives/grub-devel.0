Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gPUQJ-0001Hx-Rk
	for mharc-grub-devel@gnu.org; Wed, 21 Nov 2018 10:28:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51998)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPUQH-0001Go-Lj
	for grub-devel@gnu.org; Wed, 21 Nov 2018 10:28:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPUQD-0006r8-Ks
	for grub-devel@gnu.org; Wed, 21 Nov 2018 10:28:13 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:56301)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gPUQD-0006pU-4u
	for grub-devel@gnu.org; Wed, 21 Nov 2018 10:28:09 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57662 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1042109AbeKUPU7 (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 21 Nov 2018 16:20:59 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 21 Nov 2018 16:20:56 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] .gitignore: Add po/*.insert-header and factor out
	po/.gitignore
Message-ID: <20181121152056.7ce5iblg6aooezrz@tomti.i.net-space.pl>
References: <87muq3yyn1.fsf@passepartout.tim-landscheidt.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87muq3yyn1.fsf@passepartout.tim-landscheidt.de>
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
X-List-Received-Date: Wed, 21 Nov 2018 15:28:14 -0000

On Wed, Nov 21, 2018 at 01:50:59AM +0000, Tim Landscheidt wrote:
> Signed-off-by: Tim Landscheidt <tim@tim-landscheidt.de>

Why this patch is needed? Please add a few words about that to the
commit message.

Daniel

