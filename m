Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOmtx-00029Q-GV
	for mharc-grub-devel@gnu.org; Tue, 23 Mar 2021 15:41:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36096)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lOmtq-00026Y-9Y
 for grub-devel@gnu.org; Tue, 23 Mar 2021 15:41:11 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38855)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lOmto-0000On-5G
 for grub-devel@gnu.org; Tue, 23 Mar 2021 15:41:09 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47328 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2097735AbhCWTlE (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 23 Mar 2021 20:41:04 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 23 Mar 2021 20:41:02 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 0/4] Various LUKS2 improvements
Message-ID: <20210323194102.7opygkm75socaflo@tomti.i.net-space.pl>
References: <cover.1616198999.git.development@efficientek.com>
 <20210323174359.uznlj7x5nfha6kwy@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210323174359.uznlj7x5nfha6kwy@tomti.i.net-space.pl>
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
X-List-Received-Date: Tue, 23 Mar 2021 19:41:11 -0000

On Tue, Mar 23, 2021 at 06:43:59PM +0100, Daniel Kiper wrote:
> On Fri, Mar 19, 2021 at 07:14:47PM -0500, Glenn Washburn wrote:
> > Patch #1: Allows GRUB to be more resilient in the fact or unexpected json
> >   data, thus allowing access to LUKS2 volumes in cases where currently it
> >   would be inaccessible
> > Patch #2-3: Add some text to go along with the error in case it gets
> >   bubbled up to the user
> > Patch #4: Simplifies some error handling and makes the code a little easier
> >   to read
> >
> > Glenn
> >
> > Glenn Washburn (4):
> >   luks2: Continue trying all keyslots even if there are some failures
> >   luks2: Add error message strings to crypto errors
> >   luks2: Add error message strings to errors in luks2_read_header
> >   luks2: Fix potential grub_free with NULL pointer
>
> Are there any of these patches critical and should be applied before release?

...and may I ask you to send me links to the patches which you send to
the grub-devel recently which should be taken into 2.06 release?

Daniel

