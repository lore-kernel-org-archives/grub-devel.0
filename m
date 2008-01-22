Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHMO5-0008Uf-CT
	for mharc-grub-devel@gnu.org; Tue, 22 Jan 2008 11:54:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHMO0-0008Pe-SA
	for grub-devel@gnu.org; Tue, 22 Jan 2008 11:54:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHMNx-0008NL-Uw
	for grub-devel@gnu.org; Tue, 22 Jan 2008 11:54:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHMNx-0008NH-Qw
	for grub-devel@gnu.org; Tue, 22 Jan 2008 11:54:05 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JHMNx-0002cU-Eg
	for grub-devel@gnu.org; Tue, 22 Jan 2008 11:54:05 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JHMNs-0002ti-UU
	for grub-devel@gnu.org; Tue, 22 Jan 2008 17:54:04 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JHMLo-0004Mx-4K
	for grub-devel@gnu.org; Tue, 22 Jan 2008 17:51:52 +0100
Date: Tue, 22 Jan 2008 17:51:52 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080122165152.GA16578@thorin>
References: <ca0f59980712290105m2565457dx56ce59b5debfeedb@mail.gmail.com>
	<20071230134824.GB21397@thorin> <20080120232435.GB16365@thorin>
	<ca0f59980801212025l719a6f00rff20417ba3022328@mail.gmail.com>
	<20080122135757.GA11484@thorin>
	<ca0f59980801220822w757f19c1na024dbad8c4c9fcf@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980801220822w757f19c1na024dbad8c4c9fcf@mail.gmail.com>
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
X-List-Received-Date: Tue, 22 Jan 2008 16:54:10 -0000

On Wed, Jan 23, 2008 at 12:22:32AM +0800, Bean wrote:
> 	* util/i386/pc/grub-mkimage.c (generate_image) : Add is_linux parameter.
> 	If it's set, use lnxboot.img as header instead of diskboot.img.
> 	(options): Add "linux"|'x' option
> 	(main): Parse --linux|-x option, and pass its value to generate_image.

I don't like this very much.  We don't have grub-mkimage options to concatenate
it with boot.img, so why with lnxboot.img ?

Also, I can only think of very specific situations in which this interface
would be useful (that is, when firmware has only a linux loader).  It makes
sense to me as a compatibility layer, yes.

But it seems you want it as a general-purpose option; for that, why not make
it saner like multiboot?  I don't think it's a good idea to compromise our
boot semantics because of the ones legacy Linux has.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


