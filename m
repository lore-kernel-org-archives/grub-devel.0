Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IdQUg-00016B-L3
	for mharc-grub-devel@gnu.org; Thu, 04 Oct 2007 09:11:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IdQUe-00015U-Mv
	for grub-devel@gnu.org; Thu, 04 Oct 2007 09:11:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IdQUd-00014I-Ah
	for grub-devel@gnu.org; Thu, 04 Oct 2007 09:11:55 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IdQUd-000146-2q
	for grub-devel@gnu.org; Thu, 04 Oct 2007 09:11:55 -0400
Received: from web28104.mail.ukl.yahoo.com ([217.146.182.124])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <myfreneticvisions-grub@yahoo.it>) id 1IdQUc-0001gb-G2
	for grub-devel@gnu.org; Thu, 04 Oct 2007 09:11:54 -0400
Received: (qmail 10547 invoked by uid 60001); 4 Oct 2007 13:11:53 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.it;
	h=X-YMail-OSG:Received:Date:From:Reply-To:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID;
	b=5aKI6F4l+gwy96fhKjAPi71V5k1Xc17n64pLlX8V08uCc5+vNG17WCj7RSTACUXJxGKcprlvBzjFiQlnDmrmsxaMWlVvbpNiQs2tRhy6a7TSG4uYuU/K+wY/rTPulKOi3btu6cDYwtSbI91m7NTT3dlRQoUDS5vGDmd0VwyD2Tw=;
X-YMail-OSG: 5L.BRsQVM1kmgn5bpNrSHy2LDKo_emYHb4VdLdb0hKbfc5aqgG75eFf0Rh4UQ_fD2dGH3oyydJ0pO.Spi8WVQDMyBryTCQhzXA--
Received: from [149.132.177.66] by web28104.mail.ukl.yahoo.com via HTTP;
	Thu, 04 Oct 2007 15:11:53 CEST
Date: Thu, 4 Oct 2007 15:11:53 +0200 (CEST)
From: <myfreneticvisions-grub@yahoo.it>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-726643325-1191503513=:10540"
Content-Transfer-Encoding: 8bit
Message-ID: <507931.10540.qm@web28104.mail.ukl.yahoo.com>
X-Detected-Kernel: FreeBSD 4.7-5.2 (or MacOS X 10.2-10.4) (2)
Subject: how does trusted grub work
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
X-List-Received-Date: Thu, 04 Oct 2007 13:11:57 -0000

--0-726643325-1191503513=:10540
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

hello everyone

i don't know if this is the better place to post my question...whatever..i try...

i'm studying the TPM chip in the Trusted/Secure  boot for my stage!
i red some pages from

https://prosec.trust.rub.de/trusted_grub_details.html#howdoesitwork

 about implementation of trusted grub and i think that that is what i'm looking for!
i have few question to you about how does it works and how i have to use it!
i am using Kubuntu, i have grub loader and the Intel Tpm chip version 1.2.
the chip has already an Endorsement Key so i don't have to create it!

1st list of questions:
the steps of your trusted grub are:

-after the reset, the processor loades the bios(question: in this step,does the cpu calls the tpm to measure the bios?? )

-bios execute the POST (Power On Self Test) to ensure that every components are ok, then measures the first part of grub, the stage 1 in the Master boot Of record, (question: is the bios to call it or is the TPM that in the first step controls the stage 1 after the bios measurement ??)if it has the same digest as the one stored in the pcr 4 it passes the test, so the bios loades it and transfer the execution to it

