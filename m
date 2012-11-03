Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TUq5z-0002Zk-0E
	for mharc-grub-devel@gnu.org; Sat, 03 Nov 2012 22:37:55 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56974)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1TUmzg-0007Yf-EM
	for grub-devel@gnu.org; Sat, 03 Nov 2012 19:19:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1TUmzf-0007hk-Hd
	for grub-devel@gnu.org; Sat, 03 Nov 2012 19:19:12 -0400
Received: from qmta13.emeryville.ca.mail.comcast.net ([76.96.27.243]:57537)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1TUmzf-0007hW-Bx
	for grub-devel@gnu.org; Sat, 03 Nov 2012 19:19:11 -0400
Received: from omta06.emeryville.ca.mail.comcast.net ([76.96.30.51])
	by qmta13.emeryville.ca.mail.comcast.net with comcast
	id KAzp1k00416AWCUADBK8xV; Sat, 03 Nov 2012 23:19:08 +0000
Received: from [192.168.1.109] ([217.169.179.6])
	by omta06.emeryville.ca.mail.comcast.net with comcast
	id KBGx1k00Y08gYi18SBH1Vs; Sat, 03 Nov 2012 23:17:06 +0000
Content-Type: text/plain; charset=koi8-r
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: How many sectors for GRUB 2
From: Chris Murphy <chris@colorremedies.com>
In-Reply-To: <50959CB5.1030605@gmx.de>
Date: Sun, 4 Nov 2012 00:16:56 +0100
Content-Transfer-Encoding: quoted-printable
Message-Id: <77B4DD25-2916-4568-BAC6-E9E7A27E6375@colorremedies.com>
References: <50945DB2.7090903@gmx.de> <20121103132052.74bd4e47@opensuse.site>
	<509522A8.20900@gmx.de> <20121103180415.27b6be3f@opensuse.site>
	<509528ED.7090105@gmx.de> <20121103184636.70d8b574@opensuse.site>
	<50953A5C.1070002@gmx.de> <20121103195806.7d14a130@opensuse.site>
	<50954871.7000300@gmx.de> <20121103210559.7b75a923@opensuse.site>
	<50959CB5.1030605@gmx.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1499)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 76.96.27.243
X-Mailman-Approved-At: Sat, 03 Nov 2012 22:37:53 -0400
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
X-List-Received-Date: Sat, 03 Nov 2012 23:19:13 -0000


On Nov 3, 2012, at 11:37 PM, Ulf Zibis <Ulf.Zibis@gmx.de> wrote:

> You mean, after I would have shrinked th MBR gap?
> That's the problem!
> What will happen, if the gap is too small?
> For that reason I *before* wanted to know how much space is needed.

All modern partitioners set the first partition to sector 2048, and for =
512 byte sectors that's 1MB. Since the MBR consumes LBA 0, which is 512 =
bytes, core.img can be as large as 1048064 bytes.

If the gap is too small, then core.img can't be embedded in the space. =
Installation fails.

Chris Murphy=

