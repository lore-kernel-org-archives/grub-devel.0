Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h9ooy-0004Iz-BK
	for mharc-grub-devel@gnu.org; Fri, 29 Mar 2019 06:33:12 -0400
Received: from eggs.gnu.org ([209.51.188.92]:40008)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h9oov-0004HN-PO
	for grub-devel@gnu.org; Fri, 29 Mar 2019 06:33:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h9oov-0005HB-0x
	for grub-devel@gnu.org; Fri, 29 Mar 2019 06:33:09 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:36547)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h9oou-0005FA-JZ
	for grub-devel@gnu.org; Fri, 29 Mar 2019 06:33:08 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37454 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1901382AbfC2KdD (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 29 Mar 2019 11:33:03 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 29 Mar 2019 11:32:59 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] efidisk: write to null pointer ldp
Message-ID: <20190329103259.bbtqd7hyrlcct4my@tomti.i.net-space.pl>
References: <1553805151-31636-1-git-send-email-eric.snowberg@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1553805151-31636-1-git-send-email-eric.snowberg@oracle.com>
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
X-List-Received-Date: Fri, 29 Mar 2019 10:33:10 -0000

On Thu, Mar 28, 2019 at 02:32:31PM -0600, Eric Snowberg wrote:
> Function grub_efi_find_last_device_path may return constant NULL when
> called from find_parent_device.
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

