Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p58W2-0001YI-AQ
	for mharc-grub-devel@gnu.org; Tue, 13 Dec 2022 11:52:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p58Vz-0001Xz-Qi
 for grub-devel@gnu.org; Tue, 13 Dec 2022 11:52:23 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p58Vy-0001ur-9N
 for grub-devel@gnu.org; Tue, 13 Dec 2022 11:52:23 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46956 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2159157AbiLMQwS (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 13 Dec 2022 17:52:18 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 13 Dec 2022 17:52:12 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Zhang Boyang <zhangboyang.id@gmail.com>
Cc: Markus Scholz <scholz@novelsense.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: AW: AW: Adding --set to videoinfo to retrieve current video
 resolution
Message-ID: <20221213165212.2untsjbn2qkaqxto@tomti.i.net-space.pl>
References: <032301d8de3f$990fe010$cb2fa030$@novelsense.com>
 <20221020173602.ls3hbhtnwhis4mrl@tomti.i.net-space.pl>
 <00f501d8e79b$1073c7c0$315b5740$@novelsense.com>
 <45d8f1f2-9df5-fda8-d003-d61aef4f83e1@gmail.com>
 <00a001d9097d$7dd0d3e0$79727ba0$@novelsense.com>
 <ec2ce3b8-ab81-ac3d-0c92-2d430eeb3b6f@gmail.com>
 <CAHrgMXxYKRVGu9rzACrFRp+_2LL4Br_AAfcpLUL915OmwHNdjA@mail.gmail.com>
 <11c0f4f4-2b6a-c632-d2b5-7da7c9c8ffd6@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <11c0f4f4-2b6a-c632-d2b5-7da7c9c8ffd6@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 13 Dec 2022 16:52:24 -0000

On Tue, Dec 13, 2022 at 07:06:51PM +0800, Zhang Boyang wrote:
> Hi,
>
> On 2022/12/12 19:09, Markus Scholz wrote:
> > Hi,
> >
> > thank you again for your reply and explanation. Despite the different
> > focus, I am still looking forward to try out your additions.
> >
> > Regarding my videoinfo patch I submitted them using git to the mailing
> > list. What is the best way forward here?
> >
>
> Maybe the only thing what can do now is wait... If you think the maintainers
> forget you patches, you can resend them like [PATCH RESEND 1/1] after few
> days/weeks.
>
> > Since its just a single file and no deep changes maybe the effort is no too
> > much... Would you be so kind/able to review them or should I reach out to
> > Daniel for this?
>
> I'm not a maintainer of GRUB, so I'm not sure whether I have rights to send
> Reviewed-By tags. Although I think I can give some advice for these patches.

I am OK with everybody giving RB if them reviewed patches and they seem
OK with the code. Though I reserve right to add some more comments and final
decision to include or not the patch in the upstream.

> I think you can reach out to Daniel if you think these patches are
> forgotten.

I try to follow this (and other) threads but I count on you to work out
final solution. If I see anything which does not work for me I will jump
in and comment. When the patch set is ready for my review drop me a line
and I will take a look at it.

> > Since I am new to the grub process I am not sure how to get the changes in.
>
> I'm also new to GRUB (and other open source projects).... So please forgive
> me if I said something misleading.

You are doing good guys. Thank you!

Daniel

