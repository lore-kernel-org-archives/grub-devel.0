Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MmuHw-0005Xt-Jd
	for mharc-grub-devel@gnu.org; Sun, 13 Sep 2009 14:59:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MmuHu-0005Ww-PA
	for grub-devel@gnu.org; Sun, 13 Sep 2009 14:59:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MmuHq-0005Tr-4Y
	for grub-devel@gnu.org; Sun, 13 Sep 2009 14:59:02 -0400
Received: from [199.232.76.173] (port=50709 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MmuHp-0005Tg-V1
	for grub-devel@gnu.org; Sun, 13 Sep 2009 14:58:57 -0400
Received: from mail-vw0-f178.google.com ([209.85.212.178]:42502)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <agostino.russo@gmail.com>) id 1MmuHp-0001WF-0T
	for grub-devel@gnu.org; Sun, 13 Sep 2009 14:58:57 -0400
Received: by vws8 with SMTP id 8so1428614vws.14
	for <grub-devel@gnu.org>; Sun, 13 Sep 2009 11:58:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=M0TaQEQVGi3+dMaXhYf5b5U+YeIEL5ZHKelMp/NyYsw=;
	b=fb2lNW8wgOxBjNEVJFXN2zgOZfAUkpRqKd+v19h1ZOZmYdY5I4CZDHSu7EoG2ym4vw
	X56giSVOMOv4EQrMnojTUjUVBe621i1jiJD8EgikdLgDoz5/PzzDhPJO5ZfAUjbVdwVv
	CeaKA6N+Ofc3B9tDoBdDnrQ7iDelAFD3YOVhk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=MiZrFz8UgmGACTbzH/cOBJ9CjN7njF+QjwfSoia6zVWRYIR7jhR4t3cKNCFRW72gB2
	Hq7AuB8A6rpph6mXL88M3ZXjuzQ7LaduxhTTq5TP93HJ7vorfdDs5Kb9Pzfp0htF3lcM
	F3l8yN/o0iltL4JA2f36NANc6k9XnhFz5yCIM=
MIME-Version: 1.0
Received: by 10.220.13.216 with SMTP id d24mr6752859vca.31.1252868336441; Sun, 
	13 Sep 2009 11:58:56 -0700 (PDT)
Date: Sun, 13 Sep 2009 19:58:56 +0100
Message-ID: <bc1d606f0909131158v10fa0935ic9ef8c49e8e85b96@mail.gmail.com>
From: ago <agostino.russo@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: testing a loopback device without filesystem causes a crash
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
X-List-Received-Date: Sun, 13 Sep 2009 18:59:03 -0000

Dear all,

On fezie's request I am reporting a possible bug that I experienced
when running the following:

loopback loop0 /path/to/myfile
if [ -e (loop0)/some/file ]; then
 echo ok
fi

If /path/to/myfile does not contain a filesystem, grub2 crashes (there
is a sudden restart) when I run the test.
The ls command works.

ls (loop0) => Device loop0: Unknown filesystem


