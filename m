Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMImj-0002y4-4A
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 08:54:29 -0400
Received: from eggs.gnu.org ([208.118.235.92]:39233)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mail@jomammele.de>) id 1SMImg-0002xn-NO
	for grub-devel@gnu.org; Mon, 23 Apr 2012 08:54:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mail@jomammele.de>) id 1SMImc-0001qD-RP
	for grub-devel@gnu.org; Mon, 23 Apr 2012 08:54:26 -0400
Received: from smtprelay05.ispgateway.de ([80.67.31.100]:52221)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mail@jomammele.de>) id 1SMImc-0001px-Ko
	for grub-devel@gnu.org; Mon, 23 Apr 2012 08:54:22 -0400
Received: from [88.67.16.117] (helo=[192.168.1.11])
	by smtprelay05.ispgateway.de with esmtpsa (TLSv1:AES256-SHA:256)
	(Exim 4.68) (envelope-from <mail@jomammele.de>) id 1SMIma-0000oS-1Z
	for grub-devel@gnu.org; Mon, 23 Apr 2012 14:54:20 +0200
Message-ID: <4F955106.8010603@jomammele.de>
Date: Mon, 23 Apr 2012 14:54:30 +0200
From: Joachim Mammele <mail@jomammele.de>
User-Agent: Mozilla/5.0 (Windows NT 6.1; WOW64;
	rv:11.0) Gecko/20120327 Thunderbird/11.0.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: select menu item depending on frontkey
Content-Type: text/plain; charset=ISO-8859-15; format=flowed
Content-Transfer-Encoding: 7bit
X-Df-Sender: bWFpbEBqb21hbW1lbGUuZGU=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 80.67.31.100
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
X-List-Received-Date: Mon, 23 Apr 2012 12:54:28 -0000

Hi,
accrding to Vladimirs hints I adapted my grub-configuration.

What I changed in /boot/grub/grub.cfg is the following: (I'm aware that 
editing grub.cfg isn't the best option as it gets rewritten on executing 
the config-scripts)
(the whole file can be found here http://pastebin.com/K57RHjwn)

### BEGIN /etc/grub.d/00_header ###
if [ -s $prefix/grubenv ]; then
   load_env
fi

#unsigned char bits9, keybits;

set keybits = "32";
grub_outb(keybits, 0x20A);
grub_outw(-16832, 0x20C);
set bits9 = grub_inb(0x209);

echo "bits9= "
echo bits9

if (bits9 == 64)
     set default="1"
if (bits9 == 32)
     set default="2"
if (bits9 == 16)
     set default="3"
else
     set default="0"

On starting grub I see some error log-messages but before I can read 
them the grub-menu appears.
I'm using ubuntu 10.04 (Kernel 2.6.32-40)

Any help would be appreciated.

Greetings
Joachim

