Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEqmH-0001CJ-UZ
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 13:44:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEqmH-0001C8-DU
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:44:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEqmG-0001AL-00
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:44:49 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEqmF-0001AF-NA
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:44:47 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JEqmF-0007nO-EP
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:44:47 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JEqmE-0005SB-82
	for grub-devel@gnu.org; Tue, 15 Jan 2008 19:44:46 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JEqkn-0008NF-9b
	for grub-devel@gnu.org; Tue, 15 Jan 2008 19:43:17 +0100
Date: Tue, 15 Jan 2008 19:43:17 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080115184317.GA32155@thorin>
References: <fmaur6$kp5$2@ger.gmane.org> <20080115180625.GB21853@thorin>
	<fmiufn$vo1$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fmiufn$vo1$1@ger.gmane.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Using GRUB2 with CoreBoot (formerly known as LinuxBIOS) 2/4:
	Keyboard controller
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
X-List-Received-Date: Tue, 15 Jan 2008 18:44:49 -0000

On Tue, Jan 15, 2008 at 06:36:40PM +0000, Patrick Georgi wrote:
> Am Tue, 15 Jan 2008 19:06:25 +0100 schrieb Robert Millan:
> > Is there a way to reproduce this problem without specific hardware? 
> > (with qemu or so)
> qemu 0.9.0 exhibits this issue here (using coreboot v2 and grub2-cvs). 
> the keys "1","2","3" lead to "u","a","l" because of table mismatch.

Ah yes, I didn't remember about this one, though I've seen it.  I'll have
a look.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


