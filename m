Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IXCNw-0004iT-LG
	for mharc-grub-devel@gnu.org; Mon, 17 Sep 2007 04:55:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IXCNu-0004h9-A8
	for grub-devel@gnu.org; Mon, 17 Sep 2007 04:55:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IXCNr-0004ek-U8
	for grub-devel@gnu.org; Mon, 17 Sep 2007 04:55:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IXCNr-0004eI-7G
	for grub-devel@gnu.org; Mon, 17 Sep 2007 04:55:11 -0400
Received: from wa-out-1112.google.com ([209.85.146.182])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <morgoth6@gmail.com>) id 1IXCNq-0001eJ-3p
	for grub-devel@gnu.org; Mon, 17 Sep 2007 04:55:10 -0400
Received: by wa-out-1112.google.com with SMTP id k34so1905304wah
	for <grub-devel@gnu.org>; Mon, 17 Sep 2007 01:55:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=FJjNhwnem/EU1fRzilHD7Q0JvLvTfHXWSVILKx2YC00=;
	b=BAuTF/UHykqXh6mnT7BDzwQpA8FBCUmkBWumvgL4YmpfhyI6+xurqtPnDntdbIZPg2+umwyT+MBhWxucBzC8XNvNK7C9N2urFWz9cWrVXhraQY+TcVsAwjr27V3xGfIz45AdBCwPcJfEWd57bLGcFKoASrAT76a0hLGEzyZcTzE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=E7AGeh+nLosIAM4I1D64+pxNjGt9gYvrFn4vf07ZOAHz5Qt5tN+4kTAeeD7uUEKucNeuG+FDjaQq92656Bxjxl0zloyCFDTq0GiWJtT+9I7iFqfnmp5PpUy6aP6fMyJBzsH1rBnQIIqpYDuvJyIVwpftcReKJ7rskJDzEl0bqgU=
Received: by 10.114.61.1 with SMTP id j1mr835957waa.1190019307456;
	Mon, 17 Sep 2007 01:55:07 -0700 (PDT)
Received: by 10.114.126.17 with HTTP; Mon, 17 Sep 2007 01:55:07 -0700 (PDT)
Message-ID: <8a2a06bb0709170155i71784f9et582ee19e5bd0fdac@mail.gmail.com>
Date: Mon, 17 Sep 2007 10:55:07 +0200
From: "Marcin Kurek" <morgoth6@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Grun and Efika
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
X-List-Received-Date: Mon, 17 Sep 2007 08:55:14 -0000

Hell[o]

Now it is time for efika.

1) Backspace key is not working as on my Pegasos

2) It gives me "Out of memory" message on boot. I wonder why patch
from http://lists.gnu.org/archive/html/grub-devel/2007-08/msg00031.html
is not on cvs ? As it fixes grub on efika for me. I tired also a
previous version, but it makes MorphOS unbootable using my ofboot
hack.

For now I not tested anything else because lack of time ;( Anyway I
removed forth based boot menu and completly switched to Grub2
yesterday.

-- 
--- Marcin 'Morgoth' Kurek ---


