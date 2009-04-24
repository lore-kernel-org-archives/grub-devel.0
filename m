Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lx8zZ-00031L-Il
	for mharc-grub-devel@gnu.org; Thu, 23 Apr 2009 20:10:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lx8zX-000316-Lq
	for grub-devel@gnu.org; Thu, 23 Apr 2009 20:10:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lx8zV-0002zV-QI
	for grub-devel@gnu.org; Thu, 23 Apr 2009 20:10:06 -0400
Received: from [199.232.76.173] (port=35281 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lx8zV-0002zS-M8
	for grub-devel@gnu.org; Thu, 23 Apr 2009 20:10:05 -0400
Received: from ironport-smtp01.maxnet.net.nz ([123.100.71.100]:38333)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <daniel@centurion.net.nz>) id 1Lx8zV-000610-4j
	for grub-devel@gnu.org; Thu, 23 Apr 2009 20:10:05 -0400
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: ApoEAMuf8EnAqAK+/2dsb2JhbADQMIN0BQ
X-IronPort-AV: E=Sophos;i="4.40,237,1238932800"; d="scan'208";a="118861258"
Received: from smtp01.maxnet.net.nz ([123.100.71.110])
	by ironport-smtp01.maxnet.net.nz with ESMTP; 24 Apr 2009 12:09:56 +1200
Received: from [192.168.2.190] (121-73-135-210.cable.telstraclear.net
	[121.73.135.210])
	by smtp01.maxnet.net.nz (Postfix) with ESMTPA id 8176CA3B79
	for <grub-devel@gnu.org>; Fri, 24 Apr 2009 12:09:55 +1200 (NZST)
From: Daniel Reurich <daniel@centurion.net.nz>
To: grub-devel@gnu.org
Content-Type: text/plain
Organization: Centurion Computer Technology (2005) Ltd
Date: Fri, 24 Apr 2009 12:09:51 +1200
Message-Id: <1240531791.4507.236.camel@ezra>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: grub-mkconfig for combined serial and console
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
X-List-Received-Date: Fri, 24 Apr 2009 00:10:08 -0000

Hi

I'd like to be able to define terminal --timeout=5 serial console in a
way that grub-mkconfig will automatically set that when updating the
grub.cfg file.

Is there an easy way to do this (and disable the use of gfxterm).

Thanks,
-- 
Daniel Reurich

Centurion Computer Technology (2005) Ltd
Ph 021 797 722



