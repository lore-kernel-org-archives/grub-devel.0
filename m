Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MYNx2-0002cl-L8
	for mharc-grub-devel@gnu.org; Tue, 04 Aug 2009 13:37:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MYNx1-0002bg-6K
	for grub-devel@gnu.org; Tue, 04 Aug 2009 13:37:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MYNww-0002Xl-EM
	for grub-devel@gnu.org; Tue, 04 Aug 2009 13:37:26 -0400
Received: from [199.232.76.173] (port=40142 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MYNww-0002Xd-1J
	for grub-devel@gnu.org; Tue, 04 Aug 2009 13:37:22 -0400
Received: from smtp2.cogeco.ca ([216.221.81.29]:20815 helo=fipsb02.cogeco.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <belfrancis2001@yahoo.ca>) id 1MYNwv-00042f-Ko
	for grub-devel@gnu.org; Tue, 04 Aug 2009 13:37:21 -0400
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AiABAB4PeEpDwSPD/2dsb2JhbAAIxAQKkRqEGAWBSoYc
X-IronPort-AV: E=Sophos;i="4.43,322,1246852800"; d="scan'208";a="10842076"
Received: from d67-193-35-195.home3.cgocable.net (HELO [192.168.1.208])
	([67.193.35.195])
	by fipsb02.cogeco.net with ESMTP; 04 Aug 2009 13:37:20 -0400
From: Francis Shim <belfrancis2001@yahoo.ca>
To: grub-devel@gnu.org
Content-Type: text/plain
Date: Tue, 04 Aug 2009 13:37:19 -0400
Message-Id: <1249407439.9327.38.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 (2.24.5-2.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: VBE info request bit per Multiboot Specification 1
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 04 Aug 2009 17:37:27 -0000

Hi,

In the Multiboot specifications (version 1), there is a flag that the OS
Image can set to request that the boot loader provide VBE information to
the OS kernel upon boot up via the Multiboot Information structure.
Legacy GRUB (GRUB1) deos not support this feature without a patch that
is circulating around in OS development websites; however, I was
wondering if GRUB2 has the feature fully supported in its most
up-to-date SVN version.  I tried using GRUB2 version 1.96 using Fedora's
rpm; however, when I use "multiboot" as the kernel type, GRUB2 complains
that the feature is not supported.

What is the current direction that GRUB2 is taking with regards to VBE
support and how will it tie in with your graphical boot initiative?
Will Multiboot Specification version 2 be supported and will it have
enhanced VBE or video information support?

Thanks in advance for any responses.

Peace,
Frank




