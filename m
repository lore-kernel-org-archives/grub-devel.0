Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IfdSi-0002Ep-Hk
	for mharc-grub-devel@gnu.org; Wed, 10 Oct 2007 11:27:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IfdSg-0002C9-9O
	for grub-devel@gnu.org; Wed, 10 Oct 2007 11:27:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IfdSe-0002BC-Hi
	for grub-devel@gnu.org; Wed, 10 Oct 2007 11:27:01 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IfdSe-0002B9-CD
	for grub-devel@gnu.org; Wed, 10 Oct 2007 11:27:00 -0400
Received: from web28107.mail.ukl.yahoo.com ([217.146.182.127])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <myfreneticvisions-grub@yahoo.it>) id 1IfdSd-0001RL-SH
	for grub-devel@gnu.org; Wed, 10 Oct 2007 11:27:00 -0400
Received: (qmail 12318 invoked by uid 60001); 10 Oct 2007 15:26:58 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.it;
	h=X-YMail-OSG:Received:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID;
	b=WQdFJEahYvkdgifPcEvHnqp6xKY/dx4nOkNWDtKjrp019yYlxiYkJLh0Gmbx9pf7XAHRYT4DoisqU1WBkhR5HmCYovt3BOZ75BrFZnTDf3BMo/pyn7IdNcd3oa2aYJuON4FcHm8wq0wYO9wqwcSW48xTZPs05Mce5kINDNwI1io=;
X-YMail-OSG: 51x8RncVM1mHNeDESYi1BTPAnUAbhrj3S2kAx__.HaPI0Pz2s7Zv83mxoMjDbRcdMGZELRDYv8G5r16EQyGWP_7LhIqWrZSGMQ--
Received: from [82.84.85.180] by web28107.mail.ukl.yahoo.com via HTTP;
	Wed, 10 Oct 2007 17:26:58 CEST
Date: Wed, 10 Oct 2007 17:26:58 +0200 (CEST)
From: <myfreneticvisions-grub@yahoo.it>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <8a2a06bb0710100815g5facd8eeyf836034b8b450447@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1866380878-1192030018=:11464"
Content-Transfer-Encoding: 8bit
Message-ID: <738985.11464.qm@web28107.mail.ukl.yahoo.com>
X-Detected-Kernel: FreeBSD 4.7-5.2 (or MacOS X 10.2-10.4) (2)
Subject: help to understand grub steps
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
X-List-Received-Date: Wed, 10 Oct 2007 15:27:02 -0000

--0-1866380878-1192030018=:11464
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

hello everyone!
  i have a few questions about grub steps!
  i know that when i start the pc:
  1-the cpu loads the bios
  2-bios controls that every component is functional and loads the stage 1 that is stored in the MBR
  3-stage 1 loads the stage 2 that is stored somewhere in the hd
  4-stage 2 show to the user the Operating systems available and let the user select the one he wants, then it loads Kernel, initrd and other stuf related to the OS selected.
   
  these steps are right?
   
  i know that exists also a stage 1.5 placed after the bios step
   
  2-bios loads stage 1.5 when the stage 1 stored in MBR is not available (why not?), stage 1.5 is located exactly after the MBR and once loaded it reads and load the stage 2 and so on...
   
  is it right?
  tnx for your support!
  karmo

       
---------------------------------

---------------------------------
L'email della prossima generazione? Puoi averla con la nuova Yahoo! Mail
--0-1866380878-1192030018=:11464
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

<div>hello everyone!</div>  <div>i have a few questions about grub steps!</div>  <div>i know that when i start the pc:</div>  <div>1-the cpu loads the bios</div>  <div>2-bios controls that every component is functional and loads the stage 1 that is stored in the MBR</div>  <div>3-stage 1 loads the stage 2 that is stored somewhere in the hd</div>  <div>4-stage 2 show to the user the Operating systems available and let the user select the one he wants, then it loads Kernel, initrd and other stuf related to the OS selected.</div>  <div>&nbsp;</div>  <div>these steps are right?</div>  <div>&nbsp;</div>  <div>i know that exists also a stage 1.5 placed after the bios step</div>  <div>&nbsp;</div>  <div>2-bios loads stage 1.5 when the&nbsp;stage 1 stored in MBR is not available (why not?), stage 1.5 is located exactly after the MBR and once loaded it reads and load the stage 2 and so on...</div>  <div>&nbsp;</div>  <div>is it right?</div>  <div>tnx for your support!</div> 
 <div>karmo</div><p>&#32;



      <hr size=1><font face="Arial" size="2"><hr size=1><font face="Arial" size="2">L'email della prossima generazione? Puoi averla con la <a href="http://us.rd.yahoo.com/mail/it/taglines/hotmail/nowyoucan/nextgen/*http://it.docs.yahoo.com/nowyoucan.html">nuova Yahoo! Mail</a></font>
--0-1866380878-1192030018=:11464--


