Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CAnhy-0004ej-Gu
	for mharc-grub-devel@gnu.org; Fri, 24 Sep 2004 06:53:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CAnhw-0004eJ-TN
	for grub-devel@gnu.org; Fri, 24 Sep 2004 06:53:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CAnhr-0004bT-Nk
	for grub-devel@gnu.org; Fri, 24 Sep 2004 06:53:43 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CAnhq-0004bL-OL
	for grub-devel@gnu.org; Fri, 24 Sep 2004 06:53:39 -0400
Received: from [64.4.16.66] (helo=hotmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CAnbX-00022Z-53
	for grub-devel@gnu.org; Fri, 24 Sep 2004 06:47:07 -0400
Received: from mail pickup service by hotmail.com with Microsoft SMTPSVC;
	Fri, 24 Sep 2004 03:29:02 -0700
Received: from 194.7.240.2 by by22fd.bay22.hotmail.msn.com with HTTP;
	Fri, 24 Sep 2004 10:28:30 GMT
X-Originating-IP: [194.7.240.2]
X-Originating-Email: [lode_leroy@hotmail.com]
X-Sender: lode_leroy@hotmail.com
From: "lode leroy" <lode_leroy@hotmail.com>
To: grub-devel@gnu.org
Bcc: 
Date: Fri, 24 Sep 2004 12:28:30 +0200
Mime-Version: 1.0
Content-Type: text/plain; format=flowed
Message-ID: <BAY22-F16qhA53ZpEVm0000767a@hotmail.com>
X-OriginalArrivalTime: 24 Sep 2004 10:29:02.0536 (UTC)
	FILETIME=[4F8B3480:01C4A221]
Subject: grub2 floppy image with menu?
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
X-List-Received-Date: Fri, 24 Sep 2004 10:53:45 -0000

Could someone post a recipe for creating a floppy disk image with a config 
file,
as to test the menu?

./configure
make
./grub-mkimage -v -d . -o core.img `ls *.mod | sed -e 's/\\.mod//'`
cat boot.img core.img > floppy.dsk

but that does not include a configfile...

-- lode

_________________________________________________________________
New: download more than 350.000 tracks starting from € 0,80! 
http://entertainment.msn.be/muziek/musicclub



