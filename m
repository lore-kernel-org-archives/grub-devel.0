Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NStUy-0007EC-5x
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2010 09:38:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NStUw-0007E6-CA
	for grub-devel@gnu.org; Thu, 07 Jan 2010 09:38:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NStUs-0007Do-UM
	for grub-devel@gnu.org; Thu, 07 Jan 2010 09:38:02 -0500
Received: from [199.232.76.173] (port=55098 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NStUs-0007Dl-ME
	for grub-devel@gnu.org; Thu, 07 Jan 2010 09:37:58 -0500
Received: from mail-yw0-f177.google.com ([209.85.211.177]:55953)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1NStUs-0006QI-Da
	for grub-devel@gnu.org; Thu, 07 Jan 2010 09:37:58 -0500
Received: by ywh7 with SMTP id 7so9849342ywh.24
	for <grub-devel@gnu.org>; Thu, 07 Jan 2010 06:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	bh=cub9nS4tr9n5UcMJLClcyvyRbTaHZGMUp+afSawHtxs=;
	b=V2lVmek+rARM0qMIEPAqf28BX8uNU7gjHQajfa3+06obQKG25pdLrD/PujI8PGOIOx
	0SW+hSytgttPpAzx9bY6/G6wFd8oHZTwZXhzA/d5rkFFruD5vxO3ny+HTmHms21i1df2
	ups+ixxPfDZspd9QoWYHkdZ1sOjfWxMeGLK3A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	b=h8IlrRsTPDcYNxiKKGxHJLnofRkpWc8qroWhWfq1Wot3ZSpNMDmYQRdcQb+eb3Xx6j
	pLUwOWouUl75mbWzlj358LD7bP3vA/S7ZknQOh2O5UfOqH61eJJrvtGbU9JlFApbNiK/
	4lwCv6jqjC0FRgZOTkv0GnKV5CTjUe4vvpCDc=
Received: by 10.151.18.40 with SMTP id v40mr3741878ybi.11.1262875075937;
	Thu, 07 Jan 2010 06:37:55 -0800 (PST)
Received: from shiva.selfip.org ([115.187.54.23])
	by mx.google.com with ESMTPS id 9sm7548140ywf.50.2010.01.07.06.37.52
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 07 Jan 2010 06:37:55 -0800 (PST)
Date: Thu, 7 Jan 2010 19:59:57 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20100107195957.793f75e7@shiva.selfip.org>
X-Mailer: Claws Mail 3.7.3 (GTK+ 2.18.3; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: GRUB 1.98 available in debian lenny, How to get fancy terminal ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 Jan 2010 14:38:02 -0000

Hello everyone,

I am happy to see the availability of grub 1.98 in debian lenny after the up-gradation I did yesterday night. The /boot/grub folder now contains  unicode.pf2, unicode.ppf as well as GRUBtheme folder containing winter etc. theme. Is there any doc to configure the themes, vga terminal etc, so that I can do some experiment with all these cool features ?

with regards


