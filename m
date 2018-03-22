Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ez5fw-00009B-IO
	for mharc-grub-devel@gnu.org; Thu, 22 Mar 2018 15:15:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40924)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1ez5fu-00008x-Vq
	for grub-devel@gnu.org; Thu, 22 Mar 2018 15:14:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1ez5fq-00009V-1O
	for grub-devel@gnu.org; Thu, 22 Mar 2018 15:14:58 -0400
Received: from hera.aquilenet.fr ([2a0c:e300::1]:42914)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <samuel.thibault@ens-lyon.org>)
	id 1ez5fp-00008g-Pg
	for grub-devel@gnu.org; Thu, 22 Mar 2018 15:14:53 -0400
Received: from localhost (localhost [127.0.0.1])
	by hera.aquilenet.fr (Postfix) with ESMTP id 8CC1112BCD;
	Thu, 22 Mar 2018 20:14:51 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at aquilenet.fr
Received: from hera.aquilenet.fr ([127.0.0.1])
	by localhost (hera.aquilenet.fr [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 43vt4GIVrVJu; Thu, 22 Mar 2018 20:14:51 +0100 (CET)
Received: from var.youpi.perso.aquilenet.fr (dhcp-13-214.lip.ens-lyon.fr
	[140.77.13.214])
	by hera.aquilenet.fr (Postfix) with ESMTPSA id 0425612BCC;
	Thu, 22 Mar 2018 20:14:51 +0100 (CET)
Received: from samy by var.youpi.perso.aquilenet.fr with local (Exim 4.90_1)
	(envelope-from <samuel.thibault@ens-lyon.org>)
	id 1ez5fm-0007Ze-PO; Thu, 22 Mar 2018 20:14:50 +0100
Date: Thu, 22 Mar 2018 20:14:50 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCHv2] os-prober: Fix translating device to mach format
Message-ID: <20180322191450.hzekh2q6bsiewf23@var.youpi.perso.aquilenet.fr>
References: <20180314131408.20945-1-samuel.thibault@ens-lyon.org>
	<20180322141646.GG7226@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180322141646.GG7226@router-fw-old.local.net-space.pl>
Organization: I am not organized
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a0c:e300::1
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
X-List-Received-Date: Thu, 22 Mar 2018 19:14:59 -0000

Daniel Kiper, on jeu. 22 mars 2018 15:16:46 +0100, wrote:
> On Wed, Mar 14, 2018 at 02:14:08PM +0100, Samuel Thibault wrote:
> > @@ -297,8 +297,8 @@ menuentry '$(echo "${LONGNAME} $onstr" | grub_quote)' --class hurd --class gnu -
> >  EOF
> >        save_default_entry | grub_add_tab
> >        prepare_grub_to_access_device ${DEVICE} | grub_add_tab
> > -      grub_device="`${grub_probe} --device ${DEVICE} --target=drive`"
> > -      mach_device="`echo "${grub_device}" | sed -e 's/(\(hd.*\),msdos\(.*\))/\1s\2/'`"
> > +      grub_device="`${grub_probe} --device ${DEVICE} --target=compatibility_hint`"
> > +      mach_device="`echo "${grub_device}" | sed -e 's/\(hd.*\),msdos\(.*\)/\1s\2/'`"
> 
> Why do you drop parentheses here?

Well, because there are none in the compatibility_hint output :)

Samuel

