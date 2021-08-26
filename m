Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJGVx-0007Li-Iz
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2021 10:37:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40808)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mJGVw-0007Jf-DV
 for grub-devel@gnu.org; Thu, 26 Aug 2021 10:37:56 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:36737)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mJGVu-0001VK-6V
 for grub-devel@gnu.org; Thu, 26 Aug 2021 10:37:56 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37786 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2106144AbhHZOhw (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 26 Aug 2021 16:37:52 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 26 Aug 2021 16:37:50 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Petr Vorel <pvorel@suse.cz>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 2/2] autogen.sh: Detect python
Message-ID: <20210826143750.zb32r67ihsyfrdlc@tomti.i.net-space.pl>
References: <20210806064508.4489-1-pvorel@suse.cz>
 <20210806064508.4489-2-pvorel@suse.cz>
 <20210809115229.toe34etovoul62ss@tomti.i.net-space.pl>
 <YRyxxZtY3zM+dMe3@pevik> <YRy44yiQ9exXhRfy@pevik>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <YRy44yiQ9exXhRfy@pevik>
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
X-List-Received-Date: Thu, 26 Aug 2021 14:37:56 -0000

On Wed, Aug 18, 2021 at 09:38:11AM +0200, Petr Vorel wrote:
> > Hi Daniel,
>
> > sorry for longer time to reply (vacation).
>
> > > On Fri, Aug 06, 2021 at 08:45:08AM +0200, Petr Vorel wrote:
> > > > It help to avoid error on distros which has only python3 binary:
> > > > ./autogen.sh: line 20: python: command not found
>
> > > > Using bash builtin 'command -v' to avoid requiring which as extra
> > > > dependency (usable on containers).
> > command -v is supported in other common shells (busybox sh and dash),
> > I'll add it to the commit message.
> > IMHO it's non-POSIX extension, but because it's support we use it in LTP shell
> > API, where we expect very minimal shell tools (i.e. no bash, no core utils).
> Actually "command -v" [1] and "type" [2] are POSIX.

OK, then ignore my comment WRT adding bash to the requirements
into the INSTALL file.

Daniel

