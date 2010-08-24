Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Onr9a-0002hP-5V
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2010 06:54:54 -0400
Received: from [140.186.70.92] (port=56077 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Onr9X-0002hG-HI
	for grub-devel@gnu.org; Tue, 24 Aug 2010 06:54:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Onr9W-0004BT-Ae
	for grub-devel@gnu.org; Tue, 24 Aug 2010 06:54:51 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:37689)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Onr9W-0004BG-5S
	for grub-devel@gnu.org; Tue, 24 Aug 2010 06:54:50 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Onr9U-0006Wz-IL
	for grub-devel@gnu.org; Tue, 24 Aug 2010 10:54:48 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Onr9T-0007vn-00; Tue, 24 Aug 2010 11:54:47 +0100
Date: Tue, 24 Aug 2010 11:54:47 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100824105447.GY21862@riva.ucam.org>
References: <AANLkTik3JNoyx=PFgJZyJTWzParZOmF7+TDnAWRn1hRd@mail.gmail.com>
	<AANLkTinKiF0fjx8S5Wvjz0KLiKW9uwFLpChLXLmL7ui9@mail.gmail.com>
	<AANLkTikn-inWp0DakoDxasUnHc2Y5tTML0NJFBa6GmT6@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTikn-inWp0DakoDxasUnHc2Y5tTML0NJFBa6GmT6@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Automake build system merge into mainline
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 24 Aug 2010 10:54:53 -0000

On Tue, Aug 24, 2010 at 03:40:42PM +0530, KESHAV P.R. wrote:
> On Tue, Aug 24, 2010 at 13:02, BVK Chaitanya <bvk.groups@gmail.com> wrote:
> > On Tue, Aug 24, 2010 at 12:08 PM, KESHAV P.R. <skodabenz@gmail.com> wrote:
> >> Is it possible to include btrfs
> >> http://lists.gnu.org/archive/html/grub-devel/2010-08/msg00020.html in
> >> grub-extras atleast untill the GPL version issues are sorted out.
> >> Please include config support for x86_64-efi also. Thank you.
> >
> > I assume you mean, grub-extras with x86_64-efi platform and yes i will.
> 
> I want btrfs support
> https://code.launchpad.net/~csurbhi/btrfs-grub2/btrfs-grub2 or
> grub-devel patches to be integrated into grub-extras for the time
> being,

You can't just ignore legal issues like that.  We can't do this until
the legal issues are resolved.

(I'd love to, since Surbhi is a colleague of mine and she's worked hard
on this, but we would be in breach of various people's licences by doing
so without permission.)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

