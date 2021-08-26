Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJGgJ-0000Rv-Ct
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2021 10:48:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42996)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mJGgI-0000Rl-8i
 for grub-devel@gnu.org; Thu, 26 Aug 2021 10:48:38 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:36752)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mJGgE-00009B-Fv
 for grub-devel@gnu.org; Thu, 26 Aug 2021 10:48:37 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37792 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2104747AbhHZOs1 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 26 Aug 2021 16:48:27 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 26 Aug 2021 16:48:24 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, grub-devel@gnu.org
Subject: Re: [PATCH 1/1] autogen.sh: detect python3
Message-ID: <20210826144824.lgbte6465chinjpw@tomti.i.net-space.pl>
References: <20210813184624.90578-1-heinrich.schuchardt@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210813184624.90578-1-heinrich.schuchardt@canonical.com>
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
X-List-Received-Date: Thu, 26 Aug 2021 14:48:38 -0000

On Fri, Aug 13, 2021 at 08:46:24PM +0200, Heinrich Schuchardt wrote:
> On some current distributions there is no /usr/bin/python. The Python
> binary is /usr/bin/python3. If a command python3 is available, use it
> instead.
>
> Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>

I prefer solution proposed here [1]. Of course with some changes
discussed in the thread.

Daniel

[1] https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00019.html

