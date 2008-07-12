Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHh0Y-0002rw-0W
	for mharc-grub-devel@gnu.org; Sat, 12 Jul 2008 11:27:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHh0X-0002rr-4q
	for grub-devel@gnu.org; Sat, 12 Jul 2008 11:27:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHh0W-0002re-Bi
	for grub-devel@gnu.org; Sat, 12 Jul 2008 11:27:32 -0400
Received: from [199.232.76.173] (port=56951 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHh0W-0002rb-9W
	for grub-devel@gnu.org; Sat, 12 Jul 2008 11:27:32 -0400
Received: from aybabtu.com ([69.60.117.155]:59664)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KHh0W-0000fr-0w
	for grub-devel@gnu.org; Sat, 12 Jul 2008 11:27:32 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KHgvf-0003eJ-0R
	for grub-devel@gnu.org; Sat, 12 Jul 2008 17:22:32 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KHgzd-0001NY-OE
	for grub-devel@gnu.org; Sat, 12 Jul 2008 17:26:37 +0200
Date: Sat, 12 Jul 2008 17:26:37 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080712152637.GA5235@thorin>
References: <486617C1.3040705@isaac.cedarswampstudios.org>
	<ca0f59980806280455u3fb0afe9s40bc502339c21f89@mail.gmail.com>
	<486820D7.2030404@isaac.cedarswampstudios.org>
	<ca0f59980806292205r7e7a000bs35c014e866471d92@mail.gmail.com>
	<486FFD84.5000607@isaac.cedarswampstudios.org>
	<ca0f59980807052131s5ecaabb6ge04e1a0299d4fab0@mail.gmail.com>
	<487392C9.40208@isaac.cedarswampstudios.org>
	<ca0f59980807080931j158f133dpe08c964bf8e806d1@mail.gmail.com>
	<20080712144131.GE25455@thorin>
	<ca0f59980807120816j1cc3dfaewe18960abfa20091f@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980807120816j1cc3dfaewe18960abfa20091f@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] New x86_64 EFI patch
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
X-List-Received-Date: Sat, 12 Jul 2008 15:27:33 -0000

On Sat, Jul 12, 2008 at 11:16:31PM +0800, Bean wrote:
> On Sat, Jul 12, 2008 at 10:41 PM, Robert Millan <rmh@aybabtu.com> wrote:
> > On Wed, Jul 09, 2008 at 12:31:53AM +0800, Bean wrote:
> >> > -- I tried passing video=intelfb to linux; it worked under grub2-pc but
> >> > didn't improve anything under efi.
> >>
> >> intelfb doesn't work. The only way to see console in efi is to use
> >> video=vesafb or video=efifb.
> >
> > How come?  I thought intelfb used the bare hardware.
> 
> The video register in efi mode is not setup in the same way as bios.
> There are two sets of register. In EFI, set A is completely zero,
> while set B have non-zero value. But in bios mode, both set have
> non-zero value. I guess this is because bios have text and graphic
> mode, while efi only have graphic mode. (text mode in efi is emulated)

But isn't intelfb supposed to access the hardware without any support
from bios/vesa or efi?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


