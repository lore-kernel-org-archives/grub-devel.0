Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S9pIO-0002PP-Pq
	for mharc-grub-devel@gnu.org; Mon, 19 Mar 2012 22:59:36 -0400
Received: from eggs.gnu.org ([208.118.235.92]:60827)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1S9pIM-0002OO-8t
	for grub-devel@gnu.org; Mon, 19 Mar 2012 22:59:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1S9pIK-0003rK-Gk
	for grub-devel@gnu.org; Mon, 19 Mar 2012 22:59:33 -0400
Received: from qmta15.westchester.pa.mail.comcast.net ([76.96.59.228]:38618)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1S9pIK-0003r2-CT
	for grub-devel@gnu.org; Mon, 19 Mar 2012 22:59:32 -0400
Received: from omta04.westchester.pa.mail.comcast.net ([76.96.62.35])
	by qmta15.westchester.pa.mail.comcast.net with comcast
	id neux1i0070ldTLk5FezW85; Tue, 20 Mar 2012 02:59:30 +0000
Received: from sz0019.wc.mail.comcast.net ([76.96.58.67])
	by omta04.westchester.pa.mail.comcast.net with comcast
	id nezW1i01B1T1lLC3QezWxl; Tue, 20 Mar 2012 02:59:30 +0000
Date: Tue, 20 Mar 2012 02:59:30 +0000 (UTC)
From: jlcenter@comcast.net
To: grub-devel@gnu.org
Message-ID: <1841110845.228119.1332212370884.JavaMail.root@sz0019a.westchester.pa.mail.comcast.net>
In-Reply-To: <1349444435.226199.1332208994856.JavaMail.root@sz0019a.westchester.pa.mail.comcast.net>
Subject: Configure options questions
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Originating-IP: [98.225.199.152]
X-Mailer: Zimbra 6.0.13_GA_2944 (ZimbraWebClient - FF3.0
	(Linux)/6.0.13_GA_2944)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.59.228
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
X-List-Received-Date: Tue, 20 Mar 2012 02:59:35 -0000

Hi,

I built the latest version of grub with the following configure options:

./configure --prefix=/ --exec-prefix=/usr --datarootdir=/usr/share --program-prefix=""

This seemed like this matched the Ubuntu locations.  I ran grub-install & it reconfigured the old /boot/grub directory like this:

root@ubuntu:/boot/grub# ls
core.efi    fonts     grub.efi  i386-pc   locale
device.map  grub.cfg  grubenv   load.cfg  themes

I was a pleasantly surprised how the grub directory was reorganized, though some of the old files (device.map) were left behind.  After I rebooted, I got errors that grub couldn't find the various modules that used to be in /boot/grub, but are now in /boot/grub/i386-pc.  Did I misconfigure something in the configure options?  

After rebooting with a livecd, I looked at the grub.cfg file & saw that "$prefix" is still there, instead of the entry from 00_header.  I ran grub-mkconfig by hand & it didn't change & I didn't see any errors.  Is this related to the problem above?

Any help would be greatly appreciated.

    -John


