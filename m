Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MxHHM-00032U-EI
	for mharc-grub-devel@gnu.org; Mon, 12 Oct 2009 05:33:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MxHHK-00032F-Ir
	for grub-devel@gnu.org; Mon, 12 Oct 2009 05:33:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MxHHF-00031J-7G
	for grub-devel@gnu.org; Mon, 12 Oct 2009 05:33:18 -0400
Received: from [199.232.76.173] (port=39966 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MxHHF-00031G-2e
	for grub-devel@gnu.org; Mon, 12 Oct 2009 05:33:13 -0400
Received: from moutng.kundenserver.de ([212.227.126.177]:59708)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MxHHE-0007Rv-FK
	for grub-devel@gnu.org; Mon, 12 Oct 2009 05:33:12 -0400
Received: from [85.180.51.101] (e180051101.adsl.alicedsl.de [85.180.51.101])
	by mrelayeu.kundenserver.de (node=mreu0) with ESMTP (Nemesis)
	id 0MSFeJ-1MqIzE0qRH-00T46q; Mon, 12 Oct 2009 11:33:11 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1255337746.3204.23.camel@fz.local>
References: <1255337746.3204.23.camel@fz.local>
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 12 Oct 2009 11:33:10 +0200
Message-Id: <1255339990.3204.25.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.0 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+a2IR0N4cZ6eqewKB42sLWqx7+dCIkCa17TS1
	IXdlFCTzOrIEmGgFHfaYtmbzwe9d4qkxL93YRD0HoRv8rmT4Cq
	+dc3cNt7I2bFpwVcW+9ig==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: powerpc/sparc problems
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
X-List-Received-Date: Mon, 12 Oct 2009 09:33:19 -0000

Am Montag, den 12.10.2009, 10:55 +0200 schrieb Felix Zielcke:

> And also anyone who has access to a powerpc machine (and experience)?

Oh and I forgot to mention, that the powerpc version doestn't even build
now with 1.97~beta4:

_restgpr_31_x in boot is not defined

Full build log is here:
https://buildd.debian.org/fetch.cgi?&pkg=grub2&ver=1.97~beta4-1&arch=powerpc&stamp=1254771207&file=log


-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



