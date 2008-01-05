Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JB7vD-0005Xe-QO
	for mharc-grub-devel@gnu.org; Sat, 05 Jan 2008 07:14:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JB7vB-0005Vk-RO
	for grub-devel@gnu.org; Sat, 05 Jan 2008 07:14:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JB7v9-0005Tb-Tk
	for grub-devel@gnu.org; Sat, 05 Jan 2008 07:14:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JB7v9-0005TO-Lh
	for grub-devel@gnu.org; Sat, 05 Jan 2008 07:14:35 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JB7v9-0001ol-J2
	for grub-devel@gnu.org; Sat, 05 Jan 2008 07:14:35 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JB7v8-0002u1-4r
	for grub-devel@gnu.org; Sat, 05 Jan 2008 13:14:34 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JB7tk-0005Sf-PW
	for grub-devel@gnu.org; Sat, 05 Jan 2008 13:13:08 +0100
Date: Sat, 5 Jan 2008 13:13:08 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080105121308.GF20032@thorin>
References: <20080102170533.GA29024@thorin> <1199495899.25368.10.camel@dv>
	<20080105115057.GE19370@thorin>
	<200801051304.24463.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200801051304.24463.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] memtest86+ fix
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
X-List-Received-Date: Sat, 05 Jan 2008 12:14:38 -0000

On Sat, Jan 05, 2008 at 01:04:24PM +0100, Yoshinori K. Okuji wrote:
> On Saturday 05 January 2008 12:50, Robert Millan wrote:
> > On Fri, Jan 04, 2008 at 08:18:19PM -0500, Pavel Roskin wrote:
> > > On Sat, 2008-01-05 at 02:09 +0100, Yoshinori K. Okuji wrote:
> > > > "big_loaded" sounds horrible to me. How about
> > > > grub_linux_big_image_loaded?
> > >
> > > "big image" is normally abbreviated as bzimage, as opposed to zimage, so
> > > I would suggest something of this kind:
> > >
> > > grub_is_bzimage
> > > grub_linux_is_bzimage
> > > grub_bzimage_loaded
> > > grub_linux_bzimage_loaded
> >
> > Any name that matches "grub_linux_.*" is fine with me.  Can we just agree
> > on something ?  There are people waiting to use memtest86+ !  :-)
> 
> grub_linux_is_bzimage sounds good to me.

Ok, committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


