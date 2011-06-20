Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QYYl0-0001PB-MJ
	for mharc-grub-devel@gnu.org; Mon, 20 Jun 2011 03:18:50 -0400
Received: from eggs.gnu.org ([140.186.70.92]:58576)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1QYYkw-0001OE-5N
	for grub-devel@gnu.org; Mon, 20 Jun 2011 03:18:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1QYYkt-0005xA-7C
	for grub-devel@gnu.org; Mon, 20 Jun 2011 03:18:45 -0400
Received: from smtpout01s1.x-echo.com ([193.252.149.37]:49280)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1QYYks-0005wN-R0
	for grub-devel@gnu.org; Mon, 20 Jun 2011 03:18:43 -0400
Message-ID: <4DFEF44E.4020104@zetam.org>
Date: Mon, 20 Jun 2011 09:18:38 +0200
From: Yves Blusseau <blusseau@zetam.org>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; fr;
	rv:1.9.2.17) Gecko/20110414 Lightning/1.0b3pre Thunderbird/3.1.10
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Problem with at_keyboard module
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-AV-Checked: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 193.252.149.37
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 20 Jun 2011 07:18:48 -0000

Hi all,

i have some problems with the at_keyboard module: when the at_keyboard 
is loaded in memory (via insmod or directly include in core.img) the 
keyboard is freezed when i start another "kernel" with multiboot command 
for example.
My keyboard is an USB keyboard and i don't switch the terminal_input to 
at_keyboard.

Regards,
Yves Blusseau

