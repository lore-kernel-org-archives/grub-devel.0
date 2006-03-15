Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FJNrD-0005QW-F0
	for mharc-grub-devel@gnu.org; Tue, 14 Mar 2006 23:43:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FJNrA-0005QR-V6
	for grub-devel@gnu.org; Tue, 14 Mar 2006 23:43:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FJNr9-0005Q3-0F
	for grub-devel@gnu.org; Tue, 14 Mar 2006 23:43:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FJNr8-0005Pv-Re
	for grub-devel@gnu.org; Tue, 14 Mar 2006 23:43:30 -0500
Received: from [64.233.166.178] (helo=pproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FJNvU-0000fF-CS
	for grub-devel@gnu.org; Tue, 14 Mar 2006 23:48:00 -0500
Received: by pproxy.gmail.com with SMTP id e30so1240947pya
	for <grub-devel@gnu.org>; Tue, 14 Mar 2006 20:43:29 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:mime-version:x-gpgmail-state:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	b=gcEXiYLVeSMXMBZfv8e0O3ZtYLU4jCHc5OjyPFYmBAor3ioO2Id8ru+luyLi6OzqG4CNt6S/IDM/CG7lhrbxpHmxHnNMyLbI0v7lgUXahGLbl2yVCYh6g32lNh+zVjTJScQYKZumOWMW9RbzT3llRwjmgrMJLsnorsd7tNWRSTU=
Received: by 10.35.43.10 with SMTP id v10mr1472909pyj;
	Tue, 14 Mar 2006 20:43:29 -0800 (PST)
Received: from ?10.0.0.5? ( [69.17.20.216])
	by mx.gmail.com with ESMTP id f20sm613227pyf.2006.03.14.20.43.28;
	Tue, 14 Mar 2006 20:43:29 -0800 (PST)
Mime-Version: 1.0 (Apple Message framework v746.2)
X-Gpgmail-State: !signed
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <DB24B77B-C6C2-4A54-9102-057B5E65DD9C@gmail.com>
Content-Transfer-Encoding: 7bit
From: Andrei Warkentin <andrey.warkentin@gmail.com>
Date: Tue, 14 Mar 2006 22:43:26 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.746.2)
Subject: NewWorld CD Booting?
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
X-List-Received-Date: Wed, 15 Mar 2006 04:43:33 -0000

Hello,

I really don't know who else to approach with this, and this is  
(potentially) GRUB 2 related (if/when GRUB2 boots from CD). Basically  
I hack away at my "kernel attempt" on  a an '05 iBook (dev system is  
10.4), and decided to look into making a bootable CD so I could use  
QEMU PPC emulator instead of rebooting to test after every compile.

I created the bootinfo file (like this):
<CHRP-BOOT>
<COMPATIBLE>
MacRISC MacRISC3 MacRISC4
</COMPATIBLE>
<DESCRIPTION>
EKP++ for Mac.
</DESCRIPTION>
<BOOT-SCRIPT>
boot cd:,\ekp++\kernel
</BOOT-SCRIPT>
</CHRP-BOOT>

Created an HFS+ filesystem, blessed the right folder. Basically OF  
considers the made CD a "bootable CD". Moreover, I can boot  
everything fine if I do something like...
boot cd:,\ekp++\BootX    <--- note that BootX is what bless(8) copies  
my bootinfo script as to the image. This is just behaviour on the  
part of the Darwin bless(8) command. By "everything fine", I mean I  
get the gray screen, then it says "Booting ELF" and I see the text  
printed by my "kernel".

If I boot up while holding "C", I get the gray screen, I can hear the  
CDROM spin up, then I get kicked back to the white and black OF  
screen and there is an error about memory access violation.

Is there some technical difference between both boot-ups? Maybe the  
OF entry is passed differently? Maybe stdout handle isn't open? Help :(.


Andrei Evgenievich Warkentin
andrey.warkentin@gmail.com
Cell: (+1) (847) 321-15-55




