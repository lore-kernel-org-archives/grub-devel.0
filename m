Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J48xg-0003Dz-7l
	for mharc-grub-devel@gnu.org; Mon, 17 Dec 2007 00:56:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J48xd-0003Ae-N1
	for grub-devel@gnu.org; Mon, 17 Dec 2007 00:56:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J48xb-00036X-6q
	for grub-devel@gnu.org; Mon, 17 Dec 2007 00:56:16 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J48xa-00036B-SK
	for grub-devel@gnu.org; Mon, 17 Dec 2007 00:56:15 -0500
Received: from bay0-omc1-s7.bay0.hotmail.com ([65.54.246.79])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <steven_yi@msn.com>) id 1J48xa-0000Cu-LX
	for grub-devel@gnu.org; Mon, 17 Dec 2007 00:56:15 -0500
Received: from hotmail.com ([65.54.168.45]) by bay0-omc1-s7.bay0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.3959); 
	Sun, 16 Dec 2007 21:56:10 -0800
Received: from mail pickup service by hotmail.com with Microsoft SMTPSVC;
	Sun, 16 Dec 2007 21:56:10 -0800
Message-ID: <BAY113-F35162C2A0999F771FFA17495620@phx.gbl>
Received: from 65.54.168.200 by by113fd.bay113.hotmail.msn.com with HTTP;
	Mon, 17 Dec 2007 05:56:06 GMT
X-Originating-IP: [220.232.159.66]
X-Originating-Email: [steven_yi@msn.com]
X-Sender: steven_yi@msn.com
In-Reply-To: <BAY0-MC3-F18kg02OQX00162952@bay0-mc3-f18.bay0.hotmail.com>
From: "Steven Yi" <steven_yi@msn.com>
To: grub-devel@gnu.org
Bcc: 
Date: Mon, 17 Dec 2007 05:56:06 +0000
Mime-Version: 1.0
Content-Type: text/html; format=flowed
X-OriginalArrivalTime: 17 Dec 2007 05:56:10.0326 (UTC)
	FILETIME=[85F97760:01C84071]
X-detected-kernel: by monty-python.gnu.org: Windows 2000 SP4, XP SP1+
Subject: Grub on x86_64 crash?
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
X-List-Received-Date: Mon, 17 Dec 2007 05:56:18 -0000

<html><div style='background-color:'><DIV class=RTE>
<P>by <A href="http://cross-lfs.org/view/svn/x86_64-64/boot/building-a-bootloader.html">http://cross-lfs.org/view/svn/x86_64-64/boot/building-a-bootloader.html</A>&nbsp;:</P>
<P>On x86 and x86_64 (multilib) architectures, the preferred bootloader is GRUB. Unfortunately, GRUB doesn't work on x86_64 Pure64 - the stage2 files can be correctly built as 32-bit, but the <SPAN class=command><STRONG>grub</STRONG></SPAN> shell is a 64-bit program, and tries to execute some of the stage2 routines - this results in a segmentation fault. Therefore, in the final system we use Lilo as the bootloader. </P>
<P>How is it going on now?</P>
<P>&nbsp;</P></DIV></div></html>



