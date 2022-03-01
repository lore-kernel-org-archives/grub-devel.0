Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nP4NX-0004nY-NO
	for mharc-grub-devel@gnu.org; Tue, 01 Mar 2022 10:25:31 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37416)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nP4NW-0004lH-7m
 for grub-devel@gnu.org; Tue, 01 Mar 2022 10:25:30 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:41375)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nP4NT-0007DR-MI
 for grub-devel@gnu.org; Tue, 01 Mar 2022 10:25:29 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41644 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1970757AbiCAPZV (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 1 Mar 2022 16:25:21 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 1 Mar 2022 16:25:18 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Peter Jones <pjones@redhat.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com,
 Daniel Axtens <dja@axtens.net>, Robbie Harwood <rharwood@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: [PATCH] Retire ChangeLog-2015
Message-ID: <20220301152518.qbkasuvdihruvgnv@tomti.i.net-space.pl>
References: <20220225120348.zofuoe4njt4wfrgo@tomti.i.net-space.pl>
 <20220225162842.574863-1-pjones@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220225162842.574863-1-pjones@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 01 Mar 2022 15:25:30 -0000

On Fri, Feb 25, 2022 at 11:28:42AM -0500, Peter Jones wrote:
> ChangeLog-2015 has been untouched for over 7 years now, and any
> information in it is purely for historical purposes.  At the same time,
> grepping for code winds up matching this file quite a bit, almost never
> accomplishing anything other than cluttering up your grep results.  We
> don't need this in the main repo, and "git show" will find it if you're
> looking at the old history of commits on some file.
>
> This patch deletes it and the Makefile.am rule to distribute it.
>
> The following reviewed-by lines are all from before the Makefile.am
> change, but I am sure the reviewers will still consider this valid.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> Reviewed-by: Daniel Axtens <dja@axtens.net>
> Reviewed-by: Robbie Harwood <rharwood@redhat.com>
> Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

