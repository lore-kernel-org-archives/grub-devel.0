Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EXGPs-0003IB-MB
	for mharc-grub-devel@gnu.org; Wed, 02 Nov 2005 06:04:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EXGPl-0003Gs-4W
	for grub-devel@gnu.org; Wed, 02 Nov 2005 06:04:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EXGPg-0003FU-MK
	for grub-devel@gnu.org; Wed, 02 Nov 2005 06:04:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EXGPe-0003Ex-Tt
	for grub-devel@gnu.org; Wed, 02 Nov 2005 06:04:15 -0500
Received: from [193.144.10.34] (helo=relay2.udl.es)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EXGPe-0007b1-DZ
	for grub-devel@gnu.org; Wed, 02 Nov 2005 06:04:14 -0500
Received: from jupiter.udl.net (jupiter.udl.net [172.16.2.2])
	by relay2.udl.es (8.13.4/8.13.4) with ESMTP id jA2B3EOl027433
	for <grub-devel@gnu.org>; Wed, 2 Nov 2005 12:03:28 +0100
Received: from epssu-25 (eupsu_25 [172.16.3.205])
	by jupiter.udl.net (8.11.7p1+Sun/8.11.6) with ESMTP id jA2B24e09663
	for <grub-devel@gnu.org>; Wed, 2 Nov 2005 12:02:08 +0100 (MET)
Date: Wed, 02 Nov 2005 12:02:09 +0100
From: "adrian15" <adrian15@raulete.net>
To: grub-devel@gnu.org
In-Reply-To: <200511012129.jA1LT8Bq025717@dell01.dinaserver.com>
References: <200511012129.jA1LT8Bq025717@dell01.dinaserver.com>
Message-ID: <jbm.20051102120209.e524b89e@epssu-25>
X-Mailer: JBMail 3.2
X-Virus-Scanned: ClamAV 0.86.1/1157/Wed Nov  2 11:04:16 2005 on relay2.udl.es
X-Virus-Status: Clean
Subject: Re: [GRUB1] Accessibility: Add beep support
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
X-List-Received-Date: Wed, 02 Nov 2005 11:04:24 -0000

> Hi,
> 
> I know that no new feature are added to grub1, but this really small
> feature (it can be just implemented as "echo ^G") would be _much_ useful
> for blind people. Please see details on
> https://savannah.gnu.org/bugs/?func=detailitem&item_id=14661
> I proposed a patch adding an "echo" command:
> https://savannah.gnu.org/bugs/download.php?item_id=14661&item_file_id=30
> 77
> Could this be commited?
> 
> Regards,
> Samuel

Hi Samuel, if you happen to build a grub cdrom with this feature in it 
please send it to me or tell me an url to it.

I think that the beep thing should be easily OFF or ON.
Why don't you make a beep ON OFF command.


My idea for GSD would be default entry (in 5 seconds) activates beep and 
not default entry do not activates it. (Useful in Offices where there are a 
lot of people)


Then I could assign each GSD option a sound or something. Well, I'm not 
quite sure. Do you think GSD is useful for a blind person?

adrian15

GSD is found at http://adrian15.raulete.net/grub/




