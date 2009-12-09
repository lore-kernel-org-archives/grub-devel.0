Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NILvv-0007NQ-Fl
	for mharc-grub-devel@gnu.org; Wed, 09 Dec 2009 07:46:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NILvt-0007Mo-L5
	for grub-devel@gnu.org; Wed, 09 Dec 2009 07:46:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NILvp-0007Lj-3g
	for grub-devel@gnu.org; Wed, 09 Dec 2009 07:46:17 -0500
Received: from [199.232.76.173] (port=60875 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NILvo-0007LV-SV
	for grub-devel@gnu.org; Wed, 09 Dec 2009 07:46:12 -0500
Received: from mailout02.t-online.de ([194.25.134.17]:46701)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1NILvo-0004zu-FY
	for grub-devel@gnu.org; Wed, 09 Dec 2009 07:46:12 -0500
Received: from fwd04.aul.t-online.de by mailout02.t-online.de with smtp 
	id 1NILvm-0005nk-00; Wed, 09 Dec 2009 13:46:10 +0100
Received: from localhost
	(rSe3-EZ1whJtbIT5qqtvqk3+gAIcGvvk5lMayzjUrC2I5pdPieQVR+zRYLp4eWfZyT@[172.20.101.250])
	by fwd04.aul.t-online.de
	with esmtp id 1NILvO-1xiLAG0; Wed, 9 Dec 2009 13:45:46 +0100
MIME-Version: 1.0
Received: from 194.45.13.131:59953 by cmpweb31.aul.t-online.de with HTTP/1.1
	(Kommunikationscenter V9-3-0-7 on API V3-6-0-6)
In-Reply-To: <4116f8730912090308r10531d96o62518575120dbcd8@mail.gmail.com>
References: <4116f8730912090308r10531d96o62518575120dbcd8@mail.gmail.com>
Date: Wed, 09 Dec 2009 13:45:46 +0100
To: "The development of GNU GRUB" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-3-0-7
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1NILvO-1xiLAG0@fwd04.aul.t-online.de>
X-ID: rSe3-EZ1whJtbIT5qqtvqk3+gAIcGvvk5lMayzjUrC2I5pdPieQVR+zRYLp4eWfZyT@t-dialin.net
X-TOI-MSGID: 40d20533-617f-4b87-9c2b-8e8a4c26ca4e
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Easy grub2 installation for non Linux (Windows) systems?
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
X-List-Received-Date: Wed, 09 Dec 2009 12:46:17 -0000

Nando wrote:
> For non Linux users, it is possible to load the grub2 package and
> modules on an ntfs filesystem? ...
> 

Yes, GRUB 1.97 builds and runs out-of-the-box on Cygwin.
(Note: requires previous binutils-20080624-2 due to a regression in ld
from binutils-2.19.51-1)

1.96 is available as a Cygwin package, 1.97 will be provided when
binutils regression is fixed.

-- 
Regards,
Christian Franke





