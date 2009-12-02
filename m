Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NFvmw-00022H-D9
	for mharc-grub-devel@gnu.org; Wed, 02 Dec 2009 15:27:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NFvms-0001yR-MV
	for grub-devel@gnu.org; Wed, 02 Dec 2009 15:26:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NFvmm-0001qp-9e
	for grub-devel@gnu.org; Wed, 02 Dec 2009 15:26:56 -0500
Received: from [199.232.76.173] (port=59406 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NFvmm-0001qX-3C
	for grub-devel@gnu.org; Wed, 02 Dec 2009 15:26:52 -0500
Received: from mta2.srv.hcvlny.cv.net ([167.206.4.197]:35208)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjns1989@gmail.com>) id 1NFvml-0000gY-Ba
	for grub-devel@gnu.org; Wed, 02 Dec 2009 15:26:51 -0500
Received: from turki.gavron.org
	(ool-45704694.dyn.optonline.net [69.112.70.148]) by
	mta2.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0KU1001BLKSNGR90@mta2.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Wed, 02 Dec 2009 15:26:50 -0500 (EST)
Received: from gavron by turki.gavron.org with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1NFvmg-0005Zl-8f	for grub-devel@gnu.org;
	Wed, 02 Dec 2009 15:26:46 -0500
Date: Wed, 02 Dec 2009 15:26:46 -0500
From: Chris Jones <cjns1989@gmail.com>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20091202202646.GD23641@turki.gavron.org>
MIME-version: 1.0
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7BIT
Content-disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: USB device not seen by grub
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
X-List-Received-Date: Wed, 02 Dec 2009 20:26:59 -0000

I am trying to have grub boot off a partition on a USB stick.

I issued the following command from the grub command line:

% insmod uhci

grub was hung and I had to do a hard reset.

Is this to be expected, considering that this is a fairly old system and
the BIOS knows nothing about USB devices.

Thanks,

CJ


