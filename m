Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mvc9d-0003T7-HF
	for mharc-grub-devel@gnu.org; Wed, 07 Oct 2009 15:26:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mvc9b-0003Rb-QI
	for grub-devel@gnu.org; Wed, 07 Oct 2009 15:26:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mvc9W-0003O5-S1
	for grub-devel@gnu.org; Wed, 07 Oct 2009 15:26:27 -0400
Received: from [199.232.76.173] (port=41918 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mvc9W-0003Nt-Lu
	for grub-devel@gnu.org; Wed, 07 Oct 2009 15:26:22 -0400
Received: from mailserv98-us.natinst.com ([130.164.14.245]:39692)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Gabe.Black@ni.com>) id 1Mvc9W-0005R0-7e
	for grub-devel@gnu.org; Wed, 07 Oct 2009 15:26:22 -0400
Received: from postoffice2.natinst.com (mailserv98-usa [130.164.14.245])
	by mailserv98-us.natinst.com (Postfix) with ESMTP id 2A04247CC82
	for <grub-devel@gnu.org>; Wed,  7 Oct 2009 14:26:21 -0500 (CDT)
Received: from nb-hsrp-1326.natinst.com (130.164.14.197)
	by mailserv98-us (F-Secure/fsigk_smtp/580/mailserv98-us);
	Wed, 7 Oct 2009 14:26:21 -0600 (CST)
X-Virus-Status: clean(F-Secure/fsigk_smtp/580/mailserv98-us)
To: grub-devel@gnu.org
MIME-Version: 1.0
X-KeepSent: 4CC7CF7B:E25A21BD-86257648:006A5DC6;
 type=4; name=$KeepSent
X-Mailer: Lotus Notes Release 8.0.2 FP2 June 23, 2009
Message-ID: <OF4CC7CF7B.E25A21BD-ON86257648.006A5DC6-86257648.006AC821@ni.com>
From: Gabe Black <Gabe.Black@ni.com>
Date: Wed, 7 Oct 2009 14:26:21 -0500
X-MIMETrack: Serialize by Router on PostOffice2/AUS/M/NIC(Release 8.0.2
	FP2|June 23, 2009) at 10/07/2009 02:26:21 PM,
	Serialize complete at 10/07/2009 02:26:21 PM
Content-Type: multipart/alternative;
	boundary="=_alternative 006AC81F86257648_="
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: 16-bit bootloader support?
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
X-List-Received-Date: Wed, 07 Oct 2009 19:26:28 -0000

This is a multipart message in MIME format.
--=_alternative 006AC81F86257648_=
Content-Type: text/plain; charset="US-ASCII"

So I have a real-time OS named Pharlap that has a 16-bit bootloader that 
ends up switching to 32-bit protected mode and loads the OS.  I think it 
relies on the first sector of the partition being loaded and execution 
simply started - but in real-mode. 

Is there any way to have grub do this (legacy or grub2)?  I tried 
chainloading, but I think that may be loading it in 32-bit mode.  Any 
pointers on what code I would have to modify to create that option for 
grub?

Any help is appreciated.

Thanks,
Gabe Black | National Instruments | System Software | 512.683.8761
--=_alternative 006AC81F86257648_=
Content-Type: text/html; charset="US-ASCII"


<br><font size=2 face="sans-serif">So I have a real-time OS named Pharlap
that has a 16-bit bootloader that ends up switching to 32-bit protected
mode and loads the OS. &nbsp;I think it relies on the first sector of the
partition being loaded and execution simply started - but in real-mode.
</font>
<br>
<br><font size=2 face="sans-serif">Is there any way to have grub do this
(legacy or grub2)? &nbsp;I tried chainloading, but I think that may be
loading it in 32-bit mode. &nbsp;Any pointers on what code I would have
to modify to create that option for grub?</font>
<br>
<br><font size=2 face="sans-serif">Any help is appreciated.</font>
<br>
<br><font size=2 face="sans-serif">Thanks,</font>
<br><font size=2 face="sans-serif">Gabe Black | National Instruments |
System Software | 512.683.8761</font>
--=_alternative 006AC81F86257648_=--


