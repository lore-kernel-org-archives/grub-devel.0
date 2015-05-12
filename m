Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ys1HI-0000iW-86
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 23:54:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44749)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1Ys1HF-0000eH-5a
	for Grub-devel@gnu.org; Mon, 11 May 2015 23:54:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1Ys1HE-0004Gy-C1
	for Grub-devel@gnu.org; Mon, 11 May 2015 23:54:41 -0400
Received: from mail-qk0-x22d.google.com ([2607:f8b0:400d:c09::22d]:33211)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1Ys1HE-0004Gu-8Y
	for Grub-devel@gnu.org; Mon, 11 May 2015 23:54:40 -0400
Received: by qkx62 with SMTP id 62so101924265qkx.0
	for <Grub-devel@gnu.org>; Mon, 11 May 2015 20:54:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=F76gvXgCPknrWcwq1oITJTykGsciobig5VAGdbmJAmI=;
	b=YjXRaeGEwE+tMQtiFNFY+d+AdXM8Mz7zKk4CdVqYjos68vqaGclgz1o38gdoufGkfJ
	pspdmwGbdLd2c/jiSWr0b8LZKlrKhnEF2lE4EyIrifRMS/nf77RSSInzTCN8BaGnYw9n
	5y8+jxv8MIb3+S4kKuYX0Tg7wVisRgbblo537z2F4XDdaSSpHL64HQg6QeGRy0Po2/Ql
	gqMskdDiBl7c8vBO3R2oJGvz7nXtl4gHhrh3NLy6ugRs+dMPLVoQAsHwsmNTBrTdrfCd
	gCvvjG8Iur66DBAXxIYVODiKdSGk+brrREStdNoWzOvfSLkYvOImPoIex8lZYwGsVQEz
	jcdQ==
MIME-Version: 1.0
X-Received: by 10.55.42.88 with SMTP id q85mr28864841qkh.40.1431402879461;
	Mon, 11 May 2015 20:54:39 -0700 (PDT)
Received: by 10.140.104.1 with HTTP; Mon, 11 May 2015 20:54:39 -0700 (PDT)
Date: Mon, 11 May 2015 23:54:39 -0400
Message-ID: <CAC5iaNHeZ+NZ8rfu0Y_doZi3Ot2WQpPJXsnU48FCksKa+i4ZZQ@mail.gmail.com>
Subject: Was there a Wiki on what we can do with GRUB2? And what happened to
	it?
From: Gregg Levine <gregg.drwho8@gmail.com>
To: The development of GRUB <Grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c09::22d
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
X-List-Received-Date: Tue, 12 May 2015 03:54:42 -0000

Hello!
I am revisiting an issue that surfaced on or about the beginning of
November of 2008. I found the relevant messages in my Google Mail
store and went over them, I also read the corresponding coreboot
messages from the same period.

The responding individual then mentions that what I was interested in,
namely using Grub2 to bring up a payload of coreboot as an Elf file
was indeed described on a Wiki. It happens I recall studying the pages
then, but it seems the pages are gone now, although the Archive.org
site may remember them. But I'm asking here first.
-----
Gregg C Levine gregg.drwho8@gmail.com
"This signature fought the Time Wars, time and again."

