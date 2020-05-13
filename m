Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jYtyO-0005Ve-1p
	for mharc-grub-devel@gnu.org; Wed, 13 May 2020 12:11:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44774)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jYtyK-0005U4-No
 for grub-devel@gnu.org; Wed, 13 May 2020 12:11:04 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39198)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jYtyG-0004aL-9y
 for grub-devel@gnu.org; Wed, 13 May 2020 12:11:04 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54834 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1947728AbgEMQK5 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 13 May 2020 18:10:57 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 13 May 2020 18:10:45 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Hans Ulrich Niedermann <hun@n-dimensional.de>
Cc: grub-devel@gnu.org
Subject: Re: [MULTIBOOT2 SPEC PATCH v3 1/4] multiboot2: Allow autogen.sh to
 run with current gnulib
Message-ID: <20200513161045.7f3augpxe3z4oxjr@tomti.i.net-space.pl>
References: <20200508045049.397997-1-hun@n-dimensional.de>
 <20200508045049.397997-2-hun@n-dimensional.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200508045049.397997-2-hun@n-dimensional.de>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/13 11:53:35
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Wed, 13 May 2020 16:11:05 -0000

On Fri, May 08, 2020 at 06:50:46AM +0200, Hans Ulrich Niedermann wrote:
> Current gnulib's gnulib-tool (which is  called by autogen.sh)
> only runs if configure.ac contains at least AC_PREREQ(2.63).
>
> Requiring Autoconf 2.63 (release tagged in 2008-09) instead of
> Autoconf 2.59 (release 2.59 tagged in 2003-11, 2.59d in 2006-06)
> should not affect too many systems in 2020.
>
> Signed-off-by: Hans Ulrich Niedermann <hun@n-dimensional.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

