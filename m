Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K5QXW-0007k1-E9
	for mharc-grub-devel@gnu.org; Sun, 08 Jun 2008 15:26:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K5QXV-0007is-DQ
	for grub-devel@gnu.org; Sun, 08 Jun 2008 15:26:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K5QXU-0007iN-RE
	for grub-devel@gnu.org; Sun, 08 Jun 2008 15:26:53 -0400
Received: from [199.232.76.173] (port=40096 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K5QXU-0007iG-KF
	for grub-devel@gnu.org; Sun, 08 Jun 2008 15:26:52 -0400
Received: from aybabtu.com ([69.60.117.155]:41555)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K5QXU-0007VR-Ht
	for grub-devel@gnu.org; Sun, 08 Jun 2008 15:26:52 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K5QW6-00005X-6e
	for grub-devel@gnu.org; Sun, 08 Jun 2008 21:25:26 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K5QXC-0000Li-Tn
	for grub-devel@gnu.org; Sun, 08 Jun 2008 21:26:34 +0200
Date: Sun, 8 Jun 2008 21:26:34 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080608192634.GB21687@thorin>
References: <ca0f59980805310354m4d40cd0rc0ea248cb13babb9@mail.gmail.com>
	<20080531113901.GA20946@thorin>
	<ca0f59980805310509r1c066583ra5c6e71c795e8f58@mail.gmail.com>
	<ca0f59980805310809p45b3b99fy5d4b6bd585287c83@mail.gmail.com>
	<20080603210925.GA10712@thorin>
	<ca0f59980806032049i6ae386c0p33d82f793626d147@mail.gmail.com>
	<20080606164300.GA14910@thorin>
	<ca0f59980806061022s336d0b90ie4a4643c3cb66dc0@mail.gmail.com>
	<20080606220318.GA24039@thorin>
	<ca0f59980806062133g17fefa7atb8d4366547600871@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980806062133g17fefa7atb8d4366547600871@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: UUID-based boot (Re: [PATCH] Environment block support for
	grub2)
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
X-List-Received-Date: Sun, 08 Jun 2008 19:26:53 -0000

On Sat, Jun 07, 2008 at 12:33:47PM +0800, Bean wrote:
> 
> Hi,
> 
> I find the post:
> 
> http://lists.gnu.org/archive/html/grub-devel/2008-02/msg00542.html

I completely agree.  The patch I sent makes it rely on UUIDs unconditionaly
because it was just a proof of concept, but my intention is to only use UUIDs
when at grub-install time we determined that there's no reliable way to find
the root drive.

I would handle the following cases in the installer:

  - If the boot drive is the same as the root drive, the BIOS will tell us
    about it at boot time, so we don't use UUIDs.

  - If the root drive is LVM or RAID, we can reliably identify it by its
    LVM or RAID name, so there's no need to ressort to UUIDs.

  - If the boot drive is different than the root drive, often a device.map
    guess will work, but not always.  So we use UUIDs whenever they're
    available.

What do you think?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


