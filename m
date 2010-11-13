Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PH40q-0004lV-4S
	for mharc-grub-devel@gnu.org; Fri, 12 Nov 2010 19:30:36 -0500
Received: from [140.186.70.92] (port=45118 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PH40n-0004k6-Ch
	for grub-devel@gnu.org; Fri, 12 Nov 2010 19:30:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PH40m-0007p0-7p
	for grub-devel@gnu.org; Fri, 12 Nov 2010 19:30:33 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:55249)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PH40m-0007ou-3k
	for grub-devel@gnu.org; Fri, 12 Nov 2010 19:30:32 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1PH40k-0002Fo-0q
	for grub-devel@gnu.org; Sat, 13 Nov 2010 00:30:30 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1PH40e-0002VN-00; Sat, 13 Nov 2010 00:30:24 +0000
Date: Sat, 13 Nov 2010 00:30:23 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20101113003023.GR21862@riva.ucam.org>
References: <AANLkTinDNNi3-emidg50GX7Dn5GdciP+2bKVNPdQ04wQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTinDNNi3-emidg50GX7Dn5GdciP+2bKVNPdQ04wQ@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Error in creating the EFI image for Grub2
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
X-List-Received-Date: Sat, 13 Nov 2010 00:30:34 -0000

On Fri, Nov 12, 2010 at 04:20:01PM -0800, Adhyas Avasthi wrote:
> I got the latest sources with bzr. Host is Ubuntu 10.04 x86_64
> Wish to build a x86_64 grub2 efi boot loader image.
> 
> Did the following:
> ./autogen.sh
> ./configure --with-platform=efi
> make
> ./grub-mkimage -d /usr/lib/grub/i386-pc -O x86_64-efi -v

You're trying to build a UEFI image using the BIOS modules in
/usr/lib/grub/i386-pc.  Those modules are incompatible with the
grub-mkimage you just built.

Try (untested) '-d grub-core' instead.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

