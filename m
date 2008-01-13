Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JE0bb-0002Yx-DF
	for mharc-grub-devel@gnu.org; Sun, 13 Jan 2008 06:02:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JE0bZ-0002Xk-Ey
	for grub-devel@gnu.org; Sun, 13 Jan 2008 06:02:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JE0bY-0002X5-UU
	for grub-devel@gnu.org; Sun, 13 Jan 2008 06:02:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JE0bY-0002Ww-Sa
	for grub-devel@gnu.org; Sun, 13 Jan 2008 06:02:16 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JE0bY-0001Wa-LD
	for grub-devel@gnu.org; Sun, 13 Jan 2008 06:02:16 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JE0ZZ-0003NV-NJ
	for grub-devel@gnu.org; Sun, 13 Jan 2008 12:00:14 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JE0XC-00061c-KG
	for grub-devel@gnu.org; Sun, 13 Jan 2008 11:57:46 +0100
Date: Sun, 13 Jan 2008 11:57:46 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080113105746.GB22839@thorin>
References: <1200146498.2903.13.camel@sycorax> <20080112150447.GA412@thorin>
	<20080112151203.GA751@thorin> <1200173383.2930.14.camel@sycorax>
	<20080112232628.GA21256@thorin> <1200183163.2930.21.camel@sycorax>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1200183163.2930.21.camel@sycorax>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: (still ?) root on LVM problems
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
X-List-Received-Date: Sun, 13 Jan 2008 11:02:17 -0000

On Sun, Jan 13, 2008 at 01:12:42AM +0100, Jean-Christophe Haessig wrote:
> Le dimanche 13 janvier 2008 à 00:26 +0100, Robert Millan a écrit :
> 
> > Try re-running grub-setup with verbose flag on, and see what it prints.
> 
> orion:/test/grub2# /usr/local/sbin/grub-setup --verbose '(hd1)'
> grub-setup: info: prefix = /grub
> grub-setup: info: changing current directory to /dev/mapper
> grub-setup: info: getting the size of /boot/grub/boot.img
> grub-setup: info: reading /boot/grub/boot.img
> grub-setup: info: getting the size of /boot/grub/boot.img
> grub-setup: info: getting the size of /boot/grub/core.img
> grub-setup: info: reading /boot/grub/core.img
> grub-setup: info: getting the size of /boot/grub/core.img
> grub-setup: info: the size of hd1 is 40088160
> grub-setup: info: setting the root device to `vg0-boot'
> grub-setup: info: opening the device `/dev/hdc'
> grub-setup: info: will embed the core image into after the MBR
> grub-setup: info: dos partition is -2, bsd partition is -2, prefix is
> (vg0-boot)/grub
> grub-setup: info: opening the device `/dev/hdc'
> grub-setup: info: opening the device `/dev/hdc'
> grub-setup: info: opening the device `/dev/hdc'
> grub-setup: info: opening the device `/dev/hdc'
> 
> What is this stuff about dos and bsd partitions ? There are no dos nor
> bsd partitions on that disk.

Don't worry about that, it's just unfortunate naming.

> Grub-setup states that it "will embed the core image into after the
> MBR", which I believe is bad, since the lvm data is here.

LVM doesn't reserve any space at the beginning of its partitions?  Most
filesystems do.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


