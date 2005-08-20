Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E6MEY-0003F9-Nm
	for mharc-grub-devel@gnu.org; Sat, 20 Aug 2005 01:49:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E6MEU-0003Dh-7R
	for grub-devel@gnu.org; Sat, 20 Aug 2005 01:49:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E6MEQ-0003CQ-9P
	for grub-devel@gnu.org; Sat, 20 Aug 2005 01:49:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E6MEN-000350-Tu
	for grub-devel@gnu.org; Sat, 20 Aug 2005 01:49:25 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E6M5m-0007mp-GE
	for grub-devel@gnu.org; Sat, 20 Aug 2005 01:40:30 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 07EB3FFC1FE0
	for <grub-devel@gnu.org>; Sat, 20 Aug 2005 07:40:26 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	20 Aug 05 05:40:25 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 20 Aug 2005 07:39:04 +0200
User-Agent: KMail/1.7.2
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200508200739.04549.okuji@enbug.org>
Subject: font in open firmware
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
X-List-Received-Date: Sat, 20 Aug 2005 05:49:31 -0000

I have implemented a new function getcharwidth in the terminal interface. I 
updated all terminals for PC but didn't ofconsole. This is only because I 
don't know how it behaves precisely.

According the standard, the default font seems to be implementation-dependent. 
There is an attribute "character-set", but I don't know if this is used.

So, in reality, what kind of font is used in Open Firmware? Does it only 
contain US-ASCII or is it like the VGA font? For now, ofconsole does not map 
any Unicode character to another character, but does this work well?

Okuji


