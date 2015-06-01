Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YzOpw-0007eN-Sx
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2015 08:29:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36098)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jack@suse.cz>) id 1YzOpr-0007U9-LI
	for grub-devel@gnu.org; Mon, 01 Jun 2015 08:28:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jack@suse.cz>) id 1YzOpn-0001CB-Io
	for grub-devel@gnu.org; Mon, 01 Jun 2015 08:28:55 -0400
Received: from cantor2.suse.de ([195.135.220.15]:49408 helo=mx2.suse.de)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <jack@suse.cz>)
	id 1YzOpn-0001Bt-DV
	for grub-devel@gnu.org; Mon, 01 Jun 2015 08:28:51 -0400
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay1.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx2.suse.de (Postfix) with ESMTP id CBF07AAF2;
	Mon,  1 Jun 2015 12:28:50 +0000 (UTC)
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 3DD898281E; Mon,  1 Jun 2015 14:28:50 +0200 (CEST)
From: Jan Kara <jack@suse.cz>
To: grub-devel@gnu.org
Subject: [PATCH 0/2 v3] Support for XFS v5 filesystem
Date: Mon,  1 Jun 2015 14:28:44 +0200
Message-Id: <1433161726-9587-1-git-send-email-jack@suse.cz>
X-Mailer: git-send-email 2.1.4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
X-Received-From: 195.135.220.15
Cc: Andrei Borzenkov <arvidjaar@gmail.com>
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
X-List-Received-Date: Mon, 01 Jun 2015 12:28:56 -0000


  Hi,

  this is the third version of patches to add support for v5 XFS
filesystems into grub. Since previous version I have implemented
Andrei's comments - most notably we now check much more strictly whether
we understand all the feature bits in the superblock.

								Honza

