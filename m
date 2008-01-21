Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JH3kH-0004V8-9c
	for mharc-grub-devel@gnu.org; Mon, 21 Jan 2008 15:59:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JH3kE-0004RB-UV
	for grub-devel@gnu.org; Mon, 21 Jan 2008 15:59:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JH3k6-0004LE-AQ
	for grub-devel@gnu.org; Mon, 21 Jan 2008 15:59:50 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JH3k6-0004L3-2N
	for grub-devel@gnu.org; Mon, 21 Jan 2008 15:59:42 -0500
Received: from wa-out-1112.google.com ([209.85.146.181])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oleg.strikov@gmail.com>) id 1JH3k3-0003LI-VO
	for grub-devel@gnu.org; Mon, 21 Jan 2008 15:59:41 -0500
Received: by wa-out-1112.google.com with SMTP id k34so3941110wah.10
	for <grub-devel@gnu.org>; Mon, 21 Jan 2008 12:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=Ir4HSV+Ic0WmLgaz3WOOJPZYxsY6tbZrqdFWm2vUwLs=;
	b=JQaRfDmPlOITmEWHOvsso3+C7E2oAOMA2LYNtiblw07//30eMRa9KgjoiTxibw/60J/sSoULP1YpCXXcE0aTp+QnpHK7lV640tKFjSbVKvuP+xhCP3nPyyv93Uz6j/CZlIB98fUM/8n01b1CbZAcoahV+5FL1xvWR/JIaBd6Ipw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=o0+bgg2olsvmvSuB7GqfnqcH+ZVPPvYRN2p1Ksjq0VMNEBj+wuJdWE8IOL44SUdfdCgDtjmqF6aU3Rg2RvToxktjdgiItAoJq1Ez/Eu00XWLRRMURvaQdpU0xd1tdTxcvUcGKi40Dv6uzrCbcBaavvuEvKUT25y4myR/S9yH1aM=
Received: by 10.114.66.2 with SMTP id o2mr5604242waa.111.1200949175262;
	Mon, 21 Jan 2008 12:59:35 -0800 (PST)
Received: by 10.114.254.10 with HTTP; Mon, 21 Jan 2008 12:59:35 -0800 (PST)
Message-ID: <94a0ccbc0801211259x60ad9640md7a0fbdc36edbc83@mail.gmail.com>
Date: Mon, 21 Jan 2008 20:59:35 +0000
From: "Oleg Strikov" <oleg.strikov@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_20899_26564728.1200949175257"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: gfxterm / font from grub.cfg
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
X-List-Received-Date: Mon, 21 Jan 2008 20:59:51 -0000

------=_Part_20899_26564728.1200949175257
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Good day!
Can i use something like

font (hd0,1)/...
set gfxmode=800x600
terminal gfxterm

from my grub.cfg file?

When i do that i get empty menu without menuentries and :( gfxterm

------=_Part_20899_26564728.1200949175257
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Good day!<br>Can i use something like<br><br>font (hd0,1)/...<br>set gfxmode=800x600<br>terminal gfxterm<br><br>from my grub.cfg file?<br><br>When i do that i get empty menu without menuentries and :( gfxterm<br>

------=_Part_20899_26564728.1200949175257--


