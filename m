Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XWKhM-0000iX-7j
	for mharc-grub-devel@gnu.org; Tue, 23 Sep 2014 03:39:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33878)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jack@suse.cz>) id 1XWKhE-0000hB-8M
	for grub-devel@gnu.org; Tue, 23 Sep 2014 03:39:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jack@suse.cz>) id 1XWKh8-0005CX-6T
	for grub-devel@gnu.org; Tue, 23 Sep 2014 03:39:36 -0400
Received: from cantor2.suse.de ([195.135.220.15]:37535 helo=mx2.suse.de)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <jack@suse.cz>)
	id 1XWKh7-00059p-Vr
	for grub-devel@gnu.org; Tue, 23 Sep 2014 03:39:30 -0400
Received: from relay1.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx2.suse.de (Postfix) with ESMTP id 3C10FABE3
	for <grub-devel@gnu.org>; Tue, 23 Sep 2014 07:39:23 +0000 (UTC)
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 74C5781F97; Tue, 23 Sep 2014 09:39:21 +0200 (CEST)
Date: Tue, 23 Sep 2014 09:39:21 +0200
From: Jan Kara <jack@suse.cz>
To: grub-devel@gnu.org
Subject: Re: [PATCH 0/4] Support for XFS v5 superblock
Message-ID: <20140923073921.GA2668@quack.suse.cz>
References: <1405351291-24767-1-git-send-email-jack@suse.cz>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1405351291-24767-1-git-send-email-jack@suse.cz>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
X-Received-From: 195.135.220.15
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 23 Sep 2014 07:39:42 -0000

On Mon 14-07-14 17:21:27, Jan Kara wrote:
> 
>   Hello,
> 
>   XFS has recently added some on disk format changes which break booting
> from XFS partition using grub (grub is unable to read the filesystem).
> This patch set implements support for the new XFS on disk format.
  Guys, could you please have a look at the patches? Or should I just
resend? Without these changes XFS & grub don't work together and people are
already starting to use the new ondisk format...

								Honza
-- 
Jan Kara <jack@suse.cz>
SUSE Labs, CR

