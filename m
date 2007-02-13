Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HH6I5-0001ws-TT
	for mharc-grub-devel@gnu.org; Tue, 13 Feb 2007 17:38:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HH6I4-0001wm-Ek
	for grub-devel@gnu.org; Tue, 13 Feb 2007 17:38:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HH6I2-0001wa-Ow
	for grub-devel@gnu.org; Tue, 13 Feb 2007 17:38:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HH6I2-0001wX-KG
	for grub-devel@gnu.org; Tue, 13 Feb 2007 17:38:22 -0500
Received: from nf-out-0910.google.com ([64.233.182.191])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HH6I2-0004xk-8q
	for grub-devel@gnu.org; Tue, 13 Feb 2007 17:38:22 -0500
Received: by nf-out-0910.google.com with SMTP id h2so502534nfe
	for <grub-devel@gnu.org>; Tue, 13 Feb 2007 14:38:21 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=umT3WvJ8fNnQkKHvjg27WAbiT7PoVqKYLWagwhHdOk0SN/BAKGNmR9+DC9Jlx+nOY2tUtxRb+m3VtelZlx+4kQvQHxKfnedBqWPRjlaHgHmcLvFwdc9J1Mq26hpPTiI4IAYVJPx3K1uxKeOd9l2RHa4chjvuvI4Pyzcwh7tdjww=
Received: by 10.82.113.6 with SMTP id l6mr12202250buc.1171406300196;
	Tue, 13 Feb 2007 14:38:20 -0800 (PST)
Received: by 10.82.107.20 with HTTP; Tue, 13 Feb 2007 14:38:20 -0800 (PST)
Message-ID: <aaf291150702131438g37a8f250g888f10f2601956fb@mail.gmail.com>
Date: Tue, 13 Feb 2007 17:38:20 -0500
From: "Jason Morganson" <jmorganson@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_126349_20103914.1171406300170"
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: External library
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
X-List-Received-Date: Tue, 13 Feb 2007 22:38:24 -0000

------=_Part_126349_20103914.1171406300170
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello all,

I was wondering what the group thinks about the use of external libraries in
GRUB. Is is acceptable to add this kind of dependency? Would it be alright
to say... add a configure option to compile in support for the Freetype
library? If so what is the proper way that you would like this to be done,
are conditional code blocks enough isolation of the outside code? Also, is
it possible to do initialization in the GRUB_MOD_INIT macro or is there a
better place to do this? I look forward to helping out in any way that I
can. If you could give me a little direction so that I implement in the
manner that you want it done it would be appreciated. Thank you for your
time.

Regards,
Jason Morganson

------=_Part_126349_20103914.1171406300170
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello all,<br><br>I was wondering what the group thinks about the use of external libraries in GRUB. Is is acceptable to add this kind of dependency? Would it be alright to say... add a configure option to compile in support for the Freetype library? If so what is the proper way that you would like this to be done, are conditional code blocks enough isolation of the outside code? Also, is it possible to do initialization in the GRUB_MOD_INIT macro or is there a better place to do this? I look forward to helping out in any way that I can. If you could give me a little direction so that I implement in the manner that you want it done it would be appreciated. Thank you for your time.
<br><br>Regards,<br>Jason Morganson<br>

------=_Part_126349_20103914.1171406300170--