-the stage 1 measures the digest of stage  part 1 (why the stage 2 has two parts? i don't understand..) stored somewhere in the hard disk and if it is the same of the one stored in PCR 8 it passes the test and load it

-the stage 2 part 1 measures the stage 2 part 2 and if it pass the test it will be loaded and transfer the control to it

-stage 2 part 2 shows the different O.S. installed and let the user to select what he wants to load, after that it measures the sha1 of kernel of the selected S.O. with its initrd and modules (all together right?) and if it is the same of the one stored in PCR 14 it transfer control to the O.S.

-optional: stage 2 can measures the sha1 of some files that i need to be trusted (example: /etc/passwd) and it compares the digest with the one stored in PCR 13 (and if i have more than 1 file it compares the digest of all files together with the one present in some PCR..which one? ) 

-trusted grub has finished
    
all these steps are repeated always at every boot?
when does TPM ask the PubEk? and how does it use it? it uses to encrypt the sha1 result that is sent to the tpm? if so...the TPM decrypt the sha1 and compares it to the one that it has stored previously? what does it return? how Trusted grub understand that it's all ok?

how i have to store the sha1 of stage1, stage2 part1 part2 and so on.. in PCRs? when i have to do it? in the O.S. loaded with some application that can comunicate with the TPM to set up it?

i tried to install yout patch but i have the gcc 4.1 and the 3.4 installed, i red that i need the 3.X ... so... how i can use the gcc version 3.X?

that's all...

please...help me...

       
---------------------------------

---------------------------------
L'email della prossima generazione? Puoi averla con la nuova Yahoo! Mail
--0-726643325-1191503513=:10540
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

hello everyone<br><br>i don't know if this is the better place to post my question...whatever..i try...<br><br>i'm studying the TPM chip in the Trusted/Secure&nbsp; boot for my stage!<br>i red some pages from<br><br>https://prosec.trust.rub.de/trusted_grub_details.html#howdoesitwork<br><br>&nbsp;about implementation of trusted grub and i think that that is what i'm looking for!<br>i have few question to you about how does it works and how i have to use it!<br>i am using Kubuntu, i have grub loader and the Intel Tpm chip version 1.2.<br>the chip has already an Endorsement Key so i don't have to create it!<br><br>1st list of questions:<br>the steps of your trusted grub are:<br><br>-after the reset, the processor loades the bios(question: in this step,does the cpu calls the tpm to measure the bios?? )<br><br>-bios execute the POST (Power On Self Test) to ensure that every components are ok, then measures the first part of grub, the stage 1 in the Master boot Of record,
 (question: is the bios to call it or is the TPM that in the first step controls the stage 1 after the bios measurement ??)if it has the same digest as the one stored in the pcr 4 it passes the test, so the bios loades it and transfer the execution to it<br><br>-the stage 1 measures the digest of stage&nbsp; part 1 (why the stage 2 has two parts? i don't understand..) stored somewhere in the hard disk and if it is the same of the one stored in PCR 8 it passes the test and load it<br><br>-the stage 2 part 1 measures the stage 2 part 2 and if it pass the test it will be loaded and transfer the control to it<br><br>-stage 2 part 2 shows the different O.S. installed and let the user to select what he wants to load, after that it measures the sha1 of kernel of the selected S.O. with its initrd and modules (all together right?) and if it is the same of the one stored in PCR 14 it transfer control to the O.S.<br><br>-optional: stage 2 can measures the sha1 of some files that i
 need to be trusted (example: /etc/passwd) and it compares the digest with the one stored in PCR 13 (and if i have more than 1 file it compares the digest of all files together with the one present in some PCR..which one? ) <br><br>-trusted grub has finished<br>&nbsp;&nbsp;&nbsp; <br>all these steps are repeated always at every boot?<br>when does TPM ask the PubEk? and how does it use it? it uses to encrypt the sha1 result that is sent to the tpm? if so...the TPM decrypt the sha1 and compares it to the one that it has stored previously? what does it return? how Trusted grub understand that it's all ok?<br><br>how i have to store the sha1 of stage1, stage2 part1 part2 and so on.. in PCRs? when i have to do it? in the O.S. loaded with some application that can comunicate with the TPM to set up it?<br><br>i tried to install yout patch but i have the gcc 4.1 and the 3.4 installed, i red that i need the 3.X ... so... how i can use the gcc version 3.X?<br><br>that's
 all...<br><br>please...help me...<br><p>&#32;



      <hr size=1><font face="Arial" size="2"><hr size=1><font face="Arial" size="2">L'email della prossima generazione? Puoi averla con la <a href="http://us.rd.yahoo.com/mail/it/taglines/hotmail/nowyoucan/nextgen/*http://it.docs.yahoo.com/nowyoucan.html">nuova Yahoo! Mail</a></font>
--0-726643325-1191503513=:10540--


