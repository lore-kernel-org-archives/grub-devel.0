Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F3Vgr-00065M-OM
	for mharc-grub-devel@gnu.org; Mon, 30 Jan 2006 04:51:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F3Vgo-00063s-A9
	for grub-devel@gnu.org; Mon, 30 Jan 2006 04:51:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F3Vgn-00063H-4y
	for grub-devel@gnu.org; Mon, 30 Jan 2006 04:51:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F3Vgm-000637-Op
	for grub-devel@gnu.org; Mon, 30 Jan 2006 04:51:12 -0500
Received: from [195.1.75.6] (helo=mx3.nhn.no)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F3Vf4-00008C-80
	for grub-devel@gnu.org; Mon, 30 Jan 2006 04:49:26 -0500
Received: from localhost (localhost [127.0.0.1])
	by mx3.nhn.no (Postfix) with ESMTP id D269A106
	for <grub-devel@gnu.org>; Mon, 30 Jan 2006 10:48:05 +0100 (CET)
Received: from mx3.nhn.no ([127.0.0.1])
	by localhost (mx3.nhn.no [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 14058-36 for <grub-devel@gnu.org>;
	Mon, 30 Jan 2006 10:48:04 +0100 (CET)
Received: from mail.nhn.no (mandarin.nhn.no [172.21.1.45])
	by mx3.nhn.no (Postfix) with ESMTP id 5E3DA145
	for <grub-devel@gnu.org>; Mon, 30 Jan 2006 10:48:04 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by mail.nhn.no (Postfix) with ESMTP id 4E10914CB56
	for <grub-devel@gnu.org>; Mon, 30 Jan 2006 10:48:04 +0100 (CET)
Received: from mail.nhn.no ([127.0.0.1])
	by localhost (mandarin.nhn.no [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 28183-16 for <grub-devel@gnu.org>;
	Mon, 30 Jan 2006 10:48:04 +0100 (CET)
Received: from haakon.nhn.no (haakon.nhn.no [172.21.8.216])
	by mail.nhn.no (Postfix) with ESMTP id 331BB14CB55
	for <grub-devel@gnu.org>; Mon, 30 Jan 2006 10:48:04 +0100 (CET)
From: Haakon Meland Eriksen <haakon@nhn.no>
To: grub-devel@gnu.org
User-Agent: KMail/1.9.1
MIME-Version: 1.0
Content-Disposition: inline
X-Length: 1348
X-UID: 2053
Date: Mon, 30 Jan 2006 10:46:39 +0100
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Message-Id: <200601301046.39387.haakon@nhn.no>
X-Virus-Scanned: amavisd-new at nhn.no
X-Virus-Scanned: amavisd-new at nhn.no
Subject: Curious about GRUB and EFI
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
X-List-Received-Date: Mon, 30 Jan 2006 09:51:15 -0000

Hi, everyone!

I'm sorry if this is the wrong forum, I'll leave shortly, as I'm not a 
developer. However, you are the most knowledgable people about the subject, 
so I thought it best to ask you. 

The BIOS seems to becoming obsolete, if this presentation from Intel about the 
Extensible Firmware Interface is anything to go by:

ftp://download.intel.com/technology/efi/docs/pdfs/IDF04linux_EFIS005.pdf

It shows that HP has developed ELILO - EFI Linux Loader, a native EFI 
application. The home page is http://elilo.sourceforge.net/, and it is 
licensed under the GNU GPL. 

Is the GRUB2 development team implementing/planning to do make GRUB2 EFI 
compatible? If so, what is your current status and future plans? Is EFI an 
Intel proprietary solution, or is it an open standard?

Yours sincerely,
Haakon Meland Eriksen





 


