Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ns0Nv-0005VJ-CX
	for mharc-grub-devel@gnu.org; Fri, 20 May 2022 07:01:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43938)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ns0Ns-0005TY-Lr
 for grub-devel@gnu.org; Fri, 20 May 2022 07:01:28 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:36174)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ns0Nj-000424-Pq
 for grub-devel@gnu.org; Fri, 20 May 2022 07:01:28 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53496 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2088821AbiETLBI (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 20 May 2022 13:01:08 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 20 May 2022 13:01:06 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir phcoder Serbinenko <phcoder@gmail.com>,
 grub-devel <grub-devel@gnu.org>, Paul Menzel <pmenzel@molgen.mpg.de>,
 Robbie Harwood <rharwood@redhat.com>, samuel.thibault@ens-lyon.org
Subject: Re: [PATCH v3] grub-mkconfig linux: Fix quadratic algorithm for
 sorting menu items
Message-ID: <20220520110106.dwnarpdvvgwmgv5u@tomti.i.net-space.pl>
References: <20220505142456.58107-1-mathieu.desnoyers@efficios.com>
 <20220519183603.i2i4qz67ume3eagd@tomti.i.net-space.pl>
 <1711366171.63066.1652993574862.JavaMail.zimbra@efficios.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1711366171.63066.1652993574862.JavaMail.zimbra@efficios.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 T_SCC_BODY_TEXT_LINE=-0.01,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 20 May 2022 11:01:29 -0000

On Thu, May 19, 2022 at 04:52:54PM -0400, Mathieu Desnoyers wrote:
> ----- On May 19, 2022, at 2:36 PM, Daniel Kiper dkiper@net-space.pl wrote:
> [...]
> >
> > Could you do the same in util/grub.d/20_linux_xen.in? Both should be
> > kept in sync. And you are not first one who updates 10_linux.in only.
> > If you could make a patch which adds something like "Keep logic in sync
> > with..." to the util/grub.d/10_linux.in and util/grub.d/20_linux_xen.in
> > that would be perfect.
>
> AFAIU, 20_linux_xen.in does:
>
> while [ "x${xen_list}" != "x" ] ; do
>     list="${linux_list}"
>     current_xen=`version_find_latest $xen_list`
>     [....]
>     while [ "x$list" != "x" ] ; do
>         linux=`version_find_latest $list`
>         [...]
>         list=`echo $list | tr ' ' '\n' | fgrep -vx "$linux" | tr '\n' ' '`
>     done
>     if [ x"$is_top_level" != xtrue ]; then
>         echo '  }'
>     fi
>     xen_list=`echo $xen_list | tr ' ' '\n' | fgrep -vx "$current_xen" | tr '\n' ' '`
> done
>
> Which adds yet another loop iterating on each item of "xen_list". For each of those,
> there is an iteration on "linux_list".
>
> I can do the change, like I can do the change for other OSes, but I don't have
> the environment to test those changes. Would you be OK if I submit an untested
> patch for someone else to try out ?

In case of Xen I think you can CC xen-devel@lists.xenproject.org and ask
for help there.

> I notice that 10_hurd.in and 10_kfreebsd.in also have the exact same inefficient pattern.

I think Samuel, CC-ed, could help with Hurd. Samuel? Just CC him when
you send next patch.

I am not sure who could help with FreeBSD.

> Would you be OK if I also change them and let the change be tested by those who have
> those environments ?

Yeah, it is OK.

FYI, I am going to push at the beginning of next week Oskari's patch
which updates both util/grub.d/10_linux.in and util/grub.d/20_linux_xen.in.
So, please hold on with posting your patches until then to avoid
conflicts later.

> > Did you consider Oskari's comment sent in the other email?
>
> I just did, sorry for the delay, I missed his email because it was only
> sent to the list.

No worries. It happens.

Daniel

