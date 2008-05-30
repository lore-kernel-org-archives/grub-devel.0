Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K26Nd-0001wv-Cb
	for mharc-grub-devel@gnu.org; Fri, 30 May 2008 11:18:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K26Nc-0001wX-64
	for grub-devel@gnu.org; Fri, 30 May 2008 11:18:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K26Na-0001wA-Lr
	for grub-devel@gnu.org; Fri, 30 May 2008 11:18:55 -0400
Received: from [199.232.76.173] (port=57466 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K26Na-0001w7-H6
	for grub-devel@gnu.org; Fri, 30 May 2008 11:18:54 -0400
Received: from aybabtu.com ([69.60.117.155]:55267)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K26Na-0002KS-63
	for grub-devel@gnu.org; Fri, 30 May 2008 11:18:54 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K26N3-0003Qw-3M
	for grub-devel@gnu.org; Fri, 30 May 2008 17:18:21 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K26NJ-0005wk-AB
	for grub-devel@gnu.org; Fri, 30 May 2008 17:18:37 +0200
Date: Fri, 30 May 2008 17:18:37 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080530151837.GA7529@thorin>
References: <4840123A.5020003@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4840123A.5020003@isaac.cedarswampstudios.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: macbook EFI experiences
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
X-List-Received-Date: Fri, 30 May 2008 15:18:56 -0000

On Fri, May 30, 2008 at 10:42:02AM -0400, Isaac Dupree wrote:
> okay, I just tried a few days ago's grub2 CVS without patches for i386 
> efi, because presumably if that doesn't work for me then nothing else 
> will either (though it's possible that a working x86-64 would work 
> better for this particular EFI firmware, I suppose)

Actually, I think it's better supported via grub-pc.  In BIOS we have a
workaround for the keyboard bug.  Was there any other kind of trouble?

> The other thing I noticed is, while running grub2-efi, the fan goes on 
> to max speed/noisyness.  (But grub2 isn't intended to be a huge fancy OS 
> so there may be nothing reasonable to do about this.)

Sounds like a firmware bug (busy polling for keyboard input).  Does this
device have an AT keyboard?  Our keyboard driver has the same bug, too, but
at least we can fix it ;-)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


