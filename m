Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KpBJP-0001Wx-Ru
	for mharc-grub-devel@gnu.org; Sun, 12 Oct 2008 20:29:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KpBJO-0001Ws-LC
	for grub-devel@gnu.org; Sun, 12 Oct 2008 20:29:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KpBJM-0001WF-0o
	for grub-devel@gnu.org; Sun, 12 Oct 2008 20:29:25 -0400
Received: from [199.232.76.173] (port=42097 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KpBJL-0001W4-Ou
	for grub-devel@gnu.org; Sun, 12 Oct 2008 20:29:23 -0400
Received: from wf-out-1314.google.com ([209.85.200.173]:3040)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jdshewey@gmail.com>) id 1KpBJL-0001CX-UC
	for grub-devel@gnu.org; Sun, 12 Oct 2008 20:29:24 -0400
Received: by wf-out-1314.google.com with SMTP id 28so1663089wfc.24
	for <grub-devel@gnu.org>; Sun, 12 Oct 2008 17:29:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=QQKcUUIHr4iXB+pbk4bsTJgSUBb0fS+dWMfyz8rACqA=;
	b=A5oQwP/LYghc15PoFwbyHecFMM8BerZqSEfwTQjhK1mutb1jhfyy9rRSdtg58f0F+5
	rQ5zzQJX6skGfllS2X/WdyQopcp7CrGK5wOiAFpOsspfaKt9YDWcPoajSdrJJ3dwEzek
	yLTkxVsGAbZHt36U8Q8v1gzdZR70WEI4bsM6Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=ZKx/Lw5fRlhIIze4pWfK+SESRARldrYSqAFVXReexKjTHhtBwpGZhtYwYcCxlKqcm6
	mlSpSjcpr2jKgeqf+nmYYNJgLqj0id+vwfKn4rQMQGpZKuo8hXVEW7x4LTH4Qaaj2Xng
	h2JizfUPe0c1i2BaiHPtjN93iKC+2NGo9DPvg=
Received: by 10.142.107.5 with SMTP id f5mr2246217wfc.210.1223857761852;
	Sun, 12 Oct 2008 17:29:21 -0700 (PDT)
Received: by 10.142.232.18 with HTTP; Sun, 12 Oct 2008 17:29:21 -0700 (PDT)
Message-ID: <da3a2a260810121729w426ab386r1f6c4d1f320cee1f@mail.gmail.com>
Date: Sun, 12 Oct 2008 20:29:21 -0400
From: "James Shewey" <jdshewey@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_98916_18098217.1223857761843"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Problem in configure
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
X-List-Received-Date: Mon, 13 Oct 2008 00:29:26 -0000

------=_Part_98916_18098217.1223857761843
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

I believe that line 6938, which reads:

if test "x$grub_cv_prog_target_cc" = xno; then

May contain an error. Perhaps this should read

if test "$grub_cv_prog_target_cc" = xno; then

or

if test "$grub_cv_prog_target_cc" = no; then

?

-James

------=_Part_98916_18098217.1223857761843
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div dir="ltr">I believe that line 6938, which reads:<br><br>if test &quot;x$grub_cv_prog_target_cc&quot; = xno; then<br><br>May contain an error. Perhaps this should read<br><br>if test &quot;$grub_cv_prog_target_cc&quot; = xno; then<br>
<br>or<br><br>if test &quot;$grub_cv_prog_target_cc&quot; = no; then<br><br>?<br><br>-James<br>
<br><br><br></div>

------=_Part_98916_18098217.1223857761843--


