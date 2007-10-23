Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IkGi0-0003Y8-CZ
	for mharc-grub-devel@gnu.org; Tue, 23 Oct 2007 06:10:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IkGhz-0003Wg-Id
	for grub-devel@gnu.org; Tue, 23 Oct 2007 06:09:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IkGhx-0003Tv-D6
	for grub-devel@gnu.org; Tue, 23 Oct 2007 06:09:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IkGhx-0003Ti-6Z
	for grub-devel@gnu.org; Tue, 23 Oct 2007 06:09:57 -0400
Received: from web28115.mail.ukl.yahoo.com ([217.146.182.135])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <myfreneticvisions-grub@yahoo.it>) id 1IkGhw-0007Dw-M7
	for grub-devel@gnu.org; Tue, 23 Oct 2007 06:09:57 -0400
Received: (qmail 40157 invoked by uid 60001); 23 Oct 2007 10:09:55 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.it;
	h=X-YMail-OSG:Received:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID;
	b=CHp/7TWEcH0tlKT1ZXLXYREpXNDvs//jEN30Q6woM/gFmFOMGZj7CRnsOA8GtJ9CdKgOVK+gmtJN6jlbCV051Npl+EzxAitjtlpNvWpPOfEBtxUYuVPZDsp1OUxDZ7tHJmxoxL6YGwGmAXWOc1PfjdTCm9piMGThI3642dhSMes=;
X-YMail-OSG: nUJJBgoVM1mK6YZznc.Mrpn_n7oZyXA.G1f5JaL82bKfAc9O4hesGdtJ90IPt21axZSVVuLcaIW2iIFLfdU8B08-
Received: from [149.132.177.66] by web28115.mail.ukl.yahoo.com via HTTP;
	Tue, 23 Oct 2007 12:09:55 CEST
Date: Tue, 23 Oct 2007 12:09:55 +0200 (CEST)
From: <myfreneticvisions-grub@yahoo.it>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <507931.10540.qm@web28104.mail.ukl.yahoo.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1118902811-1193134195=:39758"
Content-Transfer-Encoding: 8bit
Message-ID: <688281.39758.qm@web28115.mail.ukl.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.7-5.2 (or MacOS X
	10.2-10.4) (2)
Subject: help installing grub-ima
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
X-List-Received-Date: Tue, 23 Oct 2007 10:09:59 -0000

--0-1118902811-1193134195=:39758
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

hi
 i'm trying to install grub-ima, the grub patch that enable it to use the TPM chip in the bootstrap.
 i follow this guide
 
 http://trousers.sourceforge.net/wiki/view/Main/GrubSetupGuide?PHPSESSID=7a414e06e77e726b71e4b90ea7bce9d9
 
 an i have Fedora core 7
 
 i reached the point 2-2 ( i hop 2-1 because i think thta is not my case) and when i digit
   # autoreconf --install --force
 
 i have this output:
 
 docs/Makefile.am:30: `%'-style pattern rules are a GNU make extension
 docs/Makefile.am:33: `%'-style pattern rules are a GNU make extension
 docs/Makefile.am:36: `%'-style pattern rules are a GNU make extension
 docs/Makefile.am:3: compiling `kernel.c' with per-target flags requires `AM_PROG_CC_C_O' in `configure.ac'
 /usr/share/automake-1.10/am/depend2.am: am__fastdepCCAS does not appear in AM_CONDITIONAL
 /usr/share/automake-1.10/am/depend2.am:   The usual way to define `am__fastdepCCAS' is to add `AM_PROG_AS'
 /usr/share/automake-1.10/am/depend2.am:   to `configure.ac' and run `aclocal' and `autoconf' again.
 autoreconf: automake failed with exit status: 1
 
 which is the error?
 please help me!!
       
---------------------------------

---------------------------------
L'email della prossima generazione? Puoi averla con la nuova Yahoo! Mail
--0-1118902811-1193134195=:39758
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

hi<br> i'm trying to install grub-ima, the grub patch that enable it to use the TPM chip in the bootstrap.<br> i follow this guide<br> <br> <a href="http://trousers.sourceforge.net/wiki/view/Main/GrubSetupGuide?PHPSESSID=7a414e06e77e726b71e4b90ea7bce9d9" target="_blank">http://trousers.sourceforge.net/wiki/view/Main/GrubSetupGuide?PHPSESSID=7a414e06e77e726b71e4b90ea7bce9d9</a><br> <br> an i have Fedora core 7<br> <br> i reached the point 2-2 ( i hop 2-1 because i think thta is not my case) and when i digit<br>   # autoreconf --install --force<br> <br> i have this output:<br> <br> docs/Makefile.am:30: `%'-style pattern rules are a GNU make extension<br> docs/Makefile.am:33: `%'-style pattern rules are a GNU make extension<br> docs/Makefile.am:36: `%'-style pattern rules are a GNU make extension<br> docs/Makefile.am:3: compiling `kernel.c' with per-target flags requires `AM_PROG_CC_C_O' in `configure.ac'<br> /usr/share/automake-1.10/am/depend2.am: am__fastdepCCAS does not
 appear in AM_CONDITIONAL<br> /usr/share/automake-1.10/am/depend2.am:   The usual way to define `am__fastdepCCAS' is to add `AM_PROG_AS'<br> /usr/share/automake-1.10/am/depend2.am:   to `configure.ac' and run `aclocal' and `autoconf' again.<br> autoreconf: automake failed with exit status: 1<br> <br> which is the error?<br> please help me!!<p>&#32;



      <hr size=1><font face="Arial" size="2"><hr size=1><font face="Arial" size="2">L'email della prossima generazione? Puoi averla con la <a href="http://us.rd.yahoo.com/mail/it/taglines/hotmail/nowyoucan/nextgen/*http://it.docs.yahoo.com/nowyoucan.html">nuova Yahoo! Mail</a></font>
--0-1118902811-1193134195=:39758--


