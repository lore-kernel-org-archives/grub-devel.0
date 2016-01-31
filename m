Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aPo3Y-0007IN-Bn
	for mharc-grub-devel@gnu.org; Sun, 31 Jan 2016 04:12:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33376)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aPo3W-0007Hy-Hp
	for grub-devel@gnu.org; Sun, 31 Jan 2016 04:12:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aPo3V-0008Tt-RG
	for grub-devel@gnu.org; Sun, 31 Jan 2016 04:12:26 -0500
Received: from mail-wm0-x22a.google.com ([2a00:1450:400c:c09::22a]:34123)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aPo3V-0008Th-KE
	for grub-devel@gnu.org; Sun, 31 Jan 2016 04:12:25 -0500
Received: by mail-wm0-x22a.google.com with SMTP id 128so32938182wmz.1
	for <grub-devel@gnu.org>; Sun, 31 Jan 2016 01:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=OVK2z0EhMYre0BWnVekvGayHUjGQ3zirksnSFtuIRL0=;
	b=LimotDzwnM27iR1x+E6XliRc6GGwEFGnt5/Mf8446e5xw9jhQrVTopWmlFryEeVzHD
	+jhZA2r6fRUT0bwfjhw0rny1jRtWNr4aGt1rNIYIyFYfBs69mrD+pyrHsD03smnOPTri
	AAKB/bFGXnPT9wfcf7lZtZgoSVD+KEH14EDtXl2ASD+BXA8JekoQmdULKEU7HOwQOE0P
	1JEH+Tasu0Cvr7EUVjT7PO/xZRpZNnUEMQfKH2oFEFqNNer3jUGOlYbPZ1X/KE1gmLcA
	XWmvOXsReDOqAjL1qlL5XQ0XDq5aGhONibl/YqVYj2d0YvO9saXuSst6ZkN/6kyJpRaj
	KRuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to
	:content-type;
	bh=OVK2z0EhMYre0BWnVekvGayHUjGQ3zirksnSFtuIRL0=;
	b=fyj352f5DbrMlyGFT5Cy0df81d0nv2x6IRchuxWLp9Hcr4ispZFvMDHAWW8I0SY0Ww
	EYCQmsGKuqXwrRkW8aeeWVIcIb6gyKsp+nKnjbE5Ph6kXpS9lNbbUrXpz8dpMo61wSwp
	pXqUR1C66e4+7TMRd4Wr7FBM2AQ5yUPE0Q0Mvc5yK2Dbi5V+n7fyspqMXEuJlhNS32AX
	/QgDvLbw3J0cz8ws0e3mjnLT77KnQrZfR4Vo+5fD2JlEKmiCDNTum3BVOZ2RGa9KG5dt
	a4lWL9Wq+FH1GHeKiJ2kGfWufHkkAMp6LQsdVxgwryYi9p1upKu5qkcW05hzH9LZagrW
	Ipmw==
X-Gm-Message-State: AG10YOTk5AIlaeHguX11xylMGVslaGlmGfCSNyuTszIYEZ0gjeat1/ChBqkr+VvGOUgmOTxOGjS9KViqtisaKQ==
X-Received: by 10.194.250.39 with SMTP id yz7mr19306467wjc.92.1454231544699;
	Sun, 31 Jan 2016 01:12:24 -0800 (PST)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 31 Jan 2016 09:12:15 +0000
Message-ID: <CAEaD8JPfZ7nKDHNF8p6e5jHXj45=RjsBxQfXXvCdMHDa9tB7Pw@mail.gmail.com>
Subject: FOSDEM
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c29d82a49f73052a9daae5
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22a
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
X-List-Received-Date: Sun, 31 Jan 2016 09:12:27 -0000

--001a11c29d82a49f73052a9daae5
Content-Type: text/plain; charset=UTF-8

If anybody would like to connect or discuss patches, design and so on, feel
free to drop by at coreboot booth at FOSDEM. Non-coreboot GRUB topics are
welcome as well

--001a11c29d82a49f73052a9daae5
Content-Type: text/html; charset=UTF-8

<span>If anybody would like to connect or discuss patches, design and so on, feel free to drop by at coreboot booth at FOSDEM. Non-coreboot GRUB topics are welcome as well</span>

--001a11c29d82a49f73052a9daae5--

