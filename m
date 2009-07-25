Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUlKf-0005zZ-KD
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 13:46:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUlKd-0005yv-Eh
	for grub-devel@gnu.org; Sat, 25 Jul 2009 13:46:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUlKY-0005xl-Nb
	for grub-devel@gnu.org; Sat, 25 Jul 2009 13:46:50 -0400
Received: from [199.232.76.173] (port=57929 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUlKY-0005xi-Hp
	for grub-devel@gnu.org; Sat, 25 Jul 2009 13:46:46 -0400
Received: from moutng.kundenserver.de ([212.227.17.9]:62864)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MUlKW-0005OS-Ti
	for grub-devel@gnu.org; Sat, 25 Jul 2009 13:46:46 -0400
Received: from [85.180.46.60] (e180046060.adsl.alicedsl.de [85.180.46.60])
	by mrelayeu.kundenserver.de (node=mrbap1) with ESMTP (Nemesis)
	id 0MKt2u-1MUlKU2inb-000AY2; Sat, 25 Jul 2009 19:46:42 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Sat, 25 Jul 2009 19:47:31 +0200
Message-Id: <1248544051.3667.14.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.4 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+V+8bFDZG57cOnhI0D8wkpV0k/opTO2hds2X9
	Ei799zBSU8M/t2ON3PAbK9wbzSVinOTW9coQ/hxwDwZs+amSCp
	O++rQ0ExYiF9rKBcB/zuXkXi83nrW7c
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: search --help says --file is default but it fails when not specified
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
X-List-Received-Date: Sat, 25 Jul 2009 17:46:51 -0000

Currently help output of search says that --file option is the default
but a `search /file' fails with `unspecified search type'.
So which behaviour do we want?

-- 
Felix Zielcke
Proud Debian Maintainer



