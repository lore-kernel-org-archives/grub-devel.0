Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L65AG-000277-9G
	for mharc-grub-devel@gnu.org; Fri, 28 Nov 2008 10:21:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L65AE-000271-FZ
	for grub-devel@gnu.org; Fri, 28 Nov 2008 10:21:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L65AD-00026p-SV
	for grub-devel@gnu.org; Fri, 28 Nov 2008 10:21:50 -0500
Received: from [199.232.76.173] (port=48834 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L65AD-00026m-OF
	for grub-devel@gnu.org; Fri, 28 Nov 2008 10:21:49 -0500
Received: from igw1.br.ibm.com ([32.104.18.24]:48559)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mrabran@linux.vnet.ibm.com>) id 1L65AD-0004FW-Ak
	for grub-devel@gnu.org; Fri, 28 Nov 2008 10:21:49 -0500
Received: from d24relay01.br.ibm.com (unknown [9.8.31.16])
	by igw1.br.ibm.com (Postfix) with ESMTP id B1ADB32C29D
	for <grub-devel@gnu.org>; Fri, 28 Nov 2008 13:18:24 -0200 (BRDT)
Received: from d24av01.br.ibm.com (d24av01.br.ibm.com [9.18.232.46])
	by d24relay01.br.ibm.com (8.13.8/8.13.8/NCO v9.1) with ESMTP id
	mASGLMHP3764254
	for <grub-devel@gnu.org>; Fri, 28 Nov 2008 13:21:22 -0300
Received: from d24av01.br.ibm.com (loopback [127.0.0.1])
	by d24av01.br.ibm.com (8.12.11.20060308/8.13.3) with ESMTP id
	mASFLkFY027574
	for <grub-devel@gnu.org>; Fri, 28 Nov 2008 13:21:46 -0200
Received: from [9.8.14.46] ([9.8.14.46])
	by d24av01.br.ibm.com (8.12.11.20060308/8.12.11) with ESMTP id
	mASFLkDd027556
	for <grub-devel@gnu.org>; Fri, 28 Nov 2008 13:21:46 -0200
From: Manoel Rebelo Abranches <mrabran@linux.vnet.ibm.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Fri, 28 Nov 2008 13:21:43 -0200
Message-Id: <1227885703.7095.16.camel@manoel-laptop>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.1 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (tstamp-)
Subject: ld option --build-id=none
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
X-List-Received-Date: Fri, 28 Nov 2008 15:21:50 -0000

In the file conf/powerpc-ieee1275.rmk I need in newer ld versions to
have:

kernel_elf_LDFLAGS = $(COMMON_LDFLAGS) -static-libgcc -lgcc \
	-Wl,-N,-S,-Ttext,0x200000,-Bstatic,--build-id=none


and in older versions:

kernel_elf_LDFLAGS = $(COMMON_LDFLAGS) -static-libgcc -lgcc \
-Wl,-N,-S,-Ttext,0x200000,-Bstatic

Should I move it from conf/powerpc-ieee1275.rmk to the configure script?
-- 
Best Regards,

Manoel Abranches <mrabran@linux.vnet.ibm.com>
IBM Linux Technology Center Brazil



