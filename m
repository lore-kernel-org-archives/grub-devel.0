Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1kW0-00022p-TX
	for mharc-grub-devel@gnu.org; Thu, 29 May 2008 11:58:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1kVy-00022L-Ee
	for grub-devel@gnu.org; Thu, 29 May 2008 11:58:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1kVu-00021T-JV
	for grub-devel@gnu.org; Thu, 29 May 2008 11:58:06 -0400
Received: from [199.232.76.173] (port=38429 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1kVu-00021M-Cz
	for grub-devel@gnu.org; Thu, 29 May 2008 11:58:02 -0400
Received: from gateway07.websitewelcome.com ([69.56.184.21]:32964)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1K1kVt-0006pT-VJ
	for grub-devel@gnu.org; Thu, 29 May 2008 11:58:02 -0400
Received: (qmail 5138 invoked from network); 29 May 2008 16:04:09 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway07.websitewelcome.com with SMTP; 29 May 2008 16:04:09 -0000
Received: from [146.187.186.34] (port=56946 helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>) id 1K1kVp-0005LN-DB
	for grub-devel@gnu.org; Thu, 29 May 2008 10:57:57 -0500
Date: Thu, 29 May 2008 08:57:56 -0700
From: Colin D Bennett <colin@gibibit.com>
To: grub-devel@gnu.org
Message-ID: <20080529085756.43310531@gibibit.com>
X-Mailer: Claws Mail 3.4.0 (GTK+ 2.12.9; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: GRUB integral types? Why grub_uint32_t and not uint32_t?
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
X-List-Received-Date: Thu, 29 May 2008 15:58:06 -0000

I was wondering why it is necessary to use the integral types with
the "grub_" prefix instead of the standard uint32_t, int16_t, etc.?

It makes the most simple code much more verbose when we have to write
"grub_" so many times, and this seems like a case where it is not
needed.

Colin


