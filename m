Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gzgKK-0003wM-96
	for mharc-grub-devel@gnu.org; Fri, 01 Mar 2019 06:27:40 -0500
Received: from eggs.gnu.org ([209.51.188.92]:34823)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gzgKJ-0003wG-49
	for grub-devel@gnu.org; Fri, 01 Mar 2019 06:27:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gzgKI-0000BK-BF
	for grub-devel@gnu.org; Fri, 01 Mar 2019 06:27:39 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:38550)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gzgKH-00005J-U4
	for grub-devel@gnu.org; Fri, 01 Mar 2019 06:27:38 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45658 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1897917AbfCAL1c (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 1 Mar 2019 12:27:32 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 1 Mar 2019 12:27:29 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: cjwatson@ubuntu.com,
	The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 1/1] osdep/freebsd: Fix partition calculation for EBR
	entries
Message-ID: <20190301112729.4lr3hi33f6fhmkhd@tomti.i.net-space.pl>
References: <20190226183946.zifu3bsnjsnruql5@riva.ucam.org>
	<20190226184014.ntj6u6wekiybecxc@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190226184014.ntj6u6wekiybecxc@riva.ucam.org>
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
X-List-Received-Date: Fri, 01 Mar 2019 11:27:39 -0000

On Tue, Feb 26, 2019 at 06:40:14PM +0000, James Clarke wrote:
> For EBR partitions, "start" is the relative starting sector of the EBR
> header itself, whereas "offset" is the relative starting byte of the
> partition's contents, excluding the EBR header and any padding. Thus we
> must use "offset", and divide by the sector size to convert to sectors.
>
> Signed-off-by: James Clarke <jrtc27@jrtc27.com>
> Reviewed-by: Colin Watson <cjwatson@ubuntu.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

