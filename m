Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IYuNn-0002GE-SN
	for mharc-grub-devel@gnu.org; Fri, 21 Sep 2007 22:06:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IYuNm-0002Do-Is
	for grub-devel@gnu.org; Fri, 21 Sep 2007 22:06:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IYuNk-0002AZ-Vs
	for grub-devel@gnu.org; Fri, 21 Sep 2007 22:06:10 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IYuNk-0002AS-T7
	for grub-devel@gnu.org; Fri, 21 Sep 2007 22:06:08 -0400
Received: from 0006b10c8258.cranite.com ([63.81.170.2]
	helo=mailnode1.cranite.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <venkats@cranite.com>) id 1IYuNk-00017i-1M
	for grub-devel@gnu.org; Fri, 21 Sep 2007 22:06:08 -0400
X-MimeOLE: Produced By Microsoft Exchange V6.5
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 21 Sep 2007 18:44:01 -0700
Message-ID: <3641F7C576757E49AE23AD0D820D72C4232E02@mailnode1.cranite.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: grub menu not shown by default but source /boot/grub/grub.cfg
	shows it
Thread-Index: Acf8ug0D3wX05CDDQk2tCatVaEbeDA==
From: "Venkat Subbiah" <venkats@cranite.com>
To: <grub-devel@gnu.org>
X-Detected-Kernel: Windows 2000 SP4, XP SP1+
X-Greylist: delayed 1323 seconds by postgrey-1.27 at monty-python;
	Fri, 21 Sep 2007 22:06:06 EDT
Subject: grub menu not shown by default but source /boot/grub/grub.cfg shows
	it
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
X-List-Received-Date: Sat, 22 Sep 2007 02:06:10 -0000

I installed grub2(when in comes up it says 1.95). n bootup grub throws =
me at the grub prompt instead of showing me the menus. But if I say =
source /boot/grub/grub.cfg it shows me the grub menus. Why would it not =
be showing this by default. It seems to print something before it thows =
the brub prompt. But I can't read that fast :)


I am on ubuntu so I did it by

sudo aptitude install grub2
sudo grub-install --root-directory=3D/boot /dev/hda
sudo update-grub
The install looks went thru fine and it generated a /boot/grub/grub.cfg =
files.

On bootup grub throws me at the grub prompt instead of showing me the =
menus. But if I say source /boot/grub/grub.cfg it shows me the grub =
menus. Why would it not be showing this by default.

Thx,
Venkat



