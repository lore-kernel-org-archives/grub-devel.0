Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HVMKy-0004LG-RO
	for mharc-grub-devel@gnu.org; Sun, 25 Mar 2007 02:36:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HVMKx-0004JE-JD
	for grub-devel@gnu.org; Sun, 25 Mar 2007 02:36:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HVMKu-0004BI-0W
	for grub-devel@gnu.org; Sun, 25 Mar 2007 02:36:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HVMKt-0004Ab-NK
	for grub-devel@gnu.org; Sun, 25 Mar 2007 01:36:15 -0500
Received: from ug-out-1314.google.com ([66.249.92.174])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ersaloz@gmail.com>) id 1HVMIm-0003w9-2k
	for grub-devel@gnu.org; Sun, 25 Mar 2007 02:34:04 -0400
Received: by ug-out-1314.google.com with SMTP id j3so1473427ugf
	for <grub-devel@gnu.org>; Sat, 24 Mar 2007 23:33:55 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:from:to:cc:subject:date:message-id:mime-version:content-type:content-transfer-encoding:x-priority:x-msmail-priority:x-mailer:importance:x-mimeole;
	b=YzxEy5O4m3VHENh1C3oqcF6g7qRiA8Sg98eOtsDfFc3lIUn/vgvJmdCG6KcsWY9RaxSXXsW1Cz5zofY7eXFKxV5lN+gKAqRhBGl25D3iJv8wdhG9Nqtmk/I1GvXGuIE7o7pg/ETGrFYPPTEodlHSSBeCoaGREoiCrvvKShcX6mo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:from:to:cc:subject:date:message-id:mime-version:content-type:content-transfer-encoding:x-priority:x-msmail-priority:x-mailer:importance:x-mimeole;
	b=I2IPbo6tygl3hAU+X7QnrcHkriK2bLCid+AQUURhHHklvbNKkna6rP/g8+LAAp4m0P5NUbMM1IrjbQahrEua1Opmd2eg9FMkjATWzXYoq7Q49870tqWF7VW7rAb0puAJKOjWW7K17rOqlZ681Oas484J7FdoVV3FSw14FTXFEyg=
Received: by 10.66.232.9 with SMTP id e9mr9862902ugh.1174804435915;
	Sat, 24 Mar 2007 23:33:55 -0700 (PDT)
Received: from asinusaureus ( [83.53.133.65])
	by mx.google.com with ESMTP id x37sm5050862ugc.2007.03.24.23.33.53;
	Sat, 24 Mar 2007 23:33:54 -0700 (PDT)
From: "Ernest Sales" <ersaloz@gmail.com>
To: <okuji@enbug.org>
Date: Sun, 25 Mar 2007 08:33:52 +0200
Message-ID: <000001c76ea7$8fc6e940$2101a8c0@asinusaureus>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.6626
Importance: Normal
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.3028
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Cc: grub-devel@gnu.org
Subject: Re: I write a patch for Japanese NEC i386 old computers.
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
X-List-Received-Date: Sun, 25 Mar 2007 06:36:19 -0000

On Sun, 25 Mar 2007 00:00:32 +0100 Yoshinori K. Okuji wrote:

> I have a question about the naming. Is it usual to call the platform
"nec98"? 
> I don't know how it is called in Linux/PC98 or FreeBSD(98), but it should
be 
> named in a similar way, I guess.

AFAIK in FreeBSD it is known as pc98, see for instance:

http://www.freebsd.org/relnotes/6-STABLE/hardware/

...but you better check this is the architecture you mean.

Regards,
Ernest Sales

---------------------------------------------------------------
plain text emails preferred, cf http://expita.com/nomime.html



