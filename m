Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JtfC4-00083H-6W
	for mharc-grub-devel@gnu.org; Wed, 07 May 2008 04:40:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JtfC1-00081l-DD
	for grub-devel@gnu.org; Wed, 07 May 2008 04:40:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JtfBz-000810-KS
	for grub-devel@gnu.org; Wed, 07 May 2008 04:40:04 -0400
Received: from [199.232.76.173] (port=44932 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JtfBz-00080s-3m
	for grub-devel@gnu.org; Wed, 07 May 2008 04:40:03 -0400
Received: from [92.240.234.41] (helo=norkia.kexik.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <lkundrak@v3.sk>) id 1Jteqw-00011p-A3
	for grub-devel@gnu.org; Wed, 07 May 2008 04:18:18 -0400
Received: from [172.31.2.158] (hell.lan [89.102.4.189])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: lkundrak@v3.sk)
	by norkia.kexik.net (Postfix) with ESMTP id D164470CD7
	for <grub-devel@gnu.org>; Wed,  7 May 2008 10:18:10 +0200 (CEST)
From: Lubomir Rintel <lkundrak@v3.sk>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1209647545.3433.14.camel@localhost.localdomain>
References: <1209647545.3433.14.camel@localhost.localdomain>
Content-Type: text/plain; charset=utf8
Date: Wed, 07 May 2008 10:17:16 +0200
Message-Id: <1210148236.2773.95.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.1 (2.22.1-2.fc9) 
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: [PATCH] GDB stuff updated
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
X-List-Received-Date: Wed, 07 May 2008 08:40:06 -0000

Updated GDB stub patch, just header text changes, changelog text fix and
stripped of junk.

Also -- solved the mystery of the dl.c fix; for some reason I managed to
generate a reversed diff. It is required to link the gdb module (symbols
defined with =EF=BB=BF.globl in assembler sources, IIRC)

I am not going to attach all the patches here.
All that's needed is here [1]:

grub2-dlsym-v4.patch
grub2-gdb-macros-v4.patch
grub2-gdb-stub-v4.patch
grub2-preserve-symbols-v4.patch

[1] http://fedorapeople.org/~lkundrak/grub2/

--=20
Lubomir Rintel (Was: Kundrak)
http://v3.sk/~lkundrak/



