Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jtj6D-0007YZ-WB
	for mharc-grub-devel@gnu.org; Wed, 07 May 2008 08:50:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jtj6B-0007Xd-UE
	for grub-devel@gnu.org; Wed, 07 May 2008 08:50:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jtj6A-0007XP-Dk
	for grub-devel@gnu.org; Wed, 07 May 2008 08:50:19 -0400
Received: from [199.232.76.173] (port=35908 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jtj6A-0007XL-7w
	for grub-devel@gnu.org; Wed, 07 May 2008 08:50:18 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Jtj69-0000KD-RW
	for grub-devel@gnu.org; Wed, 07 May 2008 08:50:18 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Jtj66-0004ui-7e
	for grub-devel@gnu.org; Wed, 07 May 2008 14:50:17 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Jtj53-0004MZ-D9
	for grub-devel@gnu.org; Wed, 07 May 2008 14:49:09 +0200
Date: Wed, 7 May 2008 14:49:09 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080507124909.GB16492@thorin>
References: <fvk979$l9f$1@ger.gmane.org>
	<1209904920.2773.4.camel@localhost.localdomain>
	<20080506150808.GE23773@thorin> <4820A7AE.4080401@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4820A7AE.4080401@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Question about menu.lst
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
X-List-Received-Date: Wed, 07 May 2008 12:50:20 -0000

On Tue, May 06, 2008 at 09:47:10PM +0300, Vesa Jääskeläinen wrote:
> Robert Millan wrote:
> >On Sun, May 04, 2008 at 02:42:00PM +0200, Lubomir Rintel wrote:
> >>Actually, you might want to use UUID or LABEL of the file system instead
> >>of device file name.
> >>
> >>You can get or set UUID or label with tune2fs like this:
> >>
> >># tune2fs -l /dev/sda1		(get information)
> >># tune2fs -L root-fs /dev/sda1	(set label)
> >
> >Would be cool if we had some way to probe for this in GRUB's "search" 
> >command.
> >
> >This would make a lot of the current device.map headache disappear.
> >
> 
> I think labels are already supported :)

Sorry, I was confusing labels with UUIDs.  The problem with labels is that
they aren't garanteed to be unique;  is that correct?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


