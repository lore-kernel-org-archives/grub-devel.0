Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LmEN1-0003VK-MB
	for mharc-grub-devel@gnu.org; Tue, 24 Mar 2009 17:41:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LmEMz-0003UW-Ns
	for grub-devel@gnu.org; Tue, 24 Mar 2009 17:41:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LmEMv-0003Rm-1P
	for grub-devel@gnu.org; Tue, 24 Mar 2009 17:41:13 -0400
Received: from [199.232.76.173] (port=58442 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LmEMu-0003Ra-MR
	for grub-devel@gnu.org; Tue, 24 Mar 2009 17:41:08 -0400
Received: from moutng.kundenserver.de ([212.227.126.177]:62789)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1LmEMu-0003K8-4H
	for grub-devel@gnu.org; Tue, 24 Mar 2009 17:41:08 -0400
Received: from [85.180.16.99] (e180016099.adsl.alicedsl.de [85.180.16.99])
	by mrelayeu.kundenserver.de (node=mrelayeu4) with ESMTP (Nemesis)
	id 0ML21M-1LmEMr35IY-0007lb; Tue, 24 Mar 2009 22:41:05 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Tue, 24 Mar 2009 22:41:09 +0100
Message-Id: <1237930869.3438.4.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX180NcBsO5kSiVGARL2aM32z8KmWUXgkkt3aB3u
	xYSPEGqL8jJ+z2gVumQMU4lNVcOeCF37zduPV+Gn9y7GVOoT99
	gl+/2gqiOvZvjbH9c7s+Mwh7h/iWAFy
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: grub-emu is broken since rev 2036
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
X-List-Received-Date: Tue, 24 Mar 2009 21:41:14 -0000

Hi,

since revision 2036, i.e. Bean's command rewrite grub-emu is broken. On
every command you'll get `invalid arch independent ELF magic'.

-- 
Felix Zielcke



