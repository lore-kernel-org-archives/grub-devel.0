Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L6PGM-0005zd-Kp
	for mharc-grub-devel@gnu.org; Sat, 29 Nov 2008 07:49:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L6PGK-0005yb-GS
	for grub-devel@gnu.org; Sat, 29 Nov 2008 07:49:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L6PGI-0005x9-6i
	for grub-devel@gnu.org; Sat, 29 Nov 2008 07:49:27 -0500
Received: from [199.232.76.173] (port=35040 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L6PGH-0005wt-LW
	for grub-devel@gnu.org; Sat, 29 Nov 2008 07:49:25 -0500
Received: from aybabtu.com ([69.60.117.155]:35767)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1L6PGH-0008Nh-7z
	for grub-devel@gnu.org; Sat, 29 Nov 2008 07:49:25 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1L6PDA-0004lA-Nk
	for grub-devel@gnu.org; Sat, 29 Nov 2008 13:46:16 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1L6PFF-0001V8-Mm
	for grub-devel@gnu.org; Sat, 29 Nov 2008 13:48:21 +0100
Date: Sat, 29 Nov 2008 13:48:20 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081129124820.GA5612@thorin>
References: <20081122153509.GA576@thorin> <200811252217.18586.okuji@enbug.org>
	<20081128193727.GA7980@thorin> <49311312.2090502@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <49311312.2090502@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] (ata.mod) avoid passing grub_errno to upper layer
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
X-List-Received-Date: Sat, 29 Nov 2008 12:49:28 -0000

On Sat, Nov 29, 2008 at 12:01:54PM +0200, Vesa Jääskeläinen wrote:
> Robert Millan wrote:
> > On Tue, Nov 25, 2008 at 10:17:17PM +0100, Yoshinori K. Okuji wrote:
> >> On Saturday 22 November 2008 16:35:09 Robert Millan wrote:
> >>> When an error is detected by ata.mod during drive scan, it will pass it to
> >>> the upper layer.  This results in GRUB aborting when trying to enter normal
> >>> mode, even if the error is not critical (e.g. affects a drive not used
> >>> during boot).
> >>>
> >>> There are a number of places in ata.mod where these errors could be
> >>> handled, so I'm not sure if my proposed change would be the best approach. 
> >>> Some comment would be appreciated.
> >> This is one way, but I think the upper layer should be more robust against 
> >> errors raised from modules. For example, we can unload a module, and clear 
> >> GRUB_ERRNO, if the init function in this module return an error.
> > 
> > But if the error is specific to a device unit, unloading the module would
> > result in all units of this device class being disabled, which is most likely
> > not what we want.
> > 
> 
> Perhaps this should then be handled on generic code performing the scan?
> 
> Just give unique error type and just ignore the error (or dump it to
> screen) and continue to next device/operation.

What do you mean generic code?  It's all in ata.mod:

  - grub_ata_initialize () invokes grub_pci_iterate (grub_ata_pciinit)

  - grub_ata_pciinit () runs grub_ata_device_initialize () on a few
    prospective device units

  - grub_ata_device_initialize () might return with grub_errno != 0

or you mean in grub_ata_pciiinit() ?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


