Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LuxOh-0008Iz-KW
	for mharc-grub-devel@gnu.org; Fri, 17 Apr 2009 19:23:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LuxOg-0008Iu-GN
	for grub-devel@gnu.org; Fri, 17 Apr 2009 19:23:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LuxOb-0008Ii-47
	for grub-devel@gnu.org; Fri, 17 Apr 2009 19:23:01 -0400
Received: from [199.232.76.173] (port=54702 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LuxOa-0008If-VE
	for grub-devel@gnu.org; Fri, 17 Apr 2009 19:22:56 -0400
Received: from fed1rmmtao104.cox.net ([68.230.241.42]:62169)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <joey+lists@kidfixit.com>) id 1LuxOa-0003R6-By
	for grub-devel@gnu.org; Fri, 17 Apr 2009 19:22:56 -0400
Received: from fed1rmimpo02.cox.net ([70.169.32.72]) by fed1rmmtao104.cox.net
	(InterMail vM.7.08.02.01 201-2186-121-102-20070209) with ESMTP id
	<20090417232250.BNJX16134.fed1rmmtao104.cox.net@fed1rmimpo02.cox.net>
	for <grub-devel@gnu.org>; Fri, 17 Apr 2009 19:22:50 -0400
Received: from mail.phx1.kidfixit.com ([70.176.72.70])
	by fed1rmimpo02.cox.net with bizsmtp
	id gnNr1b00C1Wz6ty04nNrFt; Fri, 17 Apr 2009 19:22:51 -0400
X-Authority-Analysis: v=1.0 c=1 a=YZeiAIcvAAAA:8 a=QuQVoCMrAAAA:8
	a=ZYnkkG6WsJ0HEKBljzUA:9 a=xW12OyJybHwypKMS6d0A:7
	a=o4bfTMSI80XiwFTkLIVkSs9JrDkA:4
X-CM-Score: 0.00
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id 1C4A8806BA72
	for <grub-devel@gnu.org>; Fri, 17 Apr 2009 23:22:51 +0000 (UTC)
References: <49E51246.8070606@gmail.com>
Message-ID: <cone.1240010570.620934.3361.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 17 Apr 2009 16:22:50 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [PATCH] xnu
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
X-List-Received-Date: Fri, 17 Apr 2009 23:23:02 -0000

I have your whole patch series applied and have been trying to use this to 
boot the PureDarwin 9 kernel (on various x86 32 & 64 bit machines):

menuentry "PureDarwin 9 (phcoder efiemu)" {
        #efiemu_loadcore /osstore/STAGE1a/grub2/efiemu32.o
        efiemu_loadcore /osstore/STAGE1a/grub2/efiemu64.o
        efiemu_pnvram /osstore/STAGE2/DARWIN/pnvram_vars
        efiemu_acpi
        efiemu_prepare
	set fsb=667
        xnu_kernel /osstore/STAGE2/DARWIN/live/mach_kernel -v -s rd=md0
        xnu_mkext /osstore/STAGE2/DARWIN/live/System/Library/Extensions.mkext
        xnu_ramdisk /osstore/STAGE2/DARWIN/darwin1.img

}

where darwin files are from:
http://xref.puredarwin.org/puredarwinnano0df46.tbz2

where pnvram_vars is a blank file and darwin1.img is an disk image with an hfs partition in it (still working the layout of that fs per 
http://www.insanelymac.com/forum/index.php?showtopic=144128&p=1023069&#entry1023069)

I doesn't matter if I set gfxterm/vbe_mode/fsb or not, the best I get is an immediately panic'ed kernel.
I can only see the output on a CRT monitor of a 2CPU(x4 core) EM64T server (black text on a _dark_ blue background - very hard to read).

A Xen HVM freezes up and the text (if any) is invisible, as well as on several laptop LCDs (hard to really test these platforms since can't "see" the crash).

It seems xnu_mkext works because the output differs when that line is ommited (complains abount not having an /Extensions for ACPI)

Do you have any pointers to improve the video output?

-joey



