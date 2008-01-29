Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJqP4-0002r0-Lp
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 08:21:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJqP2-0002py-Hp
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:21:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJqOy-0002nP-W5
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:21:28 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJqOy-0002nH-Ia
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:21:24 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJqOy-0000bo-GZ
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:21:24 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JJqOv-0001RQ-D7; Tue, 29 Jan 2008 14:21:23 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JJqNC-0006ux-W4; Tue, 29 Jan 2008 14:19:34 +0100
Date: Tue, 29 Jan 2008 14:19:34 +0100
From: Robert Millan <rmh@aybabtu.com>
To: tgingold@free.fr
Message-ID: <20080129131934.GB26291@thorin>
References: <20080128160905.GA2739@saphi> <20080128165504.GB9715@thorin>
	<20080129051252.GA2504@saphi> <20080129095922.GA31756@thorin>
	<1201602926.479f016e27f08@imp.free.fr>
	<20080129113219.GA22894@thorin>
	<1201611409.479f22918bed6@imp.free.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1201611409.479f22918bed6@imp.free.fr>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: IA64 port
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
X-List-Received-Date: Tue, 29 Jan 2008 13:21:28 -0000

On Tue, Jan 29, 2008 at 01:56:49PM +0100, tgingold@free.fr wrote:
> Quoting Robert Millan <rmh@aybabtu.com>:
> 
> > On Tue, Jan 29, 2008 at 11:35:26AM +0100, tgingold@free.fr wrote:
> > > Quoting Robert Millan <rmh@aybabtu.com>:
> > > > > > Why is this needed?  I'm not sure if it's good to exploit this
> > > > "unreliability"
> > > > > > feature that fat provides us ;-)
> > > > >
> > > > > On EFI, the prefix is extracted from an EFI path, whose case may not
> > match
> > > > > the FAT entries.
> > > >
> > > > Can you be more specific about this?  What do the specs say?  We wrote
> > > > /boot/grub ourselves via grub-install;  is an EFI-compliant firmware
> > > > allowed to actively mess up case in paths we provided?
> > >
> > > On EFI, we don't really know where grub is stored.  There is a filesystem
> > > layout convention we'd better to follow.  As a consequence, we extract the
> > > path from an EFI structure (I didn't write this code - it's in the EFI
> > common
> > > code).
> >
> > What would you think of case-insensitive search in grub_efi_set_prefix() ?
> 
> You mean walking the filesystem in grub_efi_set_prefix ?  Humm, this looks
> like a hack.

It does, I admit ;-).  From my POV, it's a workaround for a bug, and it's not
so strange that workarounds tend to look like ugly hacks.

Anyway, does EFI replace the string with a case-unsensitive equivalent in
practise?

> The filesystem may not be FAT and there may be no way to read
> directory entries (eg tftp - even if not yet supported).

You can still do this kind of search by stating for a lot of specific files
instead of iterating.  This would be a PITA, though :-(

> If you really don't like it I can put it away for now.  Grub should work
> without this patch in most cases.

Could you wait untill the maintainers have their say on this?  If Marco or
Okuji think it is fine, I have no objection then.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


