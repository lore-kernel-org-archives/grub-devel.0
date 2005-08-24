Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E80BY-0008UB-EF
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2005 14:41:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E80Au-0008Gg-Ow
	for grub-devel@gnu.org; Wed, 24 Aug 2005 14:40:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E80Ai-0008CO-8O
	for grub-devel@gnu.org; Wed, 24 Aug 2005 14:40:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E80Ag-00085O-8R
	for grub-devel@gnu.org; Wed, 24 Aug 2005 14:40:22 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E7zz9-0000BL-Lq
	for grub-devel@gnu.org; Wed, 24 Aug 2005 14:28:27 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 6C6B68C1E; Wed, 24 Aug 2005 20:27:18 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024)
	with ESMTP id 22636-08; Wed, 24 Aug 2005 20:27:16 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id DF2528C0C; Wed, 24 Aug 2005 20:27:15 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP
	id 62F35C045; Wed, 24 Aug 2005 20:27:15 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <OF600D54EE.4F0FE065-ONC1257066.0030A50F-C1257066.0031E09D@de.ibm.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 24 Aug 2005 20:27:18 +0200
In-Reply-To: <OF600D54EE.4F0FE065-ONC1257066.0030A50F-C1257066.0031E09D@de.ibm.com>
	(Ralf Baerwaldt's message of "Tue, 23 Aug 2005 11:04:40 +0200")
Message-ID: <87y86rur5l.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Cc: BAERWALD@de.ibm.com
Subject: Re: Booting from LVM / LVM2 ?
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
X-List-Received-Date: Wed, 24 Aug 2005 18:40:38 -0000

Ralf Baerwaldt <BAERWALD@de.ibm.com> writes:

Hi Ralf,

> Is it possible to use grub/grub2 to boot from a LVM Volume ?

There is no LVM support yet in GRUB2.  Perhaps there is a LVM patch
for GRUB Legacy...

--
Marco



