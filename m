Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NcIW1-0003f4-3z
	for mharc-grub-devel@gnu.org; Tue, 02 Feb 2010 08:10:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NcIVz-0003e7-Ab
	for grub-devel@gnu.org; Tue, 02 Feb 2010 08:09:59 -0500
Received: from [140.186.70.92] (port=49299 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NcIVw-0003aJ-J8
	for grub-devel@gnu.org; Tue, 02 Feb 2010 08:09:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <samuel.thibault@labri.fr>) id 1NcIVa-0008HH-SW
	for grub-devel@gnu.org; Tue, 02 Feb 2010 08:09:35 -0500
Received: from mail3-relais-sop.national.inria.fr ([192.134.164.104]:26836)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <samuel.thibault@labri.fr>) id 1NcIVZ-0008H4-W6
	for grub-devel@gnu.org; Tue, 02 Feb 2010 08:09:34 -0500
X-IronPort-AV: E=Sophos;i="4.49,390,1262559600"; d="scan'208";a="42940898"
Received: from unknown (HELO const.ipv6) ([193.50.110.76])
	by mail3-relais-sop.national.inria.fr with ESMTP/TLS/AES256-SHA;
	02 Feb 2010 14:09:16 +0100
Received: from samy by const.ipv6 with local (Exim 4.71)
	(envelope-from <samuel.thibault@labri.fr>) id 1NcIVI-00079y-Hc
	for grub-devel@gnu.org; Tue, 02 Feb 2010 14:09:16 +0100
Date: Tue, 2 Feb 2010 14:09:16 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: grub-devel@gnu.org
Message-ID: <20100202130916.GH6401@const.bordeaux.inria.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.12-2006-07-14
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: beep support?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 02 Feb 2010 13:09:59 -0000

Hello,

Some blind people have asked me about beep support.  I think at some
point there was somebody working on a module to get sound support, but
there isn't such thing in the main grub2 source, only
case '\a': /* FIXME */ break;
...

This is a regression from grub legacy which permited to use the
^G character for blind people to know when the menu is ready for
keypresses.

Samuel


