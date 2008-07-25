Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KMUH1-0007VR-FE
	for mharc-grub-devel@gnu.org; Fri, 25 Jul 2008 16:52:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KMUH0-0007U1-Al
	for grub-devel@gnu.org; Fri, 25 Jul 2008 16:52:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KMUGy-0007SO-LE
	for grub-devel@gnu.org; Fri, 25 Jul 2008 16:52:21 -0400
Received: from [199.232.76.173] (port=53041 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KMUGy-0007SA-GU
	for grub-devel@gnu.org; Fri, 25 Jul 2008 16:52:20 -0400
Received: from aybabtu.com ([69.60.117.155]:45981)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KMUGy-0002E1-0C
	for grub-devel@gnu.org; Fri, 25 Jul 2008 16:52:20 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KMUAl-0005TO-1j
	for grub-devel@gnu.org; Fri, 25 Jul 2008 22:45:55 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KMUG3-0004wo-KD
	for grub-devel@gnu.org; Fri, 25 Jul 2008 22:51:23 +0200
Date: Fri, 25 Jul 2008 22:51:23 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080725205123.GG18149@thorin>
References: <ca0f59980807250028r1a1f7632ka14f3a21481092f2@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980807250028r1a1f7632ka14f3a21481092f2@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Ignore case when opening files in FAT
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
X-List-Received-Date: Fri, 25 Jul 2008 20:52:22 -0000

On Fri, Jul 25, 2008 at 03:28:45PM +0800, Bean wrote:
> Hi,
> 
> As FAT is basically a case insensitive file system, we should ignore
> case when opening files.

I don't agree with this.  FAT itself just stores names in ASCII, which
provides both cases.  It's up to the reader whether to be case sensitive
or not (btw I recall this was discussed before).

IMHO, case unsensitivity is a bug.  It's only included in EFI for legacy
reasons.

> For example, normally efi image would be placed in EFI/grub directory.
> After startup, the prefix would be set to something like
> (hd0,1)/EFI/grub/. But inside grub, it convert pathname to lowercase,
> EFI would become efi, so grub can't open it anymore.

If the problem is that GRUB converts pathnames to lowercase, why not drop
that conversion and let filenames be of any case?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


