Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SABII-0004pn-2s
	for mharc-grub-devel@gnu.org; Tue, 20 Mar 2012 22:28:58 -0400
Received: from eggs.gnu.org ([208.118.235.92]:60031)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1SABIF-0004pI-3U
	for grub-devel@gnu.org; Tue, 20 Mar 2012 22:28:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1SABID-0000yZ-CN
	for grub-devel@gnu.org; Tue, 20 Mar 2012 22:28:54 -0400
Received: from qmta01.westchester.pa.mail.comcast.net ([76.96.62.16]:58578)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jlcenter@comcast.net>) id 1SABID-0000yL-8U
	for grub-devel@gnu.org; Tue, 20 Mar 2012 22:28:53 -0400
Received: from omta02.westchester.pa.mail.comcast.net ([76.96.62.19])
	by qmta01.westchester.pa.mail.comcast.net with comcast
	id o2RW1i0070QuhwU512Us7a; Wed, 21 Mar 2012 02:28:52 +0000
Received: from sz0019.wc.mail.comcast.net ([76.96.58.67])
	by omta02.westchester.pa.mail.comcast.net with comcast
	id o2Us1i00A1T1lLC3N2Us9J; Wed, 21 Mar 2012 02:28:52 +0000
Date: Wed, 21 Mar 2012 02:28:52 +0000 (UTC)
From: jlcenter@comcast.net
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <684197074.276651.1332296932720.JavaMail.root@sz0019a.westchester.pa.mail.comcast.net>
In-Reply-To: <4F685D14.1080301@gmail.com>
Subject: Re: Configure options questions
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Originating-IP: [98.225.199.152]
X-Mailer: Zimbra 6.0.13_GA_2944 (ZimbraWebClient - FF3.0
	(Linux)/6.0.13_GA_2944)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.62.16
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 21 Mar 2012 02:28:56 -0000



----- Original Message -----
From: "Vladimir '=CF=86-coder/phcoder' Serbinenko" <phcoder@gmail.com>
To: grub-devel@gnu.org
Sent: Tuesday, March 20, 2012 6:33:56 AM
Subject: Re: Configure options questions

On 20.03.2012 03:59, jlcenter@comcast.net wrote:
> various modules
Exact error message?

Hi Vladimir,

Just to followup on this, I was able to use my iPad's camera to capture the=
 boot sequence & here's what the messages were:

error: file "/@/boot/grub/i386-pc/raid.mod" not found.
error: file "/@/boot/grub/i386-pc/efi_gop.mod" not found.
error: file "/@/boot/grub/i386-pc/efi_uga.mod" not found.
error: file "/@/boot/grub/locale/en.mo.gz" not found.
error: no suitable video mode found.
error: no video mode activated.
error: file "/@/boot/grub/i386-pc/efi_gop.mod" not found.
error: file "/@/boot/grub/i386-pc/efi_uga.mod" not found.
  Booting "Ubuntu, with Linux 3.2.0-17-generic"
error: sparse file not allowed.

The last message is a known problem with grubenv on btrfs.  The other error=
 messages I think have to do with the Gigabyte hybrid BIOS, which can handl=
e drives larger than 2TB.  (My MB is a Gigabyte X58A-UD3Rv2.)  GRUB is dete=
cting this at boot & tries to configure it, though my drives are 1TB.  I di=
dn't build the efi support, only the bios support so these files don't exis=
t in i386-pc, & that's why these messages are appearing.

After this, the boot does proceed, but I still have the initramfs problem. =
 So, GRUB does appear to be working correctly & the configure options do ap=
pear to be the minimum I need.

Thanks for your help!

    -John

