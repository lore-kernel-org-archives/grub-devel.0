Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LSDSx-00037b-3v
	for mharc-grub-devel@gnu.org; Wed, 28 Jan 2009 11:40:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LSDSv-00036q-UJ
	for grub-devel@gnu.org; Wed, 28 Jan 2009 11:40:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LSDSv-00036H-CH
	for grub-devel@gnu.org; Wed, 28 Jan 2009 11:40:37 -0500
Received: from [199.232.76.173] (port=51461 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LSDSv-00036A-8N
	for grub-devel@gnu.org; Wed, 28 Jan 2009 11:40:37 -0500
Received: from yw-out-1718.google.com ([74.125.46.158]:12124)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kanishk.85@gmail.com>) id 1LSDSu-0007wI-Nm
	for grub-devel@gnu.org; Wed, 28 Jan 2009 11:40:36 -0500
Received: by yw-out-1718.google.com with SMTP id 9so2848477ywk.66
	for <grub-devel@gnu.org>; Wed, 28 Jan 2009 08:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=VDHFCOYrrF8TT3NLug9SEe+zIfGZmpMuXTw+pDKzWe0=;
	b=vWSfHG3A91omNUo93de36XGn8XujTnD32mYhsxMMdBUCqYG43McwGbwsHBApVN2jLy
	y+4kew7w0+CcRhNOlQs6ONBhT1n5Y9WjENxIPDBhNkCfixlHKrjo+HAD2yRAA4wZXRgE
	+N3ZfKIbI7rlpLYhEhHU+jpDz8Al5UaTf2PUA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=J+QDqikKAPyjilUavrBX6j4nQzS7TEZ/hNosiZ6XGmnU7z48DuqUQ/+HTZtkZ+/n1C
	cEVwz3Cr59zdaWLuUF2PSlYRHL6KTYvBzPREavdG4Bmcd2Ly5x5mEkByn+8TzRStSP2y
	8zlCIO/oUm63zXqVnFjeyFBj27cs4jEbrFpF0=
MIME-Version: 1.0
Received: by 10.151.38.12 with SMTP id q12mr78842ybj.133.1233160835507; Wed, 
	28 Jan 2009 08:40:35 -0800 (PST)
Date: Wed, 28 Jan 2009 22:10:35 +0530
Message-ID: <9ee2fe770901280840pe9ccc97hb02f7bd725aab0d0@mail.gmail.com>
From: kanishk rastogi <kanishk.85@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0015175110328d24b104618da134
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Facing problem with Grub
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
X-List-Received-Date: Wed, 28 Jan 2009 16:40:38 -0000

--0015175110328d24b104618da134
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

hi all,
I am installing grub  on my USB drive using command
sudo grub-install --no-floppy --root-directory=/media/disk /dev/sdb

and creating a grub.conf file with entry as ...

default         0
timeout         10

title           Ubuntu (Live)
root            (hd0,0)
kernel          /boot/vmlinuz boot=casper file=/preseed/ubuntu.seed
persistent
initrd          /boot/initrd.gz


but when i boot from it i get grub prompt ...
and i use command configfile to use this created file ...
its there in /boot/grub/grub.conf.....  of USB drive ....

how can i make grub take this file automatically ...


thankx
kanishk

~
-- 
regards
kanishk

--0015175110328d24b104618da134
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

hi all,<br>I am installing grub&nbsp; on my USB drive using command <br>sud=
o grub-install --no-floppy --root-directory=3D/media/disk /dev/sdb<br><br>a=
nd creating a grub.conf file with entry as ... <br><br clear=3D"all">defaul=
t&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0<br>
timeout&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 10<br><br>title&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Ubuntu (Live)<br>r=
oot&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (hd0,=
0)<br>kernel&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /boot/vm=
linuz boot=3Dcasper file=3D/preseed/ubuntu.seed persistent<br>initrd&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /boot/initrd.gz<br><br><br>=
but when i boot from it i get grub prompt ...<br>
and i use command configfile to use this created file ...<br>its there in /=
boot/grub/grub.conf.....&nbsp; of USB drive .... <br><br>how can i make gru=
b take this file automatically ... <br><br><br>thankx<br>kanishk<br><br>~&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <br>
-- <br>regards<br>kanishk<br>

--0015175110328d24b104618da134--


