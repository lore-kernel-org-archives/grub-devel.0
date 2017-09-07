Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dq0OH-0001d0-88
	for mharc-grub-devel@gnu.org; Thu, 07 Sep 2017 13:14:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40326)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1dq0OB-0001cV-M2
	for grub-devel@gnu.org; Thu, 07 Sep 2017 13:14:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1dq0O7-0001uN-6C
	for grub-devel@gnu.org; Thu, 07 Sep 2017 13:14:51 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:22160)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <konrad.wilk@oracle.com>)
	id 1dq0O6-0001sN-TG
	for grub-devel@gnu.org; Thu, 07 Sep 2017 13:14:47 -0400
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v87HEhkC021614
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 7 Sep 2017 17:14:44 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id v87HEhRp027341
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 7 Sep 2017 17:14:43 GMT
Received: from abhmp0018.oracle.com (abhmp0018.oracle.com [141.146.116.24])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id v87HEfkf028993;
	Thu, 7 Sep 2017 17:14:42 GMT
Received: from localhost.localdomain (/209.6.200.48)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 07 Sep 2017 10:14:41 -0700
Date: Thu, 7 Sep 2017 13:14:34 -0400
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
To: grub-devel@gnu.org, phcoder@google.com
Subject: Commits in origin/master that haven't been posted on grub-devel?
Message-ID: <20170907171434.GA8197@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.8.3 (2017-05-23)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Thu, 07 Sep 2017 17:14:56 -0000

Hey,

As I was checking on 'origin/master' hoping to see two of my patches
checked in I noticed these:

commit 78d2b81bd1af0a3a84d0c23c9ff4af3caa2df23b (origin/master, origin/HEAD)
Author: Vladimir Serbinenko <phcoder@gmail.com>
Date:   Thu Sep 7 13:55:22 2017 +0200

    Fix compilation for x86_64-efi.

commit 1b18d6b0d34872ced6b3dbfc3e7957c80efbcb7a
Author: Vladimir Serbinenko <phcoder@gmail.com>
Date:   Tue Sep 5 23:13:55 2017 +0200

    Add a file missing in multiboot2 commit.

commit 95acd4cbdac495c088fc3401fa365455f7039151
Author: Vladimir Serbinenko <phcoder@google.com>
Date:   Wed Aug 30 20:46:14 2017 +0200

    gzio: fix unaligned access


Could you please start posting your patches on grub-devel as the
norm that happens on lkml, xen-devel, qemu-devel, libvirt-devel,
and probably most of the open source projects?

Thank you.

