Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VeXG5-0008H4-Ht
	for mharc-grub-devel@gnu.org; Thu, 07 Nov 2013 16:36:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54484)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bjzhang@suse.com>) id 1VeFe0-0005rU-HG
	for grub-devel@gnu.org; Wed, 06 Nov 2013 21:48:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bjzhang@suse.com>) id 1VeFdv-0000zL-Dv
	for grub-devel@gnu.org; Wed, 06 Nov 2013 21:48:28 -0500
Received: from soto.provo.novell.com ([137.65.250.214]:56075)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bjzhang@suse.com>) id 1VeFdv-0000yc-5W
	for grub-devel@gnu.org; Wed, 06 Nov 2013 21:48:23 -0500
Received: from INET-RELAY2-MTA by soto.provo.novell.com
	with Novell_GroupWise; Wed, 06 Nov 2013 19:48:19 -0700
Message-Id: <527B6FED0200003000071F7B@soto.provo.novell.com>
X-Mailer: Novell GroupWise Internet Agent 12.0.2 
Date: Wed, 06 Nov 2013 19:48:13 -0700
From: "Bamvor Jian Zhang" <bjzhang@suse.com>
To: "Ian Campbell" <Ian.Campbell@citrix.com>,<phcoder@gmail.com>
Subject: Re: [Xen-devel] pvgrub2 for ARM
References: <527A3D68.30908@gmail.com>
	<1383744355.26213.125.camel@kazak.uk.xensource.com>
In-Reply-To: <1383744355.26213.125.camel@kazak.uk.xensource.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x
X-Received-From: 137.65.250.214
X-Mailman-Approved-At: Thu, 07 Nov 2013 16:36:55 -0500
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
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
X-List-Received-Date: Thu, 07 Nov 2013 02:48:33 -0000

 >>>Ian Campbell <Ian.Campbell=40citrix.com> wrote:=20
> On Wed, 2013-11-06 at 14:00 +0100, Vladimir =27=CF=86-coder/phcoder=27 =
Serbinenko=20
> wrote:=20
> > Hello, all. I=27ve ported grub2 to x86_64-xen and i386-xen (PAE only). =
How=20
> > big is the difference between ARM and i386 when seen as pv guest?=20
> =20
> Very. Xen on ARM uses hardware functionality for second stage paging, =
so=20
> there is far less porting to do.=20
> =20
> > I have an ARM here but it=27s a raspberry pi, so no support for xen. =
Are =20
> there=20
> > machines for under =24100 on which xen runs?=20
> =20
> The current platforms are listed on=20
> http://wiki.xen.org/wiki/Xen_ARM_with_Virtualization_Extensions. The =
one=20
> which is sub =24100 is the Allwinner sunxi based stuff. The native =
Linux=20
> support is community driven by the linux-sunxi.org folks and is=20
> progressing nicely.=20
> =20
> I=27ve got a cubieboard2 (A20 based, <=24100) which is a promising =
platform.
How about cubietruck? 2G memory plus 1G network is better than cb2. it is
about 90=24.
> I=27ve mostly been trying to get (native) SATA going, so my Xen
> experiments are a bit lightweight, but it does boot. Bamvor has reported
> success with using the MMC and documented it on the wiki. I think he=27s
> using an A31 based STB of some sort.
i use the NFS as root not the MMC, and the usb storage should work but no
lucky for me. i test these on A20 STB(mele A100 Dual, only 40=24=21=21)
successful.

> =20
> > What=27s with 64-bit ARM?=20
> =20
> TBH I thought the GRuB On ARM stuff was mainly targeting 64-bit (at=20
> least within Linaro). Do you have native grub on 32-bit ARM already=20
> then?=20
> =20
> As far as 64-bit hardware goes you will have a struggle finding any =
at=20
> all right now, nevermind for under =24100.=20
> =20
> We should at some point be able to support the freely (as in beer)=20
> available Foundation model, but we don=27t right now.=20
> =20
> > Alternatively, I=27ll probably go for Google HP chromebook 11.=20
> =20
> I don;t know about this one, but previous chromebooks have proved a =
pain=20
> to get Xen onto, too hard to debug anything on them...=20
> =20
> > Or may I have access to some server where I=27d be able to run VMs =
with my=20
> > kernel (GRUB) and HDD?=20
> =20
> I=27m afraid we don=27t here at least.=20
> =20
> Ian.=20
> =20
> =20
> =20
> _______________________________________________=20
> Xen-devel mailing list=20
> Xen-devel=40lists.xen.org=20
> http://lists.xen.org/xen-devel=20
> =20


