Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ite3e-0001Qi-Mt
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2007 01:55:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ite3d-0001Ov-4Y
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:55:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ite3b-0001MN-SL
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:55:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ite3b-0001MG-Nj
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:55:03 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Ite3b-0007Dx-3H
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:55:03 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Ite3Z-0005Ga-Ol
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:55:02 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Ite3J-0000qC-Kh
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:54:45 +0100
Date: Sun, 18 Nov 2007 07:54:45 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071118065445.GF20719@thorin>
References: <473b2b28.1219360a.64b9.ffffcf33SMTPIN_ADDED@mx.google.com>
	<94a0ccbc0711150955r1a38cfe8jd1f26ad904da729c@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <94a0ccbc0711150955r1a38cfe8jd1f26ad904da729c@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Grub-devel Digest, Vol 45, Issue 30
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
X-List-Received-Date: Sun, 18 Nov 2007 06:55:05 -0000

On Thu, Nov 15, 2007 at 08:55:54PM +0300, Oleg Strikov wrote:
> Hi,
> 
> >Hi,
> 
> >On Nov 14, 2007 4:48 PM, Oleg Strikov <oleg.strikov@gmail.com> wrote:
> >> Good day!
> >> Ive created my own grub file validation module, but I can only make it by
> >> renaming to standart "hello module" :(
> >>
> >> What ive done:
> >> 1) add my module source into ./commands folder
> >> 2) add validate.mod to pkgdata_MODULES (common.rmk)
> >> 3) add some template data
> >>     # For validate.mod.
> >>     validate_mod_SOURCES = commands/validate.c
> >>     validate_mod_CFLAGS = $(COMMON_CFLAGS)
> >>     validate_mod_LDFLAGS = $(COMMON_LDFLAGS)
> >> to the same file
> >>
> >> What point ive forgotten?
> 
> >make sure you install "ruby".
> 
> >--
> >Bean
> 
> Thank you for your attention, but ive got ruby already :(
> ruby --version
> ruby 1.8.6 (2007-03-13 patchlevel 0) [i486-linux]

Did you check that your module makes its way into common.mk ?  If not, you
might need to regenerate that manually (with genmk.rb < common.rmk > common.mk).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


