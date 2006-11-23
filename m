Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gn2Wk-0000N6-Et
	for mharc-grub-devel@gnu.org; Wed, 22 Nov 2006 19:33:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gn2Wi-0000Mp-Vu
	for grub-devel@gnu.org; Wed, 22 Nov 2006 19:33:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gn2Wh-0000Md-Gk
	for grub-devel@gnu.org; Wed, 22 Nov 2006 19:33:16 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gn2Wh-0000Ma-Dr
	for grub-devel@gnu.org; Wed, 22 Nov 2006 19:33:15 -0500
Received: from [64.233.182.189] (helo=nf-out-0910.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gn2Wh-0002tS-Ch
	for grub-devel@gnu.org; Wed, 22 Nov 2006 19:33:15 -0500
Received: by nf-out-0910.google.com with SMTP id d4so720678nfe
	for <grub-devel@gnu.org>; Wed, 22 Nov 2006 16:33:14 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=XV5VubAnixh59KBK9rG7KdqwSQ75OHTCO3y4LhAeuV5gkMWQhAHvdrmowEd+mx/uMI+oCnpcyp8dE02tkKnzLyVsY4ug1X9qc+VmTAWC/HN/hbzR6s0vcgklTaLQ+3faHsiXMX7L1YhA/dN7H+r+tqUnB9wbrUOe0CA+dCYv0GA=
Received: by 10.49.20.5 with SMTP id x5mr3209080nfi.1164241993912;
	Wed, 22 Nov 2006 16:33:13 -0800 (PST)
Received: by 10.49.87.17 with HTTP; Wed, 22 Nov 2006 16:33:13 -0800 (PST)
Message-ID: <212696550611221633u6dbbf7acoa56d357a1cd1e1dc@mail.gmail.com>
Date: Thu, 23 Nov 2006 08:33:13 +0800
From: "zhihang wang" <zhihang.wang@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_21764_21058699.1164241993890"
Subject: how can I boot xp with grub? How to load ntldr?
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
X-List-Received-Date: Thu, 23 Nov 2006 00:33:17 -0000

------=_Part_21764_21058699.1164241993890
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

There are something wrong with my mbr information.
I installed xp on (hd0,0), ubuntu on (hd0,1). Now I can't boot my pc
directly from the hardisk. I can only boot it from my flash (u) disk.
Because there is a grub for dos on my flash disk, I can use the grub.
Then I can type
kernel (hd0,1)/vmlinuz root=/dev/hda2
initrd (hd0,1)/initrd.img
boot
So that I can boot my pc and entered the ubuntu.
But how can I enter the xp?
Is it possible?

-- 
Best Regards
zhihang wang

------=_Part_21764_21058699.1164241993890
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

There are something wrong with my mbr information.<br>I installed xp on (hd0,0), ubuntu on (hd0,1). Now I can't boot my pc directly from the hardisk. I can only boot it from my flash (u) disk.<br>Because there is a grub for dos on my flash disk, I can use the grub.
<br>Then I can type<br>kernel (hd0,1)/vmlinuz root=/dev/hda2<br>initrd (hd0,1)/initrd.img<br>boot<br>So that I can boot my pc and entered the ubuntu.<br>But how can I enter the xp?<br>Is it possible?<br clear="all"><br>-- 
<br>Best Regards<br>zhihang wang

------=_Part_21764_21058699.1164241993890--


