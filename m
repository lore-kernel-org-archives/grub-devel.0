Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fda1l-0005ir-6g
	for mharc-grub-devel@gnu.org; Thu, 12 Jul 2018 07:44:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56301)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fda1i-0005iP-JV
	for grub-devel@gnu.org; Thu, 12 Jul 2018 07:44:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fda1e-0003gV-Fl
	for grub-devel@gnu.org; Thu, 12 Jul 2018 07:44:50 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:43654)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fda1e-0003bt-5a
	for grub-devel@gnu.org; Thu, 12 Jul 2018 07:44:46 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w6CBctmP167642; Thu, 12 Jul 2018 11:44:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=sI8NYiL1drw74woHxBl8gG5UhCyK8/XaCddguVdYukU=;
	b=BOxPa9FcRppyWMzqCxxhKHo35LekK1Y2zScWAwwU678jVAca767W49k120txOKA+2adt
	pyyBcp/uvsgSDLOPZgJdYp+h3/JrGaEZ2B4MMSnzXPpGjzKsWak3O8GCSx+aGeuFssrd
	npSYEPXTkYBqdqea9tkxtFD1QZft3azBViYVdc/Bqfk9ESWbBKkX7drDBu2cTnu8DpY/
	rSOspVsl7lV47+IWkxRKK4QzMpmYE8GK5GPXJFnEBhYxkg9rkX8W9LT/l9vvNinaHkj+
	fMjIyDS8Oyg0dHCXwfoBT4sBDB1iWve5Xojzlu89yuzvsRf+i6+4X4/HZeW2hZMeUIhz
	Mg== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp2130.oracle.com with ESMTP id 2k2p7639c9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 12 Jul 2018 11:44:42 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w6CBif7C001163
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 12 Jul 2018 11:44:41 GMT
Received: from abhmp0006.oracle.com (abhmp0006.oracle.com [141.146.116.12])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w6CBiekK019565;
	Thu, 12 Jul 2018 11:44:40 GMT
Received: from olila.local.net-space.pl (/10.175.220.28)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 12 Jul 2018 04:44:39 -0700
Date: Thu, 12 Jul 2018 13:44:36 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org, Alexander Graf <agraf@suse.de>
Subject: Re: [RFC PATCH] i386: don't include lib/i386/reset.c in EFI builds
Message-ID: <20180712114436.GU26572@olila.local.net-space.pl>
References: <20180709184906.27831-1-leif.lindholm@linaro.org>
	<20180711110312.GG26572@olila.local.net-space.pl>
	<20180711115300.5qlc4ufyeskyj272@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180711115300.5qlc4ufyeskyj272@bivouac.eciton.net>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8951
	signatures=668706
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1806210000 definitions=main-1807120124
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.79
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 12 Jul 2018 11:44:51 -0000

On Wed, Jul 11, 2018 at 12:53:01PM +0100, Leif Lindholm wrote:
> On Wed, Jul 11, 2018 at 01:03:12PM +0200, Daniel Kiper wrote:
> > On Mon, Jul 09, 2018 at 07:49:06PM +0100, Leif Lindholm wrote:
> > > Commit 0ba90a7f0178 ("efi: Move grub_reboot() into kernel") broke
> > > the build on i386-efi - genmoddep.awk bails out with message
> > >   grub_reboot in reboot is duplicated in kernel
> > > This is because both lib/i386/reset.c and kern/efi/efi.c now provide
> > > this function.
> > >
> > > Rather than explicitly list each i386 platform variant in
> > > Makefile.core.def, include the contents of lib/i386/reset.c only when
> > > GRUB_MACHINE_EFI is not set.
> >
> > Could you try the patch below? It seems better to me.
> >
> > diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> > index fc4767f..820ddc3 100644
> > --- a/grub-core/Makefile.core.def
> > +++ b/grub-core/Makefile.core.def
> > @@ -870,8 +870,8 @@ module = {
> >
> >  module = {
> >    name = reboot;
> > -  i386 = lib/i386/reboot.c;
> > -  i386 = lib/i386/reboot_trampoline.S;
> > +  i386_pc = lib/i386/reboot.c;
> > +  i386_pc = lib/i386/reboot_trampoline.S;
> >    powerpc_ieee1275 = lib/ieee1275/reboot.c;
> >    sparc64_ieee1275 = lib/ieee1275/reboot.c;
> >    mips_arc = lib/mips/arc/reboot.c;
>
> I agree this looks a lot nicer, but I don't know enough to say whether
> that's valid for i386_coreboot, i386_multiboot and i386_qemu, which
> don't seem to have any other grub_reset() implementations.
> I also don't know how to test those beyond just compiling.
>
> (i386_)ieee1275 implements its own grub_reboot(), so that should be
> fine. (This does mean that i386_ieee1275 may currently be unable to
> load the reboot module on master.)

Hmmm... So, it looks that your solution is safer. Then

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

If there are no objections I will apply this in a week or so.

Daniel

