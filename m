Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iZwsz-0005lG-8i
	for mharc-grub-devel@gnu.org; Wed, 27 Nov 2019 07:57:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:59009)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dave@twin.jikos.cz>) id 1iZwsu-0005jH-Pr
 for grub-devel@gnu.org; Wed, 27 Nov 2019 07:57:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dave@twin.jikos.cz>) id 1iZwsn-0008Ks-UK
 for grub-devel@gnu.org; Wed, 27 Nov 2019 07:57:28 -0500
Received: from twin.jikos.cz ([91.219.245.39]:58611)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <dave@twin.jikos.cz>) id 1iZwsm-0008FF-1G
 for grub-devel@gnu.org; Wed, 27 Nov 2019 07:57:25 -0500
Received: from twin.jikos.cz (dave@[127.0.0.1])
 by twin.jikos.cz (8.13.6/8.13.6) with ESMTP id xARCuuwb009544
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
 Wed, 27 Nov 2019 13:56:57 +0100
Received: (from dave@localhost)
 by twin.jikos.cz (8.13.6/8.13.6/Submit) id xARCuuBl009543;
 Wed, 27 Nov 2019 13:56:56 +0100
Date: Wed, 27 Nov 2019 13:56:56 +0100
From: David Sterba <dave@jikos.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: David Sterba <dave@jikos.cz>
Subject: Re: [PATCH 1/1] btrfs: add support for new raid1c34 profiles
Message-ID: <20191127125656.GD9344@twin.jikos.cz>
Reply-To: dave@jikos.cz
References: <cover.1572879417.git.dsterba@suse.com>
 <b69361bef0534a348a498ea51d655b02fcf4a550.1572879417.git.dsterba@suse.com>
 <20191105121841.hikaxyfj3dh46rvm@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191105121841.hikaxyfj3dh46rvm@tomti.i.net-space.pl>
User-Agent: Mutt/1.5.23.1-rc1 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x [fuzzy]
X-Received-From: 91.219.245.39
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 27 Nov 2019 12:57:35 -0000

On Tue, Nov 05, 2019 at 01:18:41PM +0100, Daniel Kiper wrote:
> On Mon, Nov 04, 2019 at 05:23:22PM +0100, David Sterba wrote:
> > There are new 3- and 4-copy variants of RAID1, estimated to be merged to
> > kernel 5.5. Add the two new profiles to the list of recognized ones. As
> > this builds on the same code as RAID1, only the redundancy level needs
> > to be adjusted, the rest is done by the existing code.
> >
> > Signed-off-by: David Sterba <dsterba@suse.com>
> 
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> but I will apply it
> if patches are in Linux kernel 5.5 (or later). So, please drop me a line
> when it happens.

FYI, the kernel code has been merged, first milestone will be 5.5-rc1
in a week o so.

