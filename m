Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p0kqm-0002oY-1H
	for mharc-grub-devel@gnu.org; Thu, 01 Dec 2022 09:47:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p0kqi-0002nu-0A
 for grub-devel@gnu.org; Thu, 01 Dec 2022 09:47:41 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p0kqg-0005Wj-G2
 for grub-devel@gnu.org; Thu, 01 Dec 2022 09:47:39 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48616 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2164365AbiLAOrd (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 1 Dec 2022 15:47:33 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 1 Dec 2022 15:47:30 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>,
 Diego Domingos <diegodo@linux.vnet.ibm.com>, dja@axtens.net,
 sudhakar@linux.ibm.com
Subject: Re: [PATCH 0/6] Dynamic allocation of memory regions and IBM vTPM v2
Message-ID: <20221201144730.he6t5piqqnnv5v6j@tomti.i.net-space.pl>
References: <20220811174104.1148447-1-diegodo@linux.vnet.ibm.com>
 <20221124175624.kicbqsuesqqjxvjd@tomti.i.net-space.pl>
 <71a82a45-7caa-3149-89a7-7fe11cd01540@linux.ibm.com>
 <663beab6-860e-1afb-5529-91c217c37c94@linux.ibm.com>
 <2ae2e7d7-b86b-4221-3328-3ce0fc4c0893@linux.ibm.com>
 <20221130231947.44624ef5@crass-HP-ZBook-15-G2>
 <90d31915-4714-9707-6051-31c18c3fe6d7@linux.ibm.com>
 <20221201140232.rggn7tryblu3yohd@tomti.i.net-space.pl>
 <2238198b-04de-942f-f814-ff007cc2fde6@linux.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2238198b-04de-942f-f814-ff007cc2fde6@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 01 Dec 2022 14:47:41 -0000

On Thu, Dec 01, 2022 at 09:22:42AM -0500, Stefan Berger wrote:
> On 12/1/22 09:02, Daniel Kiper wrote:

[...]

> > ./configure --target=i386 --with-platform=ieee1275 ...
>
> I had to adjust the created symlist.h like this to make it compile at least:
>
> //#include <../include/grub/machine/pxe.h>
> //#include <../include/grub/machine/int.h>

Hmmm... Strange... It builds for me without any issues. I use latest
Debian testing, gcc version 12.2.0 (Debian 12.2.0-9). It builds with
gcc version 6.3.0 20170516 (Debian 6.3.0-18+deb9u1) too. What compiler
do you use?

> When trying to install this on my i386 VM I get this here:
>
> sudo grub-install /dev/vda --target=i386-ieee1275
> Installing for i386-ieee1275 platform.
> grub-install: warning: cannot open directory `/usr/local/share/locale': No such file or directory.
> grub-install: warning: unknown device type vda1.
> grub-install: error: ofpathname: not found.
>
> Would this type of target produce a grub version that works on a VM
> that would otherwise work with i386-pc?

Nope...

> And is this still a supported target?

What do you mean by "supported"? It is build tested and, AIUI, all "make check"
tests pass. Though I am not sure anybody uses this kinda weird target. Well,
I think I knew but I forgot... :-)

Daniel

