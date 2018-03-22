Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eyzve-0002Ev-1P
	for mharc-grub-devel@gnu.org; Thu, 22 Mar 2018 09:06:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35340)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eyzvc-0002EK-0k
	for grub-devel@gnu.org; Thu, 22 Mar 2018 09:06:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eyzvX-0002UR-U5
	for grub-devel@gnu.org; Thu, 22 Mar 2018 09:06:47 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:56083)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1eyzvX-0002Th-IL
	for grub-devel@gnu.org; Thu, 22 Mar 2018 09:06:43 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1833246AbeCVNGj (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 22 Mar 2018 14:06:39 +0100
Date: Thu, 22 Mar 2018 14:06:39 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: nvinson234@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: [GRUB PARTUUID PATCH V6 2/4] Update grub_gpt_partentry
Message-ID: <20180322130639.GC7226@router-fw-old.local.net-space.pl>
References: <cover.1521398887.git.nvinson234@gmail.com>
	<8bf18a31f2dc5b745573e925a70ffde8956f6fb0.1521398887.git.nvinson234@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8bf18a31f2dc5b745573e925a70ffde8956f6fb0.1521398887.git.nvinson234@gmail.com>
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
X-List-Received-Date: Thu, 22 Mar 2018 13:06:49 -0000

On Sun, Mar 18, 2018 at 12:06:01PM -0700, Nicholas Vinson wrote:
> Rename grub_gpt_part_type to grub_gpt_part_guid and update
> grub_gpt_partentry to use this type for both the partition type GUID
> string and the partition GUID string entries.  This change ensures that
> the two GUID fields are handled more consistently and helps to simplify
> the changes needed to add Linux partition GUID support.
>
> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

