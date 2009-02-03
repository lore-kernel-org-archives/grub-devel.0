Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LULF6-0002wf-BL
	for mharc-grub-devel@gnu.org; Tue, 03 Feb 2009 08:23:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LULF4-0002wW-32
	for grub-devel@gnu.org; Tue, 03 Feb 2009 08:23:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LULF0-0002vw-Ho
	for grub-devel@gnu.org; Tue, 03 Feb 2009 08:23:05 -0500
Received: from [199.232.76.173] (port=47800 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LULF0-0002vs-5J
	for grub-devel@gnu.org; Tue, 03 Feb 2009 08:23:02 -0500
Received: from moutng.kundenserver.de ([212.227.17.10]:50743)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1LULEz-0006Ai-HT
	for grub-devel@gnu.org; Tue, 03 Feb 2009 08:23:01 -0500
Received: from [85.180.57.4] (e180057004.adsl.alicedsl.de [85.180.57.4])
	by mrelayeu.kundenserver.de (node=mrelayeu8) with ESMTP (Nemesis)
	id 0ML31I-1LULEj05ii-0002yX; Tue, 03 Feb 2009 14:22:47 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1233518913.3440.19.camel@fz.local>
References: <1233518913.3440.19.camel@fz.local>
Content-Type: text/plain
Date: Tue, 03 Feb 2009 14:22:45 +0100
Message-Id: <1233667365.29668.4.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/e53WRVLsr1C+z7Mg00JxGHViXs0K7D4mfUH7
	Wwn6g7ktZyZhBnBt5+8t2iGquxZZXXl51ScS8IA8c1Adpex2dh
	KLqIW+vZZFLWaJT+wCSFNwfzJGS5dM+
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: compilation of grub-emu is currently broken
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
X-List-Received-Date: Tue, 03 Feb 2009 13:23:06 -0000

Am Sonntag, den 01.02.2009, 21:08 +0100 schrieb Felix Zielcke:
> grub_emu-normal_main.o: In function `grub_mod_init':
> /home/fz/grub/grub2.svn/normal/main.c:623: undefined reference to `grub_menu_viewer_register'
> grub_emu-normal_main.o: In function `grub_normal_execute':
> /home/fz/grub/grub2.svn/normal/main.c:580: undefined reference to `grub_menu_viewer_show_menu'

Fix commited.

-- 
Felix Zielcke



