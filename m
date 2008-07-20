Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKZaf-0005ew-Ta
	for mharc-grub-devel@gnu.org; Sun, 20 Jul 2008 10:08:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKZae-0005eT-LP
	for grub-devel@gnu.org; Sun, 20 Jul 2008 10:08:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKZad-0005dS-3n
	for grub-devel@gnu.org; Sun, 20 Jul 2008 10:08:43 -0400
Received: from [199.232.76.173] (port=34103 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKZac-0005dL-MV
	for grub-devel@gnu.org; Sun, 20 Jul 2008 10:08:42 -0400
Received: from moutng.kundenserver.de ([212.227.126.179]:61619)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KKZac-00047v-1e
	for grub-devel@gnu.org; Sun, 20 Jul 2008 10:08:42 -0400
Received: from fz (e180026197.adsl.alicedsl.de [85.180.26.197])
	by mrelayeu.kundenserver.de (node=mrelayeu0) with ESMTP (Nemesis)
	id 0MKwh2-1KKZab0KNO-00014K; Sun, 20 Jul 2008 16:08:41 +0200
Message-ID: <14EAA092C9DB4410B7C8247810BE775B@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <89CD688385DC46C0B8A1049A6C2B14F4@fz>
Date: Sun, 20 Jul 2008 16:08:24 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=response
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX1+M2OGchLYqFoGixItPJqodLy1vtKky7gDlTtu
	MlX1hbj25qUGfordP656PZkIfHfv6mmBFIz1U7h7CKD7m5eR07
	+FeBLrKPZSmzguFV0k4kKmKw8UzVCbk
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [PATCH] make assumed terminal width on cmd help dynamic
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
X-List-Received-Date: Sun, 20 Jul 2008 14:08:45 -0000

Felix Zielcke <fzielcke@z-51.de>


	* commands/help.c: Include <grub/term.h>.
	(TERM_WIDTH): Redefined to GRUB_TERM_WIDTH.

Thanks to Marco for the help.
I should have asked before, but i'm more a try and fail guy :) 


