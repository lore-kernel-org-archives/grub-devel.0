Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1H2Lyi-0005XO-5o
	for mharc-grub-devel@gnu.org; Thu, 04 Jan 2007 01:21:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1H2Lyg-0005Wu-Rj
	for grub-devel@gnu.org; Thu, 04 Jan 2007 01:21:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1H2Lye-0005WT-9j
	for grub-devel@gnu.org; Thu, 04 Jan 2007 01:21:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1H2Lyd-0005WP-TA
	for grub-devel@gnu.org; Thu, 04 Jan 2007 01:21:23 -0500
Received: from [66.249.82.225] (helo=wx-out-0506.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1H2Lyd-0004MG-Lw
	for grub-devel@gnu.org; Thu, 04 Jan 2007 01:21:23 -0500
Received: by wx-out-0506.google.com with SMTP id s17so7284399wxc
	for <grub-devel@gnu.org>; Wed, 03 Jan 2007 22:21:23 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:subject:from:to:content-type:date:message-id:mime-version:x-mailer:content-transfer-encoding;
	b=RGAl+owACloOE+yoTt5JoFpfX92VOBIXJEu37qJeh4lSp8DClQTffpfjykPjx8axBhLTaQ/Z9oAgV9Yn5QI6LJ70ei9mUo6cAC/3X5IzO/7T4B8gcEu6nBH9e9u7q3meRwG6mFw0uH9aGlYJtiauCDjCXxvG7Wvnymge7DxGVTc=
Received: by 10.70.47.19 with SMTP id u19mr40400349wxu.1167891683136;
	Wed, 03 Jan 2007 22:21:23 -0800 (PST)
Received: from colyT43.lab.bej.apac.novell.com ( [61.14.130.209])
	by mx.google.com with ESMTP id h14sm30525617wxd.2007.01.03.22.21.21;
	Wed, 03 Jan 2007 22:21:22 -0800 (PST)
From: coly <colyli@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain
Date: Thu, 04 Jan 2007 14:21:00 +0800
Message-Id: <1167891660.9463.7.camel@colyT43.site>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.0 
Content-Transfer-Encoding: 7bit
Subject: multiboot module loading address assignment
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
X-List-Received-Date: Thu, 04 Jan 2007 06:21:27 -0000

Hi, I want to know, is it possible to make grub load all of the
multiboot modules in an assigned address range. e.g.  load all of the
modules after a specific address.

This feature can help kernel initiation simpler, so I can avoid boot
memory allocation overwrite the loaded module's address.

But I can not find it in grub manual. Can anybody give me some points ?

Thanks a lot.

Coly



