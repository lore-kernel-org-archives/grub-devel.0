Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fH8eI-0004zv-Va
	for mharc-grub-devel@gnu.org; Fri, 11 May 2018 10:03:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50247)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grub@gustad.com>) id 1fH8eH-0004yZ-5k
	for grub-devel@gnu.org; Fri, 11 May 2018 10:03:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <grub@gustad.com>) id 1fH8eC-0004MH-AR
	for grub-devel@gnu.org; Fri, 11 May 2018 10:03:53 -0400
Received: from gustad.com ([94.23.222.9]:55820)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <grub@gustad.com>) id 1fH8eC-0004KY-3q
	for grub-devel@gnu.org; Fri, 11 May 2018 10:03:48 -0400
Received: from filestore.home.gustad.com (unknown [81.191.150.10])
	by gustad.com (Postfix) with ESMTPA id C8FD75801E2
	for <grub-devel@gnu.org>; Fri, 11 May 2018 15:54:31 +0200 (CEST)
Received: from localhost (filestore.home.gustad.com [172.30.30.252])
	by filestore.home.gustad.com (Postfix) with ESMTP id CC32411A0004
	for <grub-devel@gnu.org>; Fri, 11 May 2018 15:55:36 +0200 (CEST)
Date: Fri, 11 May 2018 15:55:36 +0200 (CEST)
Message-Id: <20180511.155536.850519467596734592.petter@gustad.com>
To: grub-devel@gnu.org
Subject: FTDI serial console support?
From: Petter Gustad <grub@gustad.com>
X-Mailer: Mew version 6.5 on Emacs 24.4 / Mule 6.0 (HANACHIRUSATO)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 94.23.222.9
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
X-List-Received-Date: Fri, 11 May 2018 14:03:54 -0000


Is there a way to specify a FTDI based serial console using
GRUB_TERMINAL, GRUB_SERIAL_COMMAND, or some other variable? If yes,
what is the syntax?

BTW my serial port adapter matches the vendor id and device id given
in grub-core/bus/usb/serial/ftdi.c:

Bus 001 Device 008: ID 0403:6001 Future Technology Devices International, Ltd FT232 Serial (UART) IC

Thanks!
Best regards
//Petter




