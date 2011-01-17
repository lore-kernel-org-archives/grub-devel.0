Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PfCwn-0001vj-BN
	for mharc-grub-devel@gnu.org; Tue, 18 Jan 2011 09:54:13 -0500
Received: from [140.186.70.92] (port=47323 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PeqGV-0005oA-8y
	for grub-devel@gnu.org; Mon, 17 Jan 2011 09:41:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <miguel@miguel.cc>) id 1PeqGR-0001pX-G0
	for grub-devel@gnu.org; Mon, 17 Jan 2011 09:41:03 -0500
Received: from mail-px0-f169.google.com ([209.85.212.169]:59105)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <miguel@miguel.cc>) id 1PeqGR-0001pE-BM
	for grub-devel@gnu.org; Mon, 17 Jan 2011 09:40:59 -0500
Received: by pxi12 with SMTP id 12so1113904pxi.0
	for <grub-devel@gnu.org>; Mon, 17 Jan 2011 06:40:57 -0800 (PST)
MIME-Version: 1.0
Received: by 10.142.11.13 with SMTP id 13mr3716317wfk.203.1295275257219; Mon,
	17 Jan 2011 06:40:57 -0800 (PST)
Received: by 10.143.166.8 with HTTP; Mon, 17 Jan 2011 06:40:57 -0800 (PST)
Date: Mon, 17 Jan 2011 10:10:57 -0430
Message-ID: <AANLkTikJOZkGDSpVy79FyM+RCHoi0didfYBCm75tZTy_@mail.gmail.com>
From: Miguel Landaeta <miguel@miguel.cc>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Mailman-Approved-At: Tue, 18 Jan 2011 09:54:11 -0500
Subject: LUKS support in grub2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 17 Jan 2011 14:41:04 -0000

Hi,

Is there any plan to add support for LUKS to grub2 in order to boot
from a full encrypted disk?

I ask because in 2009 I found a patch from Michael Gorven
(actually I even found a HOWTO[1] describing that feature)
for grub2 1.97 with that feature already implemented but it was
never merged, so I was wondering what happened with that.

Cheers,

1. http://xercestech.com/full-system-encryption-for-linux.geek

-- 
Miguel Landaeta, miguel at miguel.cc
secure email with PGP 0x7D8967E9 available at http://keyserver.pgp.com/
"Faith means not wanting to know what is true." -- Nietzsche

