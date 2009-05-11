Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M3UlC-00086J-V0
	for mharc-grub-devel@gnu.org; Mon, 11 May 2009 08:37:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M3UlA-00085F-1Z
	for grub-devel@gnu.org; Mon, 11 May 2009 08:37:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M3Ul4-00082a-2P
	for grub-devel@gnu.org; Mon, 11 May 2009 08:37:31 -0400
Received: from [199.232.76.173] (port=60422 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M3Ul3-00082V-SU
	for grub-devel@gnu.org; Mon, 11 May 2009 08:37:25 -0400
Received: from odin2.bull.net ([129.184.85.11]:51314)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <serge.noiraud@bull.net>) id 1M3Ul3-0004GP-Dy
	for grub-devel@gnu.org; Mon, 11 May 2009 08:37:25 -0400
Received: from clbull.frcl.bull.fr (clbull [129.184.87.28])
	by odin2.bull.net (Bull S.A.) with ESMTP id 97A9019168
	for <grub-devel@gnu.org>; Mon, 11 May 2009 14:34:51 +0200 (CEST)
Received: from brehat.frna.bull.fr (brehat.frna.bull.fr [129.181.49.81])
	by clbull.frcl.bull.fr (Bull S.A.) with ESMTP id D82241855
	for <grub-devel@gnu.org>; Mon, 11 May 2009 14:37:20 +0200 (CEST)
Received: from [172.23.58.1] ([129.181.49.96]) by brehat.frna.bull.fr
	(Netscape Messaging Server 3.01)  with ESMTP id AAA2C48
	for <grub-devel@gnu.org>; Mon, 11 May 2009 14:37:15 +0200
Message-ID: <4A081C00.1060407@bull.net>
Date: Mon, 11 May 2009 14:37:20 +0200
From: "Serge Noiraud" <serge.noiraud@bull.net>
User-Agent: Thunderbird 2.0.0.21 (X11/20090318)
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: I don't kow where is the boot on my usb drive which can be not
	bootable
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
X-List-Received-Date: Mon, 11 May 2009 12:37:32 -0000

Hi,

I have one usb devices with one to four luns.
Operating system like linux can be installed on a lun.
I don't know this lun. No problem for that, Grub is OK.
It is an installer decision and I can't make this mandatory.

My problem : Some machines have no usb boot possibility.
For that, I use a CD-ROM.
I don't want to have one cd-rom for each lun and for each
kernel installed on the usb devices.

My questions :

How to know if I have one or multiple grub installed ? and on what lun ?

Is it possible in this case to generate a dynamic grub configuration
file depending on what I found on these luns ?

I could develop this if it is possible.

many thanks in advance.

-- 
Serge Noiraud



