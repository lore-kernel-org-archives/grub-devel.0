Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oP5Uv-0002Xv-Ht
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 13:09:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59630)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oP5Ut-0002TV-KE
 for grub-devel@gnu.org; Fri, 19 Aug 2022 13:09:27 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:53576)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oP5Ur-0002p0-4h
 for grub-devel@gnu.org; Fri, 19 Aug 2022 13:09:27 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36496 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2155438AbiHSRJU (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 19 Aug 2022 19:09:20 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 19 Aug 2022 19:09:17 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Darren Kenny <darren.kenny@oracle.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com
Subject: Re: [PATCH 0/2] util: Resolve issues with use of grub_util_mkdir
Message-ID: <20220819170917.7wzk62omkwrhfa6x@tomti.i.net-space.pl>
References: <cover.1660050047.git.darren.kenny@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1660050047.git.darren.kenny@oracle.com>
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
X-List-Received-Date: Fri, 19 Aug 2022 17:09:27 -0000

On Tue, Aug 09, 2022 at 01:29:03PM +0000, Darren Kenny wrote:
> Coverity flagged some issues where grub_util_mkdir() was being called but the
> return value was not being checked.
>
> After examining the implementation, on UNIX and ACROS, grub_util_mkdir() is a
> macro that maps to libc's mkdir(), which returns an int.
>
> But on MS Windows, grub_util_mkdir() is a function with a void return, and
> which in turn eventually maps to the MS API CreateDirectory() call.
>
> After discussing with Daniel, it was felt that fixing this by reimplementing
> the Windows code for grub_util_mkdir() to return something like the
> libc equivalents. This and then testing the return values on each call to
> grub_util_mkdir() in the util code is of little benefit when the main usage is
> to populate a temporary directory that was created earlier in the code of
> grub-mkrescue, which should never fail.
>
> The solution presented in patch 1, to resolve Coverity's concerns is to cast
> the return value of the mkdir() command to void in the macro for
> grub_util_mkdir().
>
> The other use-case is in the grub_util_mkdir_p() function that creates
> a directory tree, as the UNIX command mkdir -p does. This code should at least
> try confirm that it is successfully creating the parent directories before it
> continues to the sub-directories. This is done by using
> grub_util_is_directory() to ensure that the directory exists, and if it
> doesn't then to call grub_util_error() with some information and exit.
>
> In fixing this, it was discovered that grub_util_mkdir() was incorrectly being
> called with an empty directory name (""), which was due to an error in the
> tokenisation being performed.
>
> Darren Kenny (2):
>   util: Ignore return value for grub_util_mkdir() on all platforms
>   util: confirm directory creation in grub_install_mkdir_p

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

