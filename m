Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dxwZD-0007tI-8Y
	for mharc-grub-devel@gnu.org; Fri, 29 Sep 2017 10:47:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46082)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1dxwZB-0007sL-CA
	for grub-devel@gnu.org; Fri, 29 Sep 2017 10:47:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1dxwZ8-0005kQ-AI
	for grub-devel@gnu.org; Fri, 29 Sep 2017 10:47:01 -0400
Received: from mx2.suse.de ([195.135.220.15]:38633 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <jgross@suse.com>) id 1dxwZ8-0005j9-3L
	for grub-devel@gnu.org; Fri, 29 Sep 2017 10:46:58 -0400
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id 0378BACF9;
	Fri, 29 Sep 2017 14:46:55 +0000 (UTC)
To: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel <xen-devel@lists.xenproject.org>,
	Daniel Kiper <daniel.kiper@oracle.com>
From: Juergen Gross <jgross@suse.com>
Subject: Xen PVH support in grub2
Message-ID: <11dda1ae-5b70-41fe-a592-39750a74e5d7@suse.com>
Date: Fri, 29 Sep 2017 16:46:53 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 195.135.220.15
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
X-List-Received-Date: Fri, 29 Sep 2017 14:47:02 -0000

I'm thinking about to add support for Xen PVH guests to grub2.

Basically I see two options how to do it:

a) add PVH support to current grub.xen (both, 32- and 64-bit), in
   order to use the same grub binary for either pv-domains or
   pvh-domains
b) create a new variant grub.xenpvh capable only to boot pvh-domains

Are there any preferences which way to go?


Juergen

