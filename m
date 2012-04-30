Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOsUl-0004uq-6N
	for mharc-grub-devel@gnu.org; Mon, 30 Apr 2012 11:26:35 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56845)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOsUg-0004uP-8U
	for grub-devel@gnu.org; Mon, 30 Apr 2012 11:26:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOsUe-00046N-GA
	for grub-devel@gnu.org; Mon, 30 Apr 2012 11:26:29 -0400
Received: from mail-bk0-f41.google.com ([209.85.214.41]:38034)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOsUe-00046A-6V
	for grub-devel@gnu.org; Mon, 30 Apr 2012 11:26:28 -0400
Received: by bkwj4 with SMTP id j4so2436750bkw.0
	for <grub-devel@gnu.org>; Mon, 30 Apr 2012 08:26:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=J2wecnPTkK0sSqfDIzLr73vB1aXKrsFfG1bxrCCSD0o=;
	b=bIgyPkrcDx3tGETMSnEjBgudk8V6i9e9TMb2SZIRz/aqdkgWH7lsHaS2czLds1tXoH
	uI1+HvNrbtFPCGXJyzSjXsW1m/9292oqyS7zFxsphsqf1Tbk1FjFymnhHc1Qwhmnzg4w
	NHWZ48fqtsBLMIflXreh4kcC7H/pEzAGV5iTuEtLTxV32nyE7OJJUxfrpIk26uVEPHYc
	JYlN8ScAEcJINbbSs7JfcKamC0bx8+xR0tAQpUH6oOKo41jlMeQR2tjKq4B0cYrsigR3
	1NFjW1yKBlztFHZIv/eGCrLP4J9NVBQBx2ZjJU/232ixvyzoz2eUIukvOWGvaIcwcdA4
	qmaA==
MIME-Version: 1.0
Received: by 10.204.152.6 with SMTP id e6mr3965144bkw.18.1335799585040; Mon,
	30 Apr 2012 08:26:25 -0700 (PDT)
Received: by 10.204.224.79 with HTTP; Mon, 30 Apr 2012 08:26:24 -0700 (PDT)
Date: Mon, 30 Apr 2012 23:26:24 +0800
Message-ID: <CAF-6-Q1UrG4Vn_CfvAG7U2wH1Tby1VCM992AbxsntUCz78ME2w@mail.gmail.com>
Subject: RFC: enhanced memory protection support
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Mon, 30 Apr 2012 15:26:34 -0000

Hi,

While testing network function in efi mode, I've found several memory
leak related to fragmentation, but there is still some memory problem
that's very tricky to locate. For example, you can run testspeed on a
large file several times in a row and it could show the memory error.
Since network condition are very difficult to reproduce, I have to
look at the source of this issue, memory allocation. Currently it has
mm_debug option that could print out file and line number of each
memory call, but it's quite useless since we can't find the relevant
informaton with full screen of prints.

Here are some of my ideas for enhanced memory protection support:

1, when we allocate memory, we append some information at the end of
the buffer, which include filename, lineno of caller, and tag to
indicate what is used for and some padding to detect memory overwrite
problem.

2. add a command to print the current memory list with extended
information, this can be used to find memory leaks.

3. it's also a good idea to run the memory check in automated test to
locate potential issue.

-- 
Best wishes
Bean

