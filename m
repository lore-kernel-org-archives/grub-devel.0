Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4FcG-00017m-2D
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 11:11:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4FcE-00017X-Gy
	for grub-devel@gnu.org; Sat, 31 Oct 2009 11:11:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4FcD-00017C-3Y
	for grub-devel@gnu.org; Sat, 31 Oct 2009 11:11:42 -0400
Received: from [199.232.76.173] (port=50007 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4FcC-000179-UW
	for grub-devel@gnu.org; Sat, 31 Oct 2009 11:11:40 -0400
Received: from apollo.dupie.be ([85.17.239.130]:47229)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <info@dupondje.be>) id 1N4FcC-0006AV-KN
	for grub-devel@gnu.org; Sat, 31 Oct 2009 11:11:40 -0400
Received: from [192.168.3.138] (235.167-78-194.adsl-static.isp.belgacom.be
	[194.78.167.235]) (Authenticated sender: info@dupondje.be)
	by apollo.dupie.be (Postfix) with ESMTP id B39791E507DF
	for <grub-devel@gnu.org>; Sat, 31 Oct 2009 16:11:38 +0100 (CET)
Message-ID: <4AEC53A9.6040907@dupondje.be>
Date: Sat, 31 Oct 2009 16:11:37 +0100
From: Jean-Louis Dupond <info@dupondje.be>
User-Agent: Thunderbird 2.0.0.23 (X11/20090817)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: GRUB2 and DMRAID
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
X-List-Received-Date: Sat, 31 Oct 2009 15:11:42 -0000

Is there already a possibility to get DMRAID working with GRUB2?
Even when the /boot device is on a DMRAID partition.

Seems like we have already a dmraid_nvidia module, but that doesn't work?

It would be very nice to get grub2 & dmraid working nicely together.
As we are now stuck to grub1 for that.

Greets
JL


