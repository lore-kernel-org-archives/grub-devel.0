Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YsRAB-0002fv-1S
	for mharc-grub-devel@gnu.org; Wed, 13 May 2015 03:33:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47474)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jack@suse.cz>) id 1YsRA5-0002bR-OF
	for grub-devel@gnu.org; Wed, 13 May 2015 03:33:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jack@suse.cz>) id 1YsRA2-0006yK-9P
	for grub-devel@gnu.org; Wed, 13 May 2015 03:33:01 -0400
Received: from cantor2.suse.de ([195.135.220.15]:56748 helo=mx2.suse.de)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <jack@suse.cz>)
	id 1YsRA2-0006y6-2D
	for grub-devel@gnu.org; Wed, 13 May 2015 03:32:58 -0400
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx2.suse.de (Postfix) with ESMTP id 0582CAAC7;
	Wed, 13 May 2015 07:32:57 +0000 (UTC)
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 843798281F; Wed, 13 May 2015 09:32:53 +0200 (CEST)
From: Jan Kara <jack@suse.cz>
To: grub-devel@gnu.org
Subject: [PATCH 0/2 v2] Support for XFS v5 filesystem
Date: Wed, 13 May 2015 09:32:46 +0200
Message-Id: <1431502368-29422-1-git-send-email-jack@suse.cz>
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
X-List-Received-Date: Wed, 13 May 2015 07:33:05 -0000


  Hi,

  here is second version of patches to add support for v5 XFS
filesystems into grub. Since previous version, I have rebased patches on
top of current grub git tree (some patches were already merged so I've
dropped them) and implemented Andrei's comments.

								Honza

