Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kXVFB-0004uY-PL
	for mharc-grub-devel@gnu.org; Tue, 27 Oct 2020 16:06:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57484)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kXVFA-0004uR-FH
 for grub-devel@gnu.org; Tue, 27 Oct 2020 16:06:56 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58029)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kXVF8-0001jC-ND
 for grub-devel@gnu.org; Tue, 27 Oct 2020 16:06:56 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57798 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2051318AbgJ0UGr (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 27 Oct 2020 21:06:47 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 27 Oct 2020 21:06:45 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Petr Vorel <pvorel@suse.cz>, agraf@csgraf.de
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 4/4] travis: Remove riscv32 build
Message-ID: <20201027200645.n2trkxnk4gqnkwd6@tomti.i.net-space.pl>
References: <20200909200221.410705-1-pvorel@suse.cz>
 <20200909200221.410705-5-pvorel@suse.cz>
 <20200922092012.GA47995@x230>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200922092012.GA47995@x230>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/10/27 14:03:44
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 27 Oct 2020 20:06:56 -0000

Adding Alex...

On Tue, Sep 22, 2020 at 11:20:12AM +0200, Petr Vorel wrote:
> Hi Daniel,
>
> > To fix travis error:
> > grub-mkimage: error: target 1036 not reachable from pc=ba.
>
> https://travis-ci.org/github/pevik/grub/jobs/729143844
> $ for target in $GRUB_TARGETS; do grub-mkimage -c grub.cfg -p / -O $target -o grub-$target echo reboot normal; done
> grub-mkimage: error: target 1036 not reachable from pc=ba.
>
> I found error messages in util/grub-mkimagexx.c, but I have no idea what is
> missing in the test which causes grub-mkimage to fail. Any idea?
> I doubt it's a real bug.
>
> Kind regards,
> Petr

