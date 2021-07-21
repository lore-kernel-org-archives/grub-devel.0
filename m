Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m6Dmz-0006KE-In
	for mharc-grub-devel@gnu.org; Wed, 21 Jul 2021 11:05:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55516)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1m6Dmv-0006JE-H6
 for grub-devel@gnu.org; Wed, 21 Jul 2021 11:05:34 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:57974)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1m6Dmt-0006Tb-EN
 for grub-devel@gnu.org; Wed, 21 Jul 2021 11:05:33 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58714 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2109873AbhGUPFY (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 21 Jul 2021 17:05:24 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 21 Jul 2021 17:05:22 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Bruno Parisi <lennox84@gmail.com>
Cc: grub-devel@gnu.org, james.bottomley@hansenpartnership.com,
 javierm@redhat.com
Subject: Re: Bug 1900233 - Grub fails to boot with tpm.c errors
Message-ID: <20210721150522.uhemyhatjtb3e5su@tomti.i.net-space.pl>
References: <CAMfRhKKPn5ov+M0RBLM2m3WgYjM2=vvady0CtSbfq+-1E0321A@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAMfRhKKPn5ov+M0RBLM2m3WgYjM2=vvady0CtSbfq+-1E0321A@mail.gmail.com>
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
X-List-Received-Date: Wed, 21 Jul 2021 15:05:35 -0000

CC-ing James and Javier...

On Wed, Jul 21, 2021 at 09:53:48PM +1000, Bruno Parisi wrote:
> Hi all,
>
> Apologies if I'm doing this wrong but I've never had to contact you before.
> There is a bug that was logged on RedHat Bugzilla https://bugzilla.redhat.com/
> show_bug.cgi?id=1900233
>
> Which a user and myself both have the same issue. I'm running a Lenovo C940 and
> if I recall he has a C740.
> The poster thepiguy did a fair bit of back and forth with the Fedora team to
> identify where and how this was happening but deemed it not a Fedora specific
> issue as with the right conditions the same issue was present in Arch.
>
> I wanted to bring this to your attention as I'd like to help solve this issue
> if possible as it's a very annoying issue and I don't want to disable my TPM to
> work around it (As some have suggested on another post in the Fedora forum)
> https://ask.fedoraproject.org/t/grub-core-error-you-need-to-load-the-kernel-
> first/14405

May I ask you to try this patch [1] out.

Daniel

[1] https://lists.gnu.org/archive/html/grub-devel/2021-02/msg00107.html

