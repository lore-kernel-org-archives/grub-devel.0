Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BesBN-0001dh-4n
	for mharc-grub-devel@gnu.org; Mon, 28 Jun 2004 05:12:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BesBL-0001dU-G5
	for grub-devel@gnu.org; Mon, 28 Jun 2004 05:12:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BesBJ-0001d5-4Y
	for grub-devel@gnu.org; Mon, 28 Jun 2004 05:12:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BesBJ-0001d2-2g
	for grub-devel@gnu.org; Mon, 28 Jun 2004 05:12:05 -0400
Received: from [64.4.16.79] (helo=hotmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Bes9e-0006FA-1K
	for grub-devel@gnu.org; Mon, 28 Jun 2004 05:10:22 -0400
Received: from mail pickup service by hotmail.com with Microsoft SMTPSVC;
	Mon, 28 Jun 2004 02:10:17 -0700
Received: from 194.7.240.2 by by22fd.bay22.hotmail.msn.com with HTTP;
	Mon, 28 Jun 2004 09:10:17 GMT
X-Originating-IP: [194.7.240.2]
X-Originating-Email: [lode_leroy@hotmail.com]
X-Sender: lode_leroy@hotmail.com
From: "lode leroy" <lode_leroy@hotmail.com>
To: metgerards@student.han.nl
Bcc: 
Date: Mon, 28 Jun 2004 11:10:17 +0200
Mime-Version: 1.0
Content-Type: text/plain; format=flowed
Message-ID: <BAY22-F29oXho1kyjuR00040c51@hotmail.com>
X-OriginalArrivalTime: 28 Jun 2004 09:10:17.0319 (UTC)
	FILETIME=[BABE4F70:01C45CEF]
Cc: grub-devel@gnu.org
Subject: Re: GRUB2 / pxe
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Mon, 28 Jun 2004 09:12:07 -0000


>>I managed to boot grub2 over PXE/TFTP/DHCP using the following code.
>>Could someone add this to grub2, please?
>
>This would be quite useful to me for testing, great!
>
>Using your code I made the patch I included at the end of the email.
>I've also regenerated the `conf/i386-pc.mk' file, in case you don't
>have ruby installed.  Can you please test this patch?

yes, looks like it works!

>Is it ok for you this way?


This line in the makefile is too long (or was crippled in the mail archive)

$(CPPFLAGS) -DASM_FILE=1 $(ASFLAGS) $(pxeboot_img_ASFLAGS) -M $<          | 
sed
's,pxeboot\.o[ :]*,pxeboot_img-boot_i386_pc_pxeboot.o $@ : ,g' > $@;      [ 
-s
$@ ] || rm -f $@

>>-- lode
>>ps: it's a mix between pxeloader.S from grub0.94, abd boot.S from grub2
>
>Okuji, can I commit this patch when it works for Lode?  Are there
>copyright issues?
>

I think there should not be copyright issues: there's only 1 line of code,
and Okuji wrote it :-)

_________________________________________________________________
FREE pop-up blocking with the new MSN Toolbar – get it now! 
http://toolbar.msn.click-url.com/go/onm00200415ave/direct/01/



