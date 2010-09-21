Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oy4Ze-0003fQ-RI
	for mharc-grub-devel@gnu.org; Tue, 21 Sep 2010 11:16:02 -0400
Received: from [140.186.70.92] (port=55263 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oy4ZY-0003ex-Fy
	for grub-devel@gnu.org; Tue, 21 Sep 2010 11:16:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oy4ZT-0004jh-EL
	for grub-devel@gnu.org; Tue, 21 Sep 2010 11:15:56 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:48607)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oy4ZT-0004j8-A0
	for grub-devel@gnu.org; Tue, 21 Sep 2010 11:15:51 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oy4ZO-00010J-Kb
	for grub-devel@gnu.org; Tue, 21 Sep 2010 15:15:46 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Oy4ZN-0006PS-00; Tue, 21 Sep 2010 16:15:45 +0100
Date: Tue, 21 Sep 2010 16:15:45 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100921151545.GO21862@riva.ucam.org>
References: <AANLkTinSRiV-4Jz34-S-jwLr6yPheo=Q==mOTLFz5eZF@mail.gmail.com>
	<4C98854C.6030002@zetam.org>
	<AANLkTinTYFrij1QiE95EXE+DT7AB7DUWeXdzvKeHGc3-@mail.gmail.com>
	<20100921133835.GN21862@riva.ucam.org>
	<AANLkTi=kRt6QYZPEL1wh3NxAmYv6O5xzXyiUR5O2atNY@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTi=kRt6QYZPEL1wh3NxAmYv6O5xzXyiUR5O2atNY@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub2 bzr mainline make error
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
X-List-Received-Date: Tue, 21 Sep 2010 15:16:01 -0000

On Tue, Sep 21, 2010 at 08:11:08PM +0530, KESHAV P.R. wrote:
> On Tue, Sep 21, 2010 at 19:08, Colin Watson <cjwatson@ubuntu.com> wrote:
> > All fixed, and I've tested an out-of-tree build of x86-64_efi now.
> > Please try revision 2839.
> 
> Again the build (rev 2839) fails, but this time not due to gnulib

Keshav tested a patch on IRC, which I've committed as r2840.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

