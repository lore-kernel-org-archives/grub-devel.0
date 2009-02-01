Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LTicN-0004xL-U6
	for mharc-grub-devel@gnu.org; Sun, 01 Feb 2009 15:08:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LTicM-0004vu-JS
	for grub-devel@gnu.org; Sun, 01 Feb 2009 15:08:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LTicL-0004t4-1C
	for grub-devel@gnu.org; Sun, 01 Feb 2009 15:08:34 -0500
Received: from [199.232.76.173] (port=53088 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LTicK-0004sv-UK
	for grub-devel@gnu.org; Sun, 01 Feb 2009 15:08:32 -0500
Received: from moutng.kundenserver.de ([212.227.17.9]:51797)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1LTicK-0003BO-8p
	for grub-devel@gnu.org; Sun, 01 Feb 2009 15:08:32 -0500
Received: from [85.180.18.72] (e180018072.adsl.alicedsl.de [85.180.18.72])
	by mrelayeu.kundenserver.de (node=mrelayeu5) with ESMTP (Nemesis)
	id 0ML25U-1LTicJ18oO-0000Se; Sun, 01 Feb 2009 21:08:31 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Sun, 01 Feb 2009 21:08:33 +0100
Message-Id: <1233518913.3440.19.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+RSHXVTsCe/n1smHL8AfQ0oq/DmOFG8ZBMV9P
	9vQ/TOGBOraD+//xYOToWR9xqI9rPXZX+3Tv937AxqWxJCbCG9
	jKH1BJYGZ0dIbx+zks4SPO3Xr44pRSa
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: compilation of grub-emu is currently broken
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
X-List-Received-Date: Sun, 01 Feb 2009 20:08:34 -0000

grub_emu-normal_main.o: In function `grub_mod_init':
/home/fz/grub/grub2.svn/normal/main.c:623: undefined reference to `grub_menu_viewer_register'
grub_emu-normal_main.o: In function `grub_normal_execute':
/home/fz/grub/grub2.svn/normal/main.c:580: undefined reference to `grub_menu_viewer_show_menu'

-- 
Felix Zielcke



