Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f3oii-0007O9-Tm
	for mharc-grub-devel@gnu.org; Wed, 04 Apr 2018 16:09:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36770)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f3oig-0007Nf-Of
	for grub-devel@gnu.org; Wed, 04 Apr 2018 16:09:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f3oid-00011g-KU
	for grub-devel@gnu.org; Wed, 04 Apr 2018 16:09:22 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:53197)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1f3oid-0000wJ-80
	for grub-devel@gnu.org; Wed, 04 Apr 2018 16:09:19 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1834812AbeDDUJO (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 4 Apr 2018 22:09:14 +0200
Date: Wed, 4 Apr 2018 22:09:14 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: nvinson234@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: [GRUB PARTUUID PATCH V8 3/4] Add PARTUUID detection support to
	grub-probe
Message-ID: <20180404200914.GA1721@router-fw-old.local.net-space.pl>
References: <cover.1522249571.git.nvinson234@gmail.com>
	<baec4ea4571638abf570893b85d520b2730c3a01.1522249571.git.nvinson234@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <baec4ea4571638abf570893b85d520b2730c3a01.1522249571.git.nvinson234@gmail.com>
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
X-List-Received-Date: Wed, 04 Apr 2018 20:09:23 -0000

On Wed, Mar 28, 2018 at 08:32:53AM -0700, Nicholas Vinson wrote:
> Add PARTUUID detection support grub-probe for MBR and GPT partition
> schemes.
>
> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

