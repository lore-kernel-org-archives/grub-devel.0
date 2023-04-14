Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pnJyx-0000be-UR
	for mharc-grub-devel@gnu.org; Fri, 14 Apr 2023 10:00:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pnJyq-0000W7-FP
 for grub-devel@gnu.org; Fri, 14 Apr 2023 10:00:50 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pnJym-0004BD-CF
 for grub-devel@gnu.org; Fri, 14 Apr 2023 10:00:45 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53174 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2178724AbjDNOAK (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 14 Apr 2023 16:00:10 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 14 Apr 2023 16:00:04 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH v5 8/8] util/grub.d: Activate bli module on EFI
Message-ID: <20230414140004.5d7nnivpmt6zqmwi@tomti.i.net-space.pl>
References: <20230330111813.480628-1-osteffen@redhat.com>
 <20230330111813.480628-9-osteffen@redhat.com>
 <20230405155653.szbw647g2i3g4mul@tomti.i.net-space.pl>
 <CA+bRGFpLiZOf7g+KL7Pv4KCFonTHzPGxAfg-akYe2+Zc2Y-Qcw@mail.gmail.com>
 <CA+bRGFrgYhQfdOmzeQoq3GsvzLiuBLU2F+GYgMfrRVUp08s-3w@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CA+bRGFrgYhQfdOmzeQoq3GsvzLiuBLU2F+GYgMfrRVUp08s-3w@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 14 Apr 2023 14:00:52 -0000

On Tue, Apr 11, 2023 at 05:51:42PM +0200, Oliver Steffen wrote:
> On Tue, Apr 11, 2023 at 4:10 PM Oliver Steffen <osteffen@redhat.com> wrote:
>      On Wed, Apr 5, 2023 at 5:57 PM Daniel Kiper <dkiper@net-space.pl>
>      wrote:
>           On Thu, Mar 30, 2023 at 01:18:13PM +0200, Oliver Steffen
>           wrote:
>           > Add a new configuration drop-in file that loads the bli
>           module and runs
>           > the command if booting on the EFI platform.
>           >
>           > Signed-off-by: Oliver Steffen <osteffen@redhat.com>
>           > ---
>           >  Makefile.util.def     |  6 ++++++
>           >  util/grub.d/25_bli.in | 25 +++++++++++++++++++++++++
>           >  2 files changed, 31 insertions(+)
>           >  create mode 100644 util/grub.d/25_bli.in
>           >
>           > diff --git a/Makefile.util.def b/Makefile.util.def
>           > index beaef1168..d90e59b94 100644
>           > --- a/Makefile.util.def
>           > +++ b/Makefile.util.def
>           > @@ -510,6 +510,12 @@ script = {
>           >    condition = COND_HOST_LINUX;
>           >  };
>           >
>           > +script = {
>           > +  name = '25_bli';
>           > +  common = util/grub.d/25_bli.in;
>           > +  installdir = grubconf;
>           > +};
>           > +
>           >  script = {
>           >    name = '30_os-prober';
>           >    common = util/grub.d/30_os-prober.in;
>           > diff --git a/util/grub.d/25_bli.in b/util/grub.d/
>           25_bli.in
>           > new file mode 100644
>           > index 000000000..ba0f466f0
>           > --- /dev/null
>           > +++ b/util/grub.d/25_bli.in
>           > @@ -0,0 +1,25 @@
>           > +#!/usr/bin/sh
>           > +set -e
>           > +
>           > +# grub-mkconfig helper script.
>           > +# Copyright (C) 2023  Free Software Foundation, Inc.
>           > +#
>           > +# GRUB is free software: you can redistribute it and/or
>           modify
>           > +# it under the terms of the GNU General Public License
>           as published by
>           > +# the Free Software Foundation, either version 3 of the
>           License, or
>           > +# (at your option) any later version.
>           > +#
>           > +# GRUB is distributed in the hope that it will be
>           useful,
>           > +# but WITHOUT ANY WARRANTY; without even the implied
>           warranty of
>           > +# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. 
>           See the
>           > +# GNU General Public License for more details.
>           > +#
>           > +# You should have received a copy of the GNU General
>           Public License
>           > +# along with GRUB.  If not, see <http://www.gnu.org/
>           licenses/>.
>           > +
>           > +cat << EOF
>           > +if [ "\$grub_platform" = "efi" ]; then
>           > +  insmod bli
>           > +  bli
>
>           When I see this I question myself: do we really need a bli
>           command?
>           Why do not simplify things and do what is needed when
>           module is loaded?
>
>
>      We could do everything from the module init function.  But then this
>      module
>      does not provide a command anymore and probably should not live in
>      grub-core/commands.  Where should this go?

We do not have separate place for such modules. Everything goes to the
grub-core/commands. E.g. the tpm module does not provide any commands
and is in the grub-core/commands directory.

> Same for the documentation for it.  The manual does not have a "modules"
> section.

It does not need to be a part of "commands" section. I would just create
a separate section for bli module. I expect it will be expanded in the
future.

Daniel

