Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jc8PE-0005sw-6R
	for mharc-grub-devel@gnu.org; Wed, 19 Mar 2008 20:13:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jc8PC-0005si-T7
	for grub-devel@gnu.org; Wed, 19 Mar 2008 20:13:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jc8PB-0005sC-D0
	for grub-devel@gnu.org; Wed, 19 Mar 2008 20:13:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jc8PB-0005s9-71
	for grub-devel@gnu.org; Wed, 19 Mar 2008 20:13:13 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Jc8PA-0000tY-U4
	for grub-devel@gnu.org; Wed, 19 Mar 2008 20:13:13 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Jc8P8-0000Z7-HR
	for grub-devel@gnu.org; Thu, 20 Mar 2008 01:13:11 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Jc8Oo-000622-HC
	for grub-devel@gnu.org; Thu, 20 Mar 2008 01:12:50 +0100
Date: Thu, 20 Mar 2008 01:12:50 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080320001250.GA22998@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
In-Reply-To: ca0f59980803050924v779f67a2x86c7564653423e46@mail.gmail.com
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Journal support for ext2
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
X-List-Received-Date: Thu, 20 Mar 2008 00:13:15 -0000


Hi!

Is this patch supposed to fix > 32-bit disk addressing in filesystems?  I
just setup a ~4 TB hard disk for testing (in qemu), and added a (gpt) partition
at the end of it, surely above the 2 TiB barrier.

What I found puzzling is that grub-emu is capable of listing files in that
partition _without_ this patch.  Any idea why?  This wasn't really supposed
to work was it?

Note: grub itself can't read it yet, but this must be due to disk io problems
(asides from the lba32 limit in bochsbios).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


