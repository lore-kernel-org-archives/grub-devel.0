Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c4onr-0001Y0-8w
	for mharc-grub-devel@gnu.org; Thu, 10 Nov 2016 07:50:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39237)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c4onp-0001Wr-3j
	for grub-devel@gnu.org; Thu, 10 Nov 2016 07:50:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c4onk-0006kf-7P
	for grub-devel@gnu.org; Thu, 10 Nov 2016 07:50:01 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:57862)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c4onj-0006ia-Rh
	for grub-devel@gnu.org; Thu, 10 Nov 2016 07:49:56 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1662413AbcKJMts (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 10 Nov 2016 13:49:48 +0100
Date: Thu, 10 Nov 2016 13:49:48 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: jbacik@fb.com
Cc: kernel-team@fb.com, grub-devel@gnu.org
Subject: Re: [PATCH 1/3] push/pop errno in initrd read file path
Message-ID: <20161110124948.GB8924@router-fw-old.local.net-space.pl>
References: <1457713715-31708-1-git-send-email-jbacik@fb.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1457713715-31708-1-git-send-email-jbacik@fb.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 185.15.1.105
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 10 Nov 2016 12:50:02 -0000

On Fri, Mar 11, 2016 at 11:28:33AM -0500, Josef Bacik wrote:
> If you try to load an initrd from http and it errors out we will free the initrd
> context but continue on because net_tcp_socket_close() will reset the grub_errno
> as will grub_initrd_close().  So we'll lose the errno and return GRUB_ERR_NONE
> instead of the original error.  Add push/pulls to the appropriate places so we
> don't lose our errno.  Thanks,
>
> Signed-off-by: Josef Bacik <jbacik@fb.com>

Josef, could you repost whole patch series taking into account Andrei and
Vladimir comments? We would like to have it in upcoming release.

Daniel

