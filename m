Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kGMxD-0007t6-B3
	for mharc-grub-devel@gnu.org; Thu, 10 Sep 2020 09:49:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42756)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kGMxB-0007sr-1c
 for grub-devel@gnu.org; Thu, 10 Sep 2020 09:49:33 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39701)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kGMx9-0002bU-CL
 for grub-devel@gnu.org; Thu, 10 Sep 2020 09:49:32 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47632 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1965634AbgIJNDC (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 10 Sep 2020 15:03:02 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 10 Sep 2020 15:02:55 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Alexey Makhalov <amakhalov@vmware.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Peter Jones <pjones@redhat.com>
Subject: Re: [PATCH] tftp: roll-over block counter to prevent data packets
 timeouts
Message-ID: <20200910130255.pufbuiw6qg6sww5w@tomti.i.net-space.pl>
References: <20200901123035.1048013-1-javierm@redhat.com>
 <20200907193609.vc7otpx73kztropt@tomti.i.net-space.pl>
 <0d1ae251-dc6b-11b8-d82f-0104663a9acc@redhat.com>
 <20200909111213.tkrcstuyg42dq3k2@tomti.i.net-space.pl>
 <CD1C24C4-3C51-45D0-90AC-4466F6774723@vmware.com>
 <403594a0-a3d0-f9cc-e68e-b5681010732c@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <403594a0-a3d0-f9cc-e68e-b5681010732c@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/10 09:49:24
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
X-List-Received-Date: Thu, 10 Sep 2020 13:49:33 -0000

On Thu, Sep 10, 2020 at 12:07:42PM +0200, Javier Martinez Canillas wrote:
> On 9/10/20 12:00 AM, Alexey Makhalov wrote:
>
> [snip]
>
> >>>>> Fixes: 781b3e5efc3 ("tftp: Do not use priority queue")
> >>>>
> >>>> Please drop this line.
> >>>>
> >>>
> >>> Same question here. I think is important information, specially for
> >>> downstream since they could allow people to decide whether they need
> >>> to backport this patch or not.
> >>
> >> You duplicate the information which is above. Additionally, IMO "Fixes:"
> >> should contain bug number, CVE number, link to the bug, etc. not the
> >> commit id.
> >
> > I think “Fixes: commit id” should remain in place. It provides direct information
> > from what commit the bug existed in case of regression.
> >
>
> Yes, I think the same. For example I usually do git log --grep="Fixes:", but
> don't have a strong opinion and I'm OK with dropping it if Daniel prefer that.

If more people like it I am not going to object so strongly...

Daniel

