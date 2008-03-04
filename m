Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JWMPc-0001gv-55
	for mharc-grub-devel@gnu.org; Mon, 03 Mar 2008 20:57:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JWMPa-0001fZ-D7
	for grub-devel@gnu.org; Mon, 03 Mar 2008 20:57:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JWMPY-0001dO-PZ
	for grub-devel@gnu.org; Mon, 03 Mar 2008 20:57:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JWMPY-0001d1-JU
	for grub-devel@gnu.org; Mon, 03 Mar 2008 20:57:44 -0500
Received: from wx-out-0506.google.com ([66.249.82.237])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kalamatee@gmail.com>) id 1JWMPY-0001TA-5E
	for grub-devel@gnu.org; Mon, 03 Mar 2008 20:57:44 -0500
Received: by wx-out-0506.google.com with SMTP id s7so532402wxc.24
	for <grub-devel@gnu.org>; Mon, 03 Mar 2008 17:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	bh=IUdpXpOE0nb5ViYdGqFibUvfkAQipNaKqC5ZWPJfSR4=;
	b=IWFiJTMhFcxfMnDLx/A2xi2WVsa1MnxcHE8ZBSQwmgxxZTt1AoDOjylDsNSGI7fDrLJ0LqGXykSdbfGeIHPYehvDlDJ29xzgpisGCD1DuLgjB3o4uhPEY4cUjk7AF+OcAYJsNoXn1+hW/14ZkCYF+Cn4VS5CenCUg8wT/yPMAcM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=wzS5l0nzsfKWqkq6b/sYILlDnIu7aDatmyy+l5M1KXzchvEHTLaQtwLAm/fgzW18kOEqMM38KEtQFpAiYgUc+s4H0EnpzyckrSIJ6bjAHIK0e5hj5Xo7A9odL9otLXzUdJV/jRS4EquMk0NLvRlzwitJnRlUQUUHY1wxUK6iX/c=
Received: by 10.100.202.9 with SMTP id z9mr781272anf.115.1204595861720;
	Mon, 03 Mar 2008 17:57:41 -0800 (PST)
Received: by 10.70.16.20 with HTTP; Mon, 3 Mar 2008 17:57:41 -0800 (PST)
Message-ID: <5cc84b460803031757u70e7d967ve550969c438b91bf@mail.gmail.com>
Date: Tue, 4 Mar 2008 01:57:41 +0000
From: Kalamatee <kalamatee@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <5cc84b460801281910v5fb8ac79pda9491c57b5cc585@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_15129_2642194.1204595861730"
References: <5cc84b460801281910v5fb8ac79pda9491c57b5cc585@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: eltorito support ..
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
X-List-Received-Date: Tue, 04 Mar 2008 01:57:46 -0000

------=_Part_15129_2642194.1204595861730
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

 Im not having much joy testing the eltorito support ATM.

Ive made the image using grub-mkimage, then used cat to merge the
cdboot.imgwith the core file generated using grub-mkimage, and
generated an iso with
this file but when trying to boot it the following is displayed ..


http://s175.photobucket.com/albums/w131/Kalamatee/AROS64/?action=view&current=x86_64-grub2cd.jpg

Any ideas?

------=_Part_15129_2642194.1204595861730
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div>
<div>Im not having much joy testing the eltorito support ATM.</div>
<div>&nbsp;</div>
<div>Ive made the image using grub-mkimage, then used cat to merge the cdboot.img with the core file generated using grub-mkimage, and generated an iso with this file but when trying to boot it the following is displayed ..</div>

<div>&nbsp;</div>
<div>
<div><a href="http://s175.photobucket.com/albums/w131/Kalamatee/AROS64/?action=view&amp;current=x86_64-grub2cd.jpg">http://s175.photobucket.com/albums/w131/Kalamatee/AROS64/?action=view&amp;current=x86_64-grub2cd.jpg</a></div>

<div>&nbsp;</div>
<div>Any ideas?</div></div></div>

------=_Part_15129_2642194.1204595861730--


