Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gpDoU-0004uP-Hc
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2019 09:59:34 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44323)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gpDoS-0004tI-JD
	for grub-devel@gnu.org; Thu, 31 Jan 2019 09:59:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gpDoR-0008NS-Eg
	for grub-devel@gnu.org; Thu, 31 Jan 2019 09:59:32 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:33328)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gpDoO-0008Ll-SL
	for grub-devel@gnu.org; Thu, 31 Jan 2019 09:59:30 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59418 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1845945AbfAaO7T (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 31 Jan 2019 15:59:19 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 31 Jan 2019 15:59:16 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Julien ROBIN <julien.robin28@free.fr>
Cc: Alexander Graf <agraf@suse.de>, grub-devel@gnu.org,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Peter Jones <pjones@redhat.com>, Jon Masters <jcm@redhat.com>
Subject: Re: [PATCH v6 0/3] arm64: Support HP Envy X2
Message-ID: <20190131145916.lmpqrcwa65lnc4bu@tomti.i.net-space.pl>
References: <20190128133529.82445-1-agraf@suse.de>
	<20190129221115.uujczym2nxd7gnbj@tomti.i.net-space.pl>
	<496b2bc4-54c1-a3ed-33f0-486175e6fb3b@free.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <496b2bc4-54c1-a3ed-33f0-486175e6fb3b@free.fr>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Thu, 31 Jan 2019 14:59:33 -0000

On Wed, Jan 30, 2019 at 03:04:08AM +0100, Julien ROBIN wrote:
> Hi,
>
> Happy to give some help, so I tried with and without those patches on the
> current version of Grub available trough Git here : git clone
> git://git.savannah.gnu.org/grub.git
>
> I can confirm that the patch set is working fine with the Asus NovaGo
> TP370QL (same SoC than HP Envy X2, Qualcomm Snapdragon 835) !
>
> It's ok with grub-mkstandalone, also ok with grub-mkrescue on a Debian
> Installer (Buster) - on which kernel, initrd and device-tree are tuned for
> this kind of laptop
> And even ok by completely replacing the grub files (efi file, and arm64-lib
> files) on the Ubuntu image available here
> https://github.com/aarch64-laptops/ (I used grub-mkimage, a grub-early.cfg
> file to tell him to find the filesystem by it's UUID).
>
> I'm also able to confirm that without the patch it doesn't work (hangs up on
> the Asus logo) so the patch is clearly doing the difference.
>
> Photos of it working :
>
>  * https://image.noelshack.com/fichiers/2019/05/3/1548813125-img-20190130-021120.jpg
>  * https://image.noelshack.com/fichiers/2019/05/3/1548813125-img-20190130-021830.jpg
>  * https://image.noelshack.com/fichiers/2019/05/3/1548813125-img-20190130-024934.jpg
>
> Thanks again, and best regards

Great! May I add "Tested-by: Julien ROBIN <julien.robin28@free.fr>" to the patches?

Daniel

