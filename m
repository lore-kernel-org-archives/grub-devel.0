Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JkPM3-0003nR-U1
	for mharc-grub-devel@gnu.org; Fri, 11 Apr 2008 15:56:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JkPM0-0003j2-Fh
	for grub-devel@gnu.org; Fri, 11 Apr 2008 15:56:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JkPLz-0003gQ-45
	for grub-devel@gnu.org; Fri, 11 Apr 2008 15:56:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JkPLy-0003fs-RN
	for grub-devel@gnu.org; Fri, 11 Apr 2008 15:56:06 -0400
Received: from idcmail-mo1so.shaw.ca ([24.71.223.10]
	helo=pd4mo1so.prod.shaw.ca)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <julian.salazar@shaw.ca>) id 1JkPLx-0007Zg-6j
	for grub-devel@gnu.org; Fri, 11 Apr 2008 15:56:06 -0400
Received: from pd3mr5so.prod.shaw.ca (pd3mr5so-qfe3.prod.shaw.ca [10.0.141.12])
	by l-daemon (Sun ONE Messaging Server 6.0 HotFix 1.01 (built Mar 15
	2004))
	with ESMTP id <0JZ6004MDFDAHG30@l-daemon> for grub-devel@gnu.org; Fri,
	11 Apr 2008 13:55:58 -0600 (MDT)
Received: from pn2ml7so.prod.shaw.ca ([10.0.121.151])
	by pd3mr5so.prod.shaw.ca (Sun Java System Messaging Server 6.2-7.05
	(built Sep
	5 2006)) with ESMTP id <0JZ6004USFDAAID0@pd3mr5so.prod.shaw.ca> for
	grub-devel@gnu.org; Fri, 11 Apr 2008 13:55:58 -0600 (MDT)
Received: from JerryPC ([68.144.163.175])
	by l-daemon (Sun ONE Messaging Server 6.0 HotFix 1.01 (built Mar 15
	2004))
	with ESMTP id <0JZ600MLAFD9J4B0@l-daemon> for grub-devel@gnu.org; Fri,
	11 Apr 2008 13:55:57 -0600 (MDT)
Date: Fri, 11 Apr 2008 13:55:57 -0600
From: Julian Salazar <julian.salazar@shaw.ca>
To: grub-devel@gnu.org
Message-id: <D9ABFF67D4DD4866BF5E002A7BDEA530@JerryPC>
MIME-version: 1.0
X-MIMEOLE: Produced By Microsoft MimeOLE V6.0.6001.18000
X-Mailer: Microsoft Office Outlook 11
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7bit
Thread-index: AcicDg71LVqq0AeuQoSExFTVT2rBgQ==
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: GRUB2 and Multiboot?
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
X-List-Received-Date: Fri, 11 Apr 2008 19:56:09 -0000

Hello,

I've got some questions about GRUB2 relating to the Multiboot Draft:

It seems like GRUB2 passes the start tag with a key of 1, bootloader name
with a key of 2, etc.
But the Multiboot draft says that the start tag has a key of 0, bootloader
name has a key of 1, etc.
Which one is right? One or the other has to be changed...

Suggestions:
I think that the multiboot tags should be explicitly (in the multiboot spec)
passed in order (i.e. that a tag with a key of 5 should always go before one
with a key of 7) Maybe a bootloader should give an x86-64 kernel the option
to either boot it into 32 or 64 bit mode? Or is that asking for too much?

Also, I'm really interested in the GRUB2 project, and I've noticed a
staggering lack of documentation for it. I'd be perfectly willing to help
write a manual of some kind for GRUB2, so how could I go about doing that?

I'd like to hear your thoughts.

Thanks,
Julian S.




