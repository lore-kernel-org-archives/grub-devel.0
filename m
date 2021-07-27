Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m8MGV-0002pr-Hr
	for mharc-grub-devel@gnu.org; Tue, 27 Jul 2021 08:32:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41550)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1m8MGU-0002pi-6g
 for grub-devel@gnu.org; Tue, 27 Jul 2021 08:32:54 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38159)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1m8MGS-0006tA-HY
 for grub-devel@gnu.org; Tue, 27 Jul 2021 08:32:53 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39504 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2099062AbhG0Mco (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 27 Jul 2021 14:32:44 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 27 Jul 2021 14:32:40 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Bruno Parisi <lennox84@gmail.com>
Cc: grub-devel@gnu.org, james.bottomley@hansenpartnership.com,
 javierm@redhat.com
Subject: Re: Bug 1900233 - Grub fails to boot with tpm.c errors
Message-ID: <20210727123240.mipfrhbewlmwds5x@tomti.i.net-space.pl>
References: <CAMfRhKKPn5ov+M0RBLM2m3WgYjM2=vvady0CtSbfq+-1E0321A@mail.gmail.com>
 <20210721150522.uhemyhatjtb3e5su@tomti.i.net-space.pl>
 <CAMfRhKJE679qCM-ZsDq2Lg4D0goetObvOjQzA71GL+1aNCmkoQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAMfRhKJE679qCM-ZsDq2Lg4D0goetObvOjQzA71GL+1aNCmkoQ@mail.gmail.com>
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
X-List-Received-Date: Tue, 27 Jul 2021 12:32:54 -0000

On Thu, Jul 22, 2021 at 06:33:16AM +1000, Bruno Parisi wrote:
> Hi! Thank you so much for getting back to me so quickly. I'd be more than happy
> to try the patch out, unfortunately I'm not familiar with how to apply it.
> Would you have instruction for me to follow?
>
> I see + & - element so I'm guessing I'm to remove/replace these lines in a file
> but I see Git commands so am I supposed to download a Git repo and modify the
> files and then compile?

Yep, git is your friend. The most important commands for you are "git clone"
and "git am". When you have updated GRUB source please take a look at INSTALL
file. It contains instructions how to build and install the GRUB from source.

Daniel

