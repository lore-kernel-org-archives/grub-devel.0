Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LMGvE-0006BM-TS
	for mharc-grub-devel@gnu.org; Mon, 12 Jan 2009 02:09:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LMGvC-00069c-SD
	for grub-devel@gnu.org; Mon, 12 Jan 2009 02:09:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LMGvB-000676-2d
	for grub-devel@gnu.org; Mon, 12 Jan 2009 02:09:14 -0500
Received: from [199.232.76.173] (port=40865 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LMGvA-00066r-Rp
	for grub-devel@gnu.org; Mon, 12 Jan 2009 02:09:12 -0500
Received: from an-out-0708.google.com ([209.85.132.240]:1174)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <yurmaillist@gmail.com>) id 1LMGvA-0006s5-Bo
	for grub-devel@gnu.org; Mon, 12 Jan 2009 02:09:12 -0500
Received: by an-out-0708.google.com with SMTP id c38so3437242ana.21
	for <grub-devel@gnu.org>; Sun, 11 Jan 2009 23:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=nO4MYCB9071JLl/cgOo42yaKVKgmwqRmpV5E5tnyQ7w=;
	b=Lg3+bJ/oZSPyEAQvGmmPjP1qdZ8O0m7hkAOh9KKE44nzp61Aqt60KJisPNEjyK3yix
	iIJrGZgZl3Y/A8o5Rx4vDpeO3HSojx/DW8nkJ751iAxmgovUALFux5Faza4B+MYAHxjL
	9N6yClWnbR51RK3esKX0uTvDmU6baBuEoxE/A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=cymfyPFR5nx/J95+zJCsOD3VOhqWFKEn5f11Fwdfw+gBW5/s+VnwuCLxby6VJKJnxH
	B6ss2a4yLOKLkjZbMUKNrpUdjl3HdtzBaxJ7SObXjVYhmoJA37FLZ/M20tYsVUKzsLvb
	a4PY+8UXJ6hibt6FbriLncUwvQTfVdbebpbe8=
Received: by 10.100.126.15 with SMTP id y15mr14977567anc.123.1231744150592;
	Sun, 11 Jan 2009 23:09:10 -0800 (PST)
Received: by 10.100.191.7 with HTTP; Sun, 11 Jan 2009 23:09:10 -0800 (PST)
Message-ID: <d9f575dc0901112309h6e1b2808n8548312aa2003df6@mail.gmail.com>
Date: Mon, 12 Jan 2009 15:09:10 +0800
From: "=?GB2312?B?uunT47b5?=" <yurmaillist@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_166759_23228044.1231744150589"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: trouble about trusted grub, help me please!!!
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
X-List-Received-Date: Mon, 12 Jan 2009 07:09:15 -0000

------=_Part_166759_23228044.1231744150589
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

hi,   I am trying to make trusted grub work (refer to
http://trousers.sourceforge.net/grub.html) in my linux system with kernel
2.6.27.10 and TPM chip 1.2, but i failed. What i had done is the following:

   (1) got the grub-0.27.patch from
http://trousers.sourceforge.net/grub.html
   (2) patch grub-0.27.patch into my grub-0.27.src.rpm source package
   (3) running "rpmbuild -bb  grub.spec"
   (4) running "rpm -Uvh grub-0.27.i386.tcg.rpm" and running "setup" command
in the GRUB shell
   (5) add the measure boot parameter such as "measure (hd0,6)/etc/fs"
   (6) lastly, reboot the system

   but the following error arised:

   "measure (hd0,6)/etc/fs" : Invalid argument.

   Could you tell me how to resolve the problem?

   xueyu.hong
   yuemaillist@gmail.com

------=_Part_166759_23228044.1231744150589
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

hi,<div>&nbsp;&nbsp; I am trying to make trusted grub work (refer to&nbsp;<a href="http://trousers.sourceforge.net/grub.html">http://trousers.sourceforge.net/grub.html</a>) in my linux system with kernel 2.6.27.10 and TPM chip 1.2, but i failed. What i had done is the following:</div>
<div><br></div><div>&nbsp;&nbsp; (1) got the grub-0.27.patch from&nbsp;<a href="http://trousers.sourceforge.net/grub.html">http://trousers.sourceforge.net/grub.html</a></div><div>&nbsp;&nbsp; (2) patch grub-0.27.patch into my grub-0.27.src.rpm source package</div>
<div>&nbsp;&nbsp; (3) running &quot;rpmbuild -bb &nbsp;grub.spec&quot;</div><div>&nbsp;&nbsp; (4) running &quot;rpm -Uvh grub-0.27.i386.tcg.rpm&quot; and running &quot;setup&quot; command in the GRUB shell</div><div>&nbsp;&nbsp; (5) add the measure boot parameter such as &quot;measure (hd0,6)/etc/fs&quot;&nbsp;</div>
<div>&nbsp;&nbsp; (6) lastly, reboot the system</div><div><br></div><div>&nbsp;&nbsp; but the following error arised:</div><div><br></div><div>&nbsp;&nbsp; &quot;measure (hd0,6)/etc/fs&quot; : Invalid argument.</div><div><br></div><div>&nbsp;&nbsp; Could you tell me how to resolve the problem?</div>
<div><br></div><div>&nbsp;&nbsp; xueyu.hong</div><div>&nbsp;&nbsp; <a href="mailto:yuemaillist@gmail.com">yuemaillist@gmail.com</a></div><div><br></div><div><br></div><div>&nbsp;&nbsp;</div><div><br></div>

------=_Part_166759_23228044.1231744150589--


