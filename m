Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IpX1k-0000zr-KJ
	for mharc-grub-devel@gnu.org; Tue, 06 Nov 2007 17:36:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IpX1j-0000xe-0h
	for grub-devel@gnu.org; Tue, 06 Nov 2007 17:36:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IpX1h-0000ui-Ef
	for grub-devel@gnu.org; Tue, 06 Nov 2007 17:36:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IpX1h-0000uX-BW
	for grub-devel@gnu.org; Tue, 06 Nov 2007 17:36:05 -0500
Received: from ug-out-1314.google.com ([66.249.92.169])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <dithia@gmail.com>) id 1IpWr9-0001f8-OE
	for grub-devel@gnu.org; Tue, 06 Nov 2007 17:25:12 -0500
Received: by ug-out-1314.google.com with SMTP id a2so31234ugf
	for <grub-devel@gnu.org>; Tue, 06 Nov 2007 14:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=wgjBBUDXJiUNJNQS0PcYsLNsQQQ9yzEsqrElm5li6G8=;
	b=UEMrmDXuJk7R+wAp20ZcmPs0uKbS2G4FDYFSR/O+5CQEljNDQwNaZTauXNAiEvkgggDQ7DIcw2X2Ch0N9GBb/2Iaq046iOWxXYSmkG82NRrIzUEfzgFe+3b345LNm+VCTRXjgjiHUbnh5SBaYxPC/8S0FisIPk1d84ICbrrOw3I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=mOKstR4lZm0v5KXkI5u4fTyOZsd5jlt/mhpGKvkuwCmLP+d45m6P2GVa3Yp6wCU7UqSaApeHQYiyd6OwalVVEMQq8I7ypvH11yl0Xg2Mc4v6YagHZwsolAZlZsxSqoX7L6rNvJfUfLAt4J60WHYB/Af5SD/HQu9AcGKH9GerbXo=
Received: by 10.142.104.9 with SMTP id b9mr1052886wfc.1194387906322;
	Tue, 06 Nov 2007 14:25:06 -0800 (PST)
Received: by 10.142.170.15 with HTTP; Tue, 6 Nov 2007 14:25:06 -0800 (PST)
Message-ID: <816e7d420711061425m51df554fx308c6419f57959f9@mail.gmail.com>
Date: Tue, 6 Nov 2007 16:25:06 -0600
From: "Heath S" <dithia@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_22311_11272061.1194387906321"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: GRUB/GRUB2 and gzip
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
X-List-Received-Date: Tue, 06 Nov 2007 22:36:07 -0000

------=_Part_22311_11272061.1194387906321
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

The GRUB legacy manual states:

 Support automatic decompression

Can decompress files which were compressed by gzip. This function is both
automatic and transparent to the user (i.e. all functions operate upon the
uncompressed contents of the specified files). This greatly reduces a file
size and loading time, a particularly great benefit for floppies.

It is conceivable that some kernel modules should be loaded in a compressed
state, so a different module-loading command can be specified to avoid
uncompressing the modules.

I'm sure GRUB2 will support this and I know GRUB legacy does. My question is
what version of gzip is this compatible with? I'm not familiar with all of
the gzip versions and the impact of changes therein but how are these
changes handled by GRUB/GRUB2? Does GRUB/GRUB2 have its own way of
uncompressing the kernel image that is independent of the gzip version?



Thanks for your help in advance.

------=_Part_22311_11272061.1194387906321
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<p class="MsoNormal"><font face="Arial" size="2"><span style="font-size: 10pt; font-family: Arial;">The GRUB legacy manual 
states:</span></font></p>

<p class="MsoNormal"><font face="Times New Roman" size="3"><span style="font-size: 10pt; font-family: Arial;">&nbsp;</span><span style="font-size: 12pt;">Support automatic 
decompression</span></font></p>
<p class="MsoNormal" style="margin-left: 0.5in;"><font face="Times New Roman" size="3"><span style="font-size: 12pt;">Can decompress files which were compressed 
by </span></font><span class="command"><font face="Courier New"><span style="font-family: &#39;Courier New&#39;;">gzip</span></font></span>. This function is 
both automatic and transparent to the user (i.e. all functions operate upon the 
uncompressed contents of the specified files). This greatly reduces a file size 
and loading time, a particularly great benefit for floppies.<a name="fnd-1"></a></p>
<p style="margin-left: 0.5in;"><font face="Times New Roman" size="3"><span style="font-size: 12pt;">It is conceivable that some kernel modules should be 
loaded in a compressed state, so a different module-loading command can be 
specified to avoid uncompressing the modules. </span></font></p>
<p class="MsoNormal"><font face="Arial" size="2"><span style="font-size: 10pt; font-family: Arial;">I'm sure GRUB2 will support this and 
I know GRUB legacy does. My question is what version of gzip is this compatible 
with? I'm not familiar with all of the gzip versions and the impact of changes 
therein but how are these changes handled by GRUB/GRUB2? Does GRUB/GRUB2 have 
its own way of uncompressing the kernel image that is independent of the gzip 
version?</span></font></p>
<p class="MsoNormal"><font face="Arial" size="2"><span style="font-size: 10pt; font-family: Arial;">&nbsp;</span></font></p>
<p class="MsoNormal"><font face="Arial" size="2"><span style="font-size: 10pt; font-family: Arial;">Thanks for your help in 
advance.</span></font></p><br><p class="MsoNormal"><br></p>

------=_Part_22311_11272061.1194387906321--


