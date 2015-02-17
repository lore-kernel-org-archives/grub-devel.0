Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YNbOJ-0005BR-QX
	for mharc-grub-devel@gnu.org; Tue, 17 Feb 2015 01:12:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46143)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <n.movahedi67@gmail.com>) id 1YNbOH-0005Aw-Al
	for grub-devel@gnu.org; Tue, 17 Feb 2015 01:12:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <n.movahedi67@gmail.com>) id 1YNbOC-00089c-DS
	for grub-devel@gnu.org; Tue, 17 Feb 2015 01:12:13 -0500
Received: from mail-la0-f68.google.com ([209.85.215.68]:33610)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <n.movahedi67@gmail.com>) id 1YNbOC-00089K-6S
	for grub-devel@gnu.org; Tue, 17 Feb 2015 01:12:08 -0500
Received: by labgq15 with SMTP id gq15so8547775lab.0
	for <grub-devel@gnu.org>; Mon, 16 Feb 2015 22:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=nquvEijk6v/XIPnlmU6plCnMH14el9EY8yNKWAWVolQ=;
	b=WvD+SWjt3pmCoshV1Oi8v3A0f3XiN19Ymv+pTaVNqycGjRSmMIG6a4iy5V25MeMNaj
	qBPU1O3QRcYUWU7Iy8i+Q5GuAf17xchoNF25V7xNHepngr1QPr6eTcQBXlYAHUTZiOPT
	vIVTnwUK8Ettg5elxrHthuEzpu272xzGE7/iNoQn7FRyZPc7BvxErJRHEuFONWWOI3hQ
	xLPQdATiZ920WbNOzF6i0tYwUHBukq03WpuFtPuevaHgNGHFiEP+ucHQWlaY1CY6SAk0
	Q3y6EKLbnHCOFe1VKiqO00nQpx4BrhDTLcS6plE9+XTZ8KZMpS3y9OzgWkUzwSskUV7n
	UseA==
MIME-Version: 1.0
X-Received: by 10.152.178.197 with SMTP id da5mr26508980lac.87.1424153526529; 
	Mon, 16 Feb 2015 22:12:06 -0800 (PST)
Received: by 10.112.155.8 with HTTP; Mon, 16 Feb 2015 22:12:06 -0800 (PST)
Date: Tue, 17 Feb 2015 09:42:06 +0330
Message-ID: <CAECFOThbwH4W2jx+RJ6KNt7ZBStKYD3WZ9+-5SqPLyw4iFibRQ@mail.gmail.com>
Subject: How to hook bios function?!
From: Navid Movahedi <n.movahedi67@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a11340c680df4aa050f4295c8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.215.68
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 17 Feb 2015 06:12:14 -0000

--001a11340c680df4aa050f4295c8
Content-Type: text/plain; charset=UTF-8

Hi
Does grub2 have a mechanism to hook bios disk read function (int 0x13) and
replace it with a new function? if it is possible how can i do that and
which part of code is responsible for it?

Thanks

--001a11340c680df4aa050f4295c8
Content-Type: text/html; charset=UTF-8

<div dir="ltr">Hi<div>Does grub2 have a mechanism to hook bios disk read function (int 0x13) and replace it with a new function? if it is possible how can i do that and which part of code is responsible for it?</div><div><br></div><div>Thanks</div></div>

--001a11340c680df4aa050f4295c8--

