Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KCv0r-0006Xp-4H
	for mharc-grub-devel@gnu.org; Sun, 29 Jun 2008 07:24:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KCv0p-0006X5-D7
	for grub-devel@gnu.org; Sun, 29 Jun 2008 07:24:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KCv0m-0006Wl-LP
	for grub-devel@gnu.org; Sun, 29 Jun 2008 07:24:06 -0400
Received: from [199.232.76.173] (port=37851 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KCv0m-0006Wi-IK
	for grub-devel@gnu.org; Sun, 29 Jun 2008 07:24:04 -0400
Received: from aybabtu.com ([69.60.117.155]:44839)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KCv0m-0004w0-Cn
	for grub-devel@gnu.org; Sun, 29 Jun 2008 07:24:04 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KCuxF-0000lV-6z
	for grub-devel@gnu.org; Sun, 29 Jun 2008 13:20:27 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KCuzy-0000cl-Hj
	for grub-devel@gnu.org; Sun, 29 Jun 2008 13:23:14 +0200
Date: Sun, 29 Jun 2008 13:23:14 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080629112314.GB2347@thorin>
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
	<20080626141354.GC7511@thorin>
	<ca0f59980806260834v4dc34415r87b93647229f002c@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980806260834v4dc34415r87b93647229f002c@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: macbook keyboard workaround (Re: [PATCH] Loading windows in
	macbook)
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
X-List-Received-Date: Sun, 29 Jun 2008 11:24:07 -0000

On Thu, Jun 26, 2008 at 11:34:07PM +0800, Bean wrote:
> On Thu, Jun 26, 2008 at 10:13 PM, Robert Millan <rmh@aybabtu.com> wrote:
> > On Wed, Jun 25, 2008 at 04:11:18AM +0800, Bean wrote:
> >> Hi,
> >>
> >> This patch fix two problem that can cause problem for grub-pc in macbook.
> >
> > Somewhat unrelated but, it just made me remember:
> >
> > I received reports that performing the keyboard workaround for macbook
> > twice would hang GRUB.  This is typically done when chain-loading GRUB 2
> > core.img from GRUB Legacy.
> >
> > Does this sound plausible?  Is the workaround in GRUB 2 meant to support
> > system states in which it has already been performed?
> >
> 
> The keyboard patch for grub2 should not affect system state. It's
> basically a polling mode read, with halt to prevent busy waiting.
> Also, I have tried chainloading core.img from grub2, and it works
> fine.

Strange.. does it work for you if you chainload it from GRUB Legacy?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


