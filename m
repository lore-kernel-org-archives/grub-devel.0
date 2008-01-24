Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JI0MS-0008PQ-TQ
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2008 06:35:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JI0MR-0008P7-64
	for grub-devel@gnu.org; Thu, 24 Jan 2008 06:35:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JI0MP-0008OI-Ec
	for grub-devel@gnu.org; Thu, 24 Jan 2008 06:35:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JI0MP-0008OB-0w
	for grub-devel@gnu.org; Thu, 24 Jan 2008 06:35:09 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JI0MO-0002ym-HV
	for grub-devel@gnu.org; Thu, 24 Jan 2008 06:35:08 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JI0MF-0007IR-1Z
	for grub-devel@gnu.org; Thu, 24 Jan 2008 12:35:02 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JI0K4-0000eS-Nh
	for grub-devel@gnu.org; Thu, 24 Jan 2008 12:32:44 +0100
Date: Thu, 24 Jan 2008 12:32:44 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080124113244.GA2249@thorin>
References: <20080122135757.GA11484@thorin> <873asoudkm.fsf@xs4all.nl>
	<ca0f59980801230818r7978a084o8c75de8ff6269795@mail.gmail.com>
	<ca0f59980801231101k146c19e8g3a305a20f6b630a2@mail.gmail.com>
	<20080123191449.GB15742@thorin>
	<ca0f59980801231124u3f01c4fbv9eaf53f11cf4b358@mail.gmail.com>
	<20080123201534.GA25534@thorin>
	<ca0f59980801231304q41a25f54q4db1bafa20a2ceab@mail.gmail.com>
	<20080123211506.GA27338@thorin>
	<ca0f59980801231940t114abdd9kbee2beb603c04e2b@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980801231940t114abdd9kbee2beb603c04e2b@mail.gmail.com>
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
X-List-Received-Date: Thu, 24 Jan 2008 11:35:11 -0000

On Thu, Jan 24, 2008 at 11:40:25AM +0800, Bean wrote:
> On Jan 24, 2008 5:15 AM, Robert Millan <rmh@aybabtu.com> wrote:
> >
> > On Thu, Jan 24, 2008 at 05:04:56AM +0800, Bean wrote:
> > > On Jan 24, 2008 4:15 AM, Robert Millan <rmh@aybabtu.com> wrote:
> > > > The region where memdisk is normally put has no size limit, only the core
> > > > image itself does.  Why not load it at the same address?
> > >
> > > I just check, the lzo decompression will overwrite the area, so we
> > > can't copy initrd there.
> >
> > So where does your code copy it?
> 
> currently, i don't copy it. i save the initrd address to variable
> grub_memdisk_image_addr, which is then used by grub_arch_memdisk_addr
> to locate the memdisk.

Sorry, my question was confusing;  what I meant is, where is it located when
core.img is started.  But Just checked in our Linux loader, and it seems to be
at a very high address.

However, a very high address doesn't garantee that it won't be overwritten by
lzo decompression, just makes it less likely.

Overall, this is why I don't like having to stick to a particular boot
mechanism.  If our goal is overcome the size limit in memdisk, why not design
the boot mechanism ourselves?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


