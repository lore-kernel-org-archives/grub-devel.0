Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJ3bF-0007b0-Ao
	for mharc-grub-devel@gnu.org; Sun, 27 Jan 2008 04:14:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJ3b9-0007ab-9a
	for grub-devel@gnu.org; Sun, 27 Jan 2008 04:14:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJ3b7-0007aA-4Q
	for grub-devel@gnu.org; Sun, 27 Jan 2008 04:14:42 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJ3b6-0007a2-MS
	for grub-devel@gnu.org; Sun, 27 Jan 2008 04:14:40 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJ3b6-0005tV-EZ
	for grub-devel@gnu.org; Sun, 27 Jan 2008 04:14:40 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JJ3b0-00053U-Uj; Sun, 27 Jan 2008 10:14:35 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JJ3ZR-0003Xe-7P; Sun, 27 Jan 2008 10:12:57 +0100
Date: Sun, 27 Jan 2008 10:12:57 +0100
From: Robert Millan <rmh@aybabtu.com>
To: devel@lists.laptop.org, grub-devel@gnu.org
Message-ID: <20080127091257.GB13434@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: status of GRUB on XO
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
X-List-Received-Date: Sun, 27 Jan 2008 09:14:45 -0000


Hi,

Reporting current status of GRUB on XO:

  - Missing some parts of AT keyboard driver (arrows don't work).

  - Can only access SD cards (via OFW callbacks), in any of the filesystems
    supported by GRUB.  Accessing the NAND or USB drives will require adding
    new drivers (I expect the latter will come soon, since it is also needed
    on i386-pc).

  - Supports serial terminal (I couldn't try this on real hardware, but I
    assume it works).

  - Loader only supports Multiboot2 images for now.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


