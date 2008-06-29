Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KD49I-0003PS-5L
	for mharc-grub-devel@gnu.org; Sun, 29 Jun 2008 17:09:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KD49G-0003Oi-QJ
	for grub-devel@gnu.org; Sun, 29 Jun 2008 17:09:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KD49E-0003No-U9
	for grub-devel@gnu.org; Sun, 29 Jun 2008 17:09:26 -0400
Received: from [199.232.76.173] (port=53540 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KD49E-0003Ni-On
	for grub-devel@gnu.org; Sun, 29 Jun 2008 17:09:24 -0400
Received: from aybabtu.com ([69.60.117.155]:55320)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KD49E-0002Eh-O3
	for grub-devel@gnu.org; Sun, 29 Jun 2008 17:09:24 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KD45g-0002Pu-IO
	for grub-devel@gnu.org; Sun, 29 Jun 2008 23:05:45 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KD48V-0007Qe-9s
	for grub-devel@gnu.org; Sun, 29 Jun 2008 23:08:39 +0200
Date: Sun, 29 Jun 2008 23:08:39 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080629210839.GB24784@thorin>
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
	<20080626141354.GC7511@thorin>
	<ca0f59980806260834v4dc34415r87b93647229f002c@mail.gmail.com>
	<20080629112314.GB2347@thorin>
	<ca0f59980806290443l608efdefq2782f90d316e5daf@mail.gmail.com>
	<20080629173649.GA1982@thorin>
	<ca0f59980806291056nb0b474el7ef3a67ca5d7fc53@mail.gmail.com>
	<4867CE2B.2090604@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4867CE2B.2090604@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: macbook keyboard workaround (Re: [PATCH] Loading windows
	in	macbook)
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
X-List-Received-Date: Sun, 29 Jun 2008 21:09:27 -0000

On Sun, Jun 29, 2008 at 09:02:19PM +0300, Vesa Jääskeläinen wrote:
> Bean wrote:
> >On Mon, Jun 30, 2008 at 1:36 AM, Robert Millan <rmh@aybabtu.com> wrote:
> >>On Sun, Jun 29, 2008 at 07:43:13PM +0800, Bean wrote:
> >>>>Strange.. does it work for you if you chainload it from GRUB Legacy?
> >>>Hi,
> >>>
> >>>But grub legacy should have the keyboard issue as well, is there a
> >>>patch for it ?
> >>In the debian version we have this patch:
> >>
> >> http://svn.debian.org/viewsvn/pkg-grub/grub/trunk/debian/patches/intelmac.diff?rev=215&view=log
> >
> >Hi,
> >
> >Oh, that patch uses busy waiting, is it good ?
> >
> >Anyway, I just try chainloading core.img from grub legacy, it's ok,
> >the keyboard doesn't hang.
> 
> Busy looping is the last thing we want to have.
> 
> If this is the way for mac, then detect mac and add workaround for only it.

This is from the patch we had for GRUB Legacy in Debian.  Don't worry about
it, official GRUB 2 has a proper hack Bean made.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


