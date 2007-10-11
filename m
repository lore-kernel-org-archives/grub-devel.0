Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IfsqA-0000nY-Bb
	for mharc-grub-devel@gnu.org; Thu, 11 Oct 2007 03:52:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ifsq8-0000l5-MV
	for grub-devel@gnu.org; Thu, 11 Oct 2007 03:52:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ifsq7-0000jj-UH
	for grub-devel@gnu.org; Thu, 11 Oct 2007 03:52:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ifsq7-0000jX-NB
	for grub-devel@gnu.org; Thu, 11 Oct 2007 03:52:15 -0400
Received: from web28109.mail.ukl.yahoo.com ([217.146.182.129])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <myfreneticvisions-grub@yahoo.it>) id 1Ifsq7-0004K4-2T
	for grub-devel@gnu.org; Thu, 11 Oct 2007 03:52:15 -0400
Received: (qmail 6328 invoked by uid 60001); 11 Oct 2007 07:25:33 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.it;
	h=X-YMail-OSG:Received:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID;
	b=zM6UpFObaGMwP16cK0CYrYRtGL+/U3JzdFAED58OlKx13hPNNZkTcqUSAthkEKf5mLZjHDt+yEHsjWCr23LrQ/F2b1AU9/DCh8SAumDczvvFvAoCQqQl/aP90/FGT2MBJUjz+wZADybtxaDBDoz90rZSO8DBSEfB6rxcE9GsrYg=;
X-YMail-OSG: LKIgY0gVM1laBjDC0kyGLOuVmYRx5S4NQjGGdtT.KJrX4cuDUVMEdEj7SGYDhtbGnJu0rSKbWMDcKVFTfd2HOU4GD3ICQ2SWeA--
Received: from [149.132.177.66] by web28109.mail.ukl.yahoo.com via HTTP;
	Thu, 11 Oct 2007 09:25:33 CEST
Date: Thu, 11 Oct 2007 09:25:33 +0200 (CEST)
From: <myfreneticvisions-grub@yahoo.it>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <470CF323.5000109@draigBrady.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-326099634-1192087533=:5471"
Content-Transfer-Encoding: 8bit
Message-ID: <818268.5471.qm@web28109.mail.ukl.yahoo.com>
X-Detected-Kernel: FreeBSD 4.7-5.2 (or MacOS X 10.2-10.4) (2)
Subject: Re: help to understand grub steps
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
X-List-Received-Date: Thu, 11 Oct 2007 07:52:17 -0000

--0-326099634-1192087533=:5471
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

hi Pàdraig!
tnx for your answer! your link it's very useful!
but now i have other questions:
why does bios need to load first stage 1 in the mbr?can't it load directly stage 1.5 since it knows where is the boot filesystems?


Pádraig Brady <P@draigBrady.com> ha scritto: myfreneticvisions-grub@yahoo.it wrote:
> hello everyone!
> i have a few questions about grub steps!
> i know that when i start the pc:
> 1-the cpu loads the bios
> 2-bios controls that every component is functional and loads the stage 1
> that is stored in the MBR
> 3-stage 1 loads the stage 2 that is stored somewhere in the hd
> 4-stage 2 show to the user the Operating systems available and let the
> user select the one he wants, then it loads Kernel, initrd and other
> stuf related to the OS selected.
>  
> these steps are right?
>  
> i know that exists also a stage 1.5 placed after the bios step
>  
> 2-bios loads stage 1.5 when the stage 1 stored in MBR is not available
> (why not?), stage 1.5 is located exactly after the MBR and once loaded
> it reads and load the stage 2 and so on...
>  
> is it right?

This might help:
http://www.pixelbeat.org/docs/disk/

Pádraig.


_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://lists.gnu.org/mailman/listinfo/grub-devel


       
---------------------------------

---------------------------------
L'email della prossima generazione? Puoi averla con la nuova Yahoo! Mail
--0-326099634-1192087533=:5471
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

hi Pàdraig!<br>tnx for your answer! your link it's very useful!<br>but now i have other questions:<br>why does bios need to load first stage 1 in the mbr?can't it load directly stage 1.5 since it knows where is the boot filesystems?<br><br><br><b><i>Pádraig Brady &lt;P@draigBrady.com&gt;</i></b> ha scritto:<blockquote class="replbq" style="border-left: 2px solid rgb(16, 16, 255); margin-left: 5px; padding-left: 5px;"> myfreneticvisions-grub@yahoo.it wrote:<br>&gt; hello everyone!<br>&gt; i have a few questions about grub steps!<br>&gt; i know that when i start the pc:<br>&gt; 1-the cpu loads the bios<br>&gt; 2-bios controls that every component is functional and loads the stage 1<br>&gt; that is stored in the MBR<br>&gt; 3-stage 1 loads the stage 2 that is stored somewhere in the hd<br>&gt; 4-stage 2 show to the user the Operating systems available and let the<br>&gt; user select the one he wants, then it loads Kernel, initrd and other<br>&gt; stuf related to the OS
 selected.<br>&gt;  <br>&gt; these steps are right?<br>&gt;  <br>&gt; i know that exists also a stage 1.5 placed after the bios step<br>&gt;  <br>&gt; 2-bios loads stage 1.5 when the stage 1 stored in MBR is not available<br>&gt; (why not?), stage 1.5 is located exactly after the MBR and once loaded<br>&gt; it reads and load the stage 2 and so on...<br>&gt;  <br>&gt; is it right?<br><br>This might help:<br>http://www.pixelbeat.org/docs/disk/<br><br>Pádraig.<br><br><br>_______________________________________________<br>Grub-devel mailing list<br>Grub-devel@gnu.org<br>http://lists.gnu.org/mailman/listinfo/grub-devel<br></blockquote><br><p>&#32;



      <hr size=1><font face="Arial" size="2"><hr size=1><font face="Arial" size="2">L'email della prossima generazione? Puoi averla con la <a href="http://us.rd.yahoo.com/mail/it/taglines/hotmail/nowyoucan/nextgen/*http://it.docs.yahoo.com/nowyoucan.html">nuova Yahoo! Mail</a></font>
--0-326099634-1192087533=:5471--


