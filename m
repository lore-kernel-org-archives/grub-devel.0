Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JGjYT-00007J-4z
	for mharc-grub-devel@gnu.org; Sun, 20 Jan 2008 18:26:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JGjYR-00006w-Sc
	for grub-devel@gnu.org; Sun, 20 Jan 2008 18:26:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JGjYP-00006b-Ov
	for grub-devel@gnu.org; Sun, 20 Jan 2008 18:26:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JGjYP-00006X-LB
	for grub-devel@gnu.org; Sun, 20 Jan 2008 18:26:17 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JGjYP-0007ag-9V
	for grub-devel@gnu.org; Sun, 20 Jan 2008 18:26:17 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JGjYM-0007dN-Gy
	for grub-devel@gnu.org; Mon, 21 Jan 2008 00:26:16 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JGjWl-0004ao-9N
	for grub-devel@gnu.org; Mon, 21 Jan 2008 00:24:35 +0100
Date: Mon, 21 Jan 2008 00:24:35 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080120232435.GB16365@thorin>
References: <ca0f59980712290105m2565457dx56ce59b5debfeedb@mail.gmail.com>
	<20071230134824.GB21397@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20071230134824.GB21397@thorin>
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
X-List-Received-Date: Sun, 20 Jan 2008 23:26:20 -0000

On Sun, Dec 30, 2007 at 02:48:24PM +0100, Robert Millan wrote:
> On Sat, Dec 29, 2007 at 05:05:16PM +0800, Bean wrote:
> > Hi,
> > 
> > This patch is based on robert's memdisk patch. I also modify lnxboot
> > so that it can load the memdisk using initrd. Changes:
> 
> I'd really like to keep this separate, and get memdisk merged first.
> 
> I recall Marco had some objections to memdisk, so I'd like to get that sorted
> out before we start building on it.

memdisk is merged now, but as for supporting an initrd hack to load it, I'm not
sure if that's a good idea.

Currently, you can do:

  grub-mkimage -m filesystem -o core.img
  cat lnxboot.img core.img > linux_image

what you propose would be:

  grub-mkimage -o core.img
  cat lnxboot.img core.img > linux_image
  [ use filesystem as initrd ]

but, what is the advantage in that?  Is there any use case in which the first
option is not good but the second is?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


