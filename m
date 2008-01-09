Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCc0m-0001sd-Aq
	for mharc-grub-devel@gnu.org; Wed, 09 Jan 2008 09:34:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCc0l-0001q9-08
	for grub-devel@gnu.org; Wed, 09 Jan 2008 09:34:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCc0j-0001nL-G0
	for grub-devel@gnu.org; Wed, 09 Jan 2008 09:34:30 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCc0j-0001n3-BG
	for grub-devel@gnu.org; Wed, 09 Jan 2008 09:34:29 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JCc0i-0004ve-VY
	for grub-devel@gnu.org; Wed, 09 Jan 2008 09:34:29 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JCc0f-0004Q5-Sw
	for grub-devel@gnu.org; Wed, 09 Jan 2008 15:34:28 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JCbyz-0000ma-Ew
	for grub-devel@gnu.org; Wed, 09 Jan 2008 15:32:41 +0100
Date: Wed, 9 Jan 2008 15:32:41 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080109143241.GB2684@thorin>
References: <ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
	<ca0f59980801080511qa2de925x6844e84e7d1504d1@mail.gmail.com>
	<1199798453.7601.17.camel@localhost.localdomain>
	<20080108150140.GA470@thorin> <20080108152102.GA13078@thorin>
	<1199826360.6104.19.camel@peder.flower>
	<20080108215515.GA7346@thorin>
	<1199869237.6137.2.camel@peder.flower>
	<20080109114134.GB11819@thorin>
	<1199885788.12433.52.camel@peder.flower>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1199885788.12433.52.camel@peder.flower>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] force load of lvm and raid before entering normal mode
	(Re: LVM on debian)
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
X-List-Received-Date: Wed, 09 Jan 2008 14:34:31 -0000

On Wed, Jan 09, 2008 at 02:36:28PM +0100, Jan Nieuwenhuizen wrote:
> Robert Millan writes:
> 
> > I reworked and cleaned up the patch a bit.  Please, can you test this one?
> 
> This has lvm after biosdisk, which looks ok.
> 
>     grub-mkimage --output=/boot/grub/core.img --prefix=/tmp/boot/grub ext2 biosdisk lvm _chain
> 
> Haven't boot-tested this yet, but should be ok.

That's fine.  You could also test `update-grub' though.  Well, not you, someone
who has LVM in /usr but not in /boot.

> Btw, I'm editing grub-install all the time to not really install, what about a 
> --dry-run option?  (patch against your version attached)

Not sure what will others think, but I don't see this as something useful
enough for the general user to justify the added complexity.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


