Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKXK2-00006a-2d
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 06:11:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKXK0-00005x-L3
	for grub-devel@gnu.org; Thu, 31 Jan 2008 06:11:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKXJz-000051-7Z
	for grub-devel@gnu.org; Thu, 31 Jan 2008 06:11:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKXJy-00004t-JM
	for grub-devel@gnu.org; Thu, 31 Jan 2008 06:11:06 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JKXJy-0007Xs-QL
	for grub-devel@gnu.org; Thu, 31 Jan 2008 06:11:06 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JKXJj-00060B-Pq
	for grub-devel@gnu.org; Thu, 31 Jan 2008 12:10:52 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JKXI2-0003D8-8a
	for grub-devel@gnu.org; Thu, 31 Jan 2008 12:09:06 +0100
Date: Thu, 31 Jan 2008 12:09:06 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080131110906.GC12043@thorin>
References: <ca0f59980801291122i70412c03u2dd4982b1b9c97ac@mail.gmail.com>
	<874pcwl57c.fsf@xs4all.nl>
	<ca0f59980801300713o5da6ad6ck43d70e235633a793@mail.gmail.com>
	<ca0f59980801310038w61dc3815t1521f023cb822bc@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980801310038w61dc3815t1521f023cb822bc@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] eltorito cdrom boot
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
X-List-Received-Date: Thu, 31 Jan 2008 11:11:08 -0000

On Thu, Jan 31, 2008 at 04:38:15PM +0800, Bean wrote:
> Changes in this new version:
> 
> Fix a bug in lnxboot.
> Use macro for magic values.
> Try 3 times when reading from cdrom.
> 
> 2008-01-31  Bean  <bean123ch@gmail.com>
> 
> 	* boot/i396/pc/lnxboot.S (data_start): Add cdrom boot support.

Typo (i396).

Do we really want to mix linux boot with eltorito boot?  Is much core from
original lnxboot reused by eltorito boot?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


