Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aTcYt-0001UZ-Tq
	for mharc-grub-devel@gnu.org; Wed, 10 Feb 2016 16:44:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52773)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jbacik@devbig041.ash4.facebook.com>)
	id 1aTcYr-0001Tc-Ks
	for grub-devel@gnu.org; Wed, 10 Feb 2016 16:44:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jbacik@devbig041.ash4.facebook.com>)
	id 1aTcYn-000413-Ky
	for grub-devel@gnu.org; Wed, 10 Feb 2016 16:44:33 -0500
Received: from 66-220-144-178.intmgw.facebook.com ([66.220.144.178]:27452
	helo=mx-out.facebook.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jbacik@devbig041.ash4.facebook.com>)
	id 1aTcYn-00040n-EF
	for grub-devel@gnu.org; Wed, 10 Feb 2016 16:44:29 -0500
Received: from facebook.com (2401:db00:2040:5012:face:0:9:0)
	by mx-out.facebook.com (10.102.107.97) with ESMTP
	id 0c841a0cd03c11e5a1350002c99331b0-2cfc270 for <grub-devel@gnu.org>;
	Wed, 10 Feb 2016 13:20:03 -0800
Received: by devbig041.ash4.facebook.com (Postfix, from userid 8730)
	id 282A445406DC; Wed, 10 Feb 2016 13:21:10 -0800 (PST)
From: Josef Bacik <jbacik@fb.com>
To: grub-devel@gnu.org,
	kernel-team@fb.com
Subject: [PATCH 00/14] Facebook's netbooting patches
Date: Wed, 10 Feb 2016 13:20:54 -0800
Message-Id: <1455139268-3241273-1-git-send-email-jbacik@fb.com>
X-Mailer: git-send-email 1.8.1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 66.220.144.178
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
X-List-Received-Date: Wed, 10 Feb 2016 21:44:34 -0000

I've recently fixed up a bunch of new issues and rebased onto todays master so I
figured I'd send our current backlog.  So first the new patches that you guys
haven't seen yet

[PATCH 10/14] dns: poll card between each dns request
[PATCH 11/14] dns: reset data->naddresses for every packet we receive
[PATCH 12/14] icmp6: use default interface as the route interface
[PATCH 13/14] bootp: don't add multiple interfaces for the same
[PATCH 14/14] net: add interfaces when we open a card

Basically DNS would not wait long enough for AAAA records to come back and would
corrupt memory if it got multiple records in different packets.  I've also made
it so we try to prefer our dhcp interface when possible and to make sure we're
not adding duplicate interfaces if we run net_bootp/6 multiple times.

The rest of the patches have already been posted before and have been updated to
reflect the reviews that where given.

The first 3 patches

[PATCH 01/14] Added net_bootp6 command
[PATCH 02/14] UEFI IPv6 PXE support
[PATCH 03/14] Use UEFI MAC device as default configured by net_bootp6

Are not mine, they are Michael Chang's and I've kept the authorship and
everything set properly to reflect that.

With these patches we've been provisioning tens of thousands of boxes in ipv4
only, mixed ipv4/ipv6, and ipv6 only environments with very small failure rates
(around 2%).  They are solid and being used in production on a wide variety of
hardware, both EFI and legacy BIOS.  If you like you can pull them from my
github

https://github.com/josefbacik/grub2.git

Any comments or review would be greatly appreciated.  We are keen to get these
patches upstream so we can start doing continual testing with the grub2 master
branch.  Thanks,

Josef

