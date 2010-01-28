Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NaXsN-0006EO-3h
	for mharc-grub-devel@gnu.org; Thu, 28 Jan 2010 12:09:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NaXsL-0006Dt-C3
	for grub-devel@gnu.org; Thu, 28 Jan 2010 12:09:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NaXsG-0006Bj-Ll
	for grub-devel@gnu.org; Thu, 28 Jan 2010 12:09:48 -0500
Received: from [199.232.76.173] (port=34739 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NaXsG-0006Be-IH
	for grub-devel@gnu.org; Thu, 28 Jan 2010 12:09:44 -0500
Received: from mx20.gnu.org ([199.232.41.8]:59516)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <christian@auby.no>) id 1NaXsC-00035M-GA
	for grub-devel@gnu.org; Thu, 28 Jan 2010 12:09:44 -0500
Received: from smtp.domeneshop.no ([194.63.248.54])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <christian@auby.no>) id 1NaXrH-000486-Np
	for grub-devel@gnu.org; Thu, 28 Jan 2010 12:08:43 -0500
Received: from hybellovas250.grm.hia.no ([128.39.61.250] helo=[192.168.1.5])
	by smtp.domeneshop.no with esmtpsa (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <christian@auby.no>) id 1NaXqw-0006nT-O4
	for grub-devel@gnu.org; Thu, 28 Jan 2010 18:08:22 +0100
Message-ID: <4B61C481.2050203@auby.no>
Date: Thu, 28 Jan 2010 18:08:17 +0100
From: Christian Auby <christian@auby.no>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 6.1; en-US;
	rv:1.9.1.7) Gecko/20100111 Thunderbird/3.0.1
MIME-Version: 1.0
To: grub-devel@gnu.org
X-Enigmail-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Serial and graphical console at the same time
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
X-List-Received-Date: Thu, 28 Jan 2010 17:09:49 -0000

How would I go about setting up grub2 with both serial console and
graphical console?

There are three related settings in /etc/default/grub:

GRUB_CMDLINE_LINUX
GRUB_TERMINAL
GRUB_SERIAL_COMMAND

I don't any have problem getting the serial to work alone, but I can't
find any mention of using both in the manual.

The values I'm currently using (that only gives me serial):
GRUB_CMDLINE_LINUX="console=tty0 console=ttyS1,115200n8"
GRUB_TERMINAL=serial
GRUB_SERIAL_COMMAND="serial --speed=115200 --unit=1 --word=8 --parity=no
--stop=1"

OS is Debian testing, kernel 2.6.32-trunk 64bit in case this is relevant.

thanks,

Christian


