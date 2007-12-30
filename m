Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J8yWv-0002qC-9x
	for mharc-grub-devel@gnu.org; Sun, 30 Dec 2007 08:48:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J8yWu-0002p0-Gc
	for grub-devel@gnu.org; Sun, 30 Dec 2007 08:48:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J8yWs-0002lD-Om
	for grub-devel@gnu.org; Sun, 30 Dec 2007 08:48:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J8yWs-0002kp-JW
	for grub-devel@gnu.org; Sun, 30 Dec 2007 08:48:38 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1J8yWs-0001nQ-Hn
	for grub-devel@gnu.org; Sun, 30 Dec 2007 08:48:38 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1J8yWr-0006qB-77
	for grub-devel@gnu.org; Sun, 30 Dec 2007 14:48:37 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1J8yWe-0005cT-J6
	for grub-devel@gnu.org; Sun, 30 Dec 2007 14:48:24 +0100
Date: Sun, 30 Dec 2007 14:48:24 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071230134824.GB21397@thorin>
References: <ca0f59980712290105m2565457dx56ce59b5debfeedb@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980712290105m2565457dx56ce59b5debfeedb@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] memdisk plus lnxboot extension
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
X-List-Received-Date: Sun, 30 Dec 2007 13:48:40 -0000

On Sat, Dec 29, 2007 at 05:05:16PM +0800, Bean wrote:
> Hi,
> 
> This patch is based on robert's memdisk patch. I also modify lnxboot
> so that it can load the memdisk using initrd. Changes:

I'd really like to keep this separate, and get memdisk merged first.

I recall Marco had some objections to memdisk, so I'd like to get that sorted
out before we start building on it.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


