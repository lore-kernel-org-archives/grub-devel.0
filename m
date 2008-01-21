Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JH3sm-000215-CE
	for mharc-grub-devel@gnu.org; Mon, 21 Jan 2008 16:08:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JH3sl-0001yG-7W
	for grub-devel@gnu.org; Mon, 21 Jan 2008 16:08:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JH3sj-0001tU-FY
	for grub-devel@gnu.org; Mon, 21 Jan 2008 16:08:38 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JH3sj-0001tH-97
	for grub-devel@gnu.org; Mon, 21 Jan 2008 16:08:37 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JH3si-0005fX-Un
	for grub-devel@gnu.org; Mon, 21 Jan 2008 16:08:37 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JH3sg-0001C0-Eq
	for grub-devel@gnu.org; Mon, 21 Jan 2008 22:08:36 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JH3qr-00042X-2W
	for grub-devel@gnu.org; Mon, 21 Jan 2008 22:06:41 +0100
Date: Mon, 21 Jan 2008 22:06:41 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080121210641.GC15119@thorin>
References: <20080121165209.GA2557@thorin> <1200937626.4686.17.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1200937626.4686.17.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] memdisk + grub-mkrescue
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
X-List-Received-Date: Mon, 21 Jan 2008 21:08:39 -0000

On Mon, Jan 21, 2008 at 12:47:06PM -0500, Pavel Roskin wrote:
> On Mon, 2008-01-21 at 17:52 +0100, Robert Millan wrote:
> > These two were predestined to get together..  attached patch for their
> > wedding.
> > 
> > Comments?
> 
> I really like the ability to add more things than just modules
> (especially grub.cfg and fonts).  Is that the main motivation for your
> patch?  Or you have some other things in mind?

Yes, that's it.  Specially for situations in which there's no other way
(like netboot images, or in the future coreboot when it works on ELF).

> I don't quite understand why "biosdisk" needs to be mandatory.  I guess
> it's not initialized by default, so that it doesn't conflict with the
> ata module.  But ata can load on top of biosdisk (but not the other way
> around).

I just added it because we don't seem to have a way to define which modules
should be autoloaded (other than grub.cfg itself).  And I'm afraid not loading
it by default will confuse users.  I don't know how to improve this, but ideas
are welcome, of course.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


