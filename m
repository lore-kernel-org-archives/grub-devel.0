Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gMy81-0002NT-3Y
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 11:34:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46046)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gMy7z-0002NF-49
	for grub-devel@gnu.org; Wed, 14 Nov 2018 11:34:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gMy7v-0000Vd-TY
	for grub-devel@gnu.org; Wed, 14 Nov 2018 11:34:55 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:40254)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gMy7u-0000PI-Ir
	for grub-devel@gnu.org; Wed, 14 Nov 2018 11:34:51 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45232 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1875156AbeKNQed (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 14 Nov 2018 17:34:33 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 14 Nov 2018 17:34:30 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Matthew Daley <mattd@bugfuzz.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] mkimage: pad DTBs to target-specific pointer size
Message-ID: <20181114163430.qeiprhumbfeggjqd@tomti.i.net-space.pl>
References: <20181106224408.13163-1-mattd@bugfuzz.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181106224408.13163-1-mattd@bugfuzz.com>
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
X-List-Received-Date: Wed, 14 Nov 2018 16:34:55 -0000

On Wed, Nov 07, 2018 at 11:44:08AM +1300, Matthew Daley wrote:
> Device tree (DTB) lengths are being padded to a multiple of 4 bytes
> rather than the target-specific pointer size. This causes objects
> following OBJ_TYPE_DTB objects to be incorrectly parsed during GRUB
> execution on arm64.
>
> Fix by using ALIGN_ADDR, not ALIGN_UP.
>
> Signed-by-off: Matthew Daley <mattd@bugfuzz.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

