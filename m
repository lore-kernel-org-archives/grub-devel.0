Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K24g2-0001f6-1B
	for mharc-grub-devel@gnu.org; Fri, 30 May 2008 09:29:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K24g0-0001e3-62
	for grub-devel@gnu.org; Fri, 30 May 2008 09:29:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K24fz-0001dm-FA
	for grub-devel@gnu.org; Fri, 30 May 2008 09:29:47 -0400
Received: from [199.232.76.173] (port=50158 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K24fz-0001dj-D6
	for grub-devel@gnu.org; Fri, 30 May 2008 09:29:47 -0400
Received: from aybabtu.com ([69.60.117.155]:42572)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K24fy-0004JW-Sc
	for grub-devel@gnu.org; Fri, 30 May 2008 09:29:47 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K24fX-0003HC-Qi
	for grub-devel@gnu.org; Fri, 30 May 2008 15:29:20 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K24fo-0000OO-61
	for grub-devel@gnu.org; Fri, 30 May 2008 15:29:36 +0200
Date: Fri, 30 May 2008 15:29:36 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080530132936.GC962@thorin>
References: <ca0f59980805200322q7415b242mf4f3fd6ba4cc3401@mail.gmail.com>
	<20080528135402.GE26495@thorin>
	<ca0f59980805280753q5f51ce75h88899815958620c9@mail.gmail.com>
	<20080529095812.GA28156@thorin>
	<ca0f59980805290346v40ba9e26vf29ace2ec88462c@mail.gmail.com>
	<57693.195.113.21.148.1212062759.squirrel@drak.ucw.cz>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <57693.195.113.21.148.1212062759.squirrel@drak.ucw.cz>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Scan root device dynamically at startup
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
X-List-Received-Date: Fri, 30 May 2008 13:29:48 -0000

On Thu, May 29, 2008 at 02:05:59PM +0200, Tomáš Ebenlendr wrote:
> 
> Every FAT has serial number, generated when first formating of partition,
> it is only 4 bytes, so it is not as unique as UUID but it suffices.
> 
> Other filesystems often have similar identifiers.

Now that we have a framework for filesystem UUIDs, it should be simple to
support FAT serial numbers like it is done in the ext2 driver.

If you're familiar with FAT, would you like to help us on this?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


