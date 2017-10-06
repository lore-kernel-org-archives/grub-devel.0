Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e0Tuj-000289-Ib
	for mharc-grub-devel@gnu.org; Fri, 06 Oct 2017 10:47:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59727)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1e0Tuh-00026s-6i
	for grub-devel@gnu.org; Fri, 06 Oct 2017 10:47:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1e0Tue-0000WT-2d
	for grub-devel@gnu.org; Fri, 06 Oct 2017 10:47:43 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:33410)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1e0Tud-0000Tk-MR
	for grub-devel@gnu.org; Fri, 06 Oct 2017 10:47:40 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1809865AbdJFOrf (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 6 Oct 2017 16:47:35 +0200
Date: Fri, 6 Oct 2017 16:47:35 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: phcoder@gmail.com, daniel.kiper@oracle.com,
	eric.snowberg@oracle.com
Subject: Re: [PATCH] parser: Remove escape from the state transitions
Message-ID: <20171006144735.GB2075@router-fw-old.local.net-space.pl>
References: <1496182072-146693-1-git-send-email-eric.snowberg@oracle.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1496182072-146693-1-git-send-email-eric.snowberg@oracle.com>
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
X-List-Received-Date: Fri, 06 Oct 2017 14:47:44 -0000

On Tue, May 30, 2017 at 04:07:52PM -0600, Eric Snowberg wrote:
> Remove GRUB_PARSER_STATE_ESC with state GRUB_PARSER_STATE_TEXT from
> the list of not allowed characters.

Once again, NACK for this patch. I explained why earlier but...

> This fixes a problem where a properly escaped comma is in the disk path.
>
> For example: /pci@306/pci@1/LSI,mrsas@0/disk@0:a
>
> During grub install, the search.fs_uuid is correctly stored in the
> core.img.
>
> As seen here:
>
>  001e380: 7365 6172 6368 2e66 735f 7575 6964 2039  search.fs_uuid 9
>  001e390: 6462 6137 6333 362d 6431 6432 2d34 6163  dba7c36-d1d2-4ac
>  001e3a0: 642d 6135 3037 2d30 3634 6132 3462 3538  d-a507-064a24b58
>  001e3b0: 3666 3420 726f 6f74 2069 6565 6531 3237  6f4 root ieee127
>  001e3c0: 352f 2f70 6369 4033 3036 2f70 6369 4031  5//pci@306/pci@1
>  001e3d0: 2f4c 5349 5c2c 6d72 7361 7340 302f 6469  /LSI\,mrsas@0/di
>  001e3e0: 736b 4030 3a61 200a 7365 7420 7072 6566  sk@0:a .set pref
>  001e3f0: 6978 3d28 2472 6f6f 7429 272f 6772 7562  ix=($root)'/grub
>  001e400: 3227 0a00 0000 0000 0000 0003 0000 0010  2'..............
>  001e410: 2f67 7275 6232 0000                      /grub2..
>
> Before this change the following args would be sent to
> grub_cmd_do_search:
>
> key: 9dba7c36-d1d2-4acd-a507-064a24b586f4
> var: root
> hint: ieee1275//pci@306/pci@1/LSI,mrsas@0/disk@0:a

...because hint should be quoted in core.img using double quotes or even single quotes...
Or every control char should be escaped. Normal shell rules apply here.

Daniel

