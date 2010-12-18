Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PU4ES-0007wM-Np
	for mharc-grub-devel@gnu.org; Sat, 18 Dec 2010 16:22:24 -0500
Received: from [140.186.70.92] (port=49087 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PU4EQ-0007w2-5u
	for grub-devel@gnu.org; Sat, 18 Dec 2010 16:22:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1PU4EN-000342-OX
	for grub-devel@gnu.org; Sat, 18 Dec 2010 16:22:22 -0500
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.122]:65073)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1PU4EN-00032b-Lg
	for grub-devel@gnu.org; Sat, 18 Dec 2010 16:22:19 -0500
X-Authority-Analysis: v=1.1 cv=pepdxKapwHuwCZNFD5uob2wvham6E+RljB0uXw08FdQ=
	c=1 sm=0 a=8nJEP1OIZ-IA:10 a=JmtI77n5PKyEllQSDapvNg==:17
	a=k8QPsULqgtuiYZce_-oA:9 a=OgB5ZrNDKwjgtQl9oXRqzi50jiIA:4
	a=wPNLvfGTeEIA:10 a=JmtI77n5PKyEllQSDapvNg==:117
X-Cloudmark-Score: 0
X-Originating-IP: 184.91.189.177
Received: from [184.91.189.177] ([184.91.189.177:34040] helo=[192.168.1.2])
	by cdptpa-oedge03.mail.rr.com (envelope-from <psusi@cfl.rr.com>)
	(ecelerity 2.2.3.46 r()) with ESMTP
	id 2D/CD-19545-5062D0D4; Sat, 18 Dec 2010 21:22:13 +0000
Message-ID: <4D0D2604.5060607@cfl.rr.com>
Date: Sat, 18 Dec 2010 16:22:12 -0500
From: Phillip Susi <psusi@cfl.rr.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.13) Gecko/20101208 Thunderbird/3.1.7
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: Altering the font size
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 18 Dec 2010 21:22:23 -0000

When using higher resolutions in gfxterm, the default font is a bit 
small.  It looks like the default size grub-mkfont uses is 16, so I 
tried rebuilding my own larger version of unicode.pf2 with --size=32. 
It makes no difference.  The output file is not any larger and when grub 
loads it at boot time it looks exactly the same.  I also tried 
--size=64.  I used /usr/share/fonts/X11/misc/unifont.pcf.gz as the grub 
wiki suggests for the source.

