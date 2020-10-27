Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kXWEO-0005A1-D7
	for mharc-grub-devel@gnu.org; Tue, 27 Oct 2020 17:10:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43600)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kXWEL-00058G-Ie
 for grub-devel@gnu.org; Tue, 27 Oct 2020 17:10:09 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58186)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kXWEI-0002GG-Iv
 for grub-devel@gnu.org; Tue, 27 Oct 2020 17:10:09 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57944 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1967105AbgJ0VKB (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 27 Oct 2020 22:10:01 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 27 Oct 2020 22:09:59 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Jacob Kroon <jacob.kroon@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Makefile.util.def: Remove unused define GRUB_PKGLIBDIR
Message-ID: <20201027210959.tawykp3c6ihzk352@tomti.i.net-space.pl>
References: <20200620130143.3629-1-jacob.kroon@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200620130143.3629-1-jacob.kroon@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/10/27 14:03:44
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
X-List-Received-Date: Tue, 27 Oct 2020 21:10:10 -0000

On Sat, Jun 20, 2020 at 03:01:43PM +0200, Jacob Kroon wrote:
> Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>
> ---
>  Makefile.util.def | 1 -
>  1 file changed, 1 deletion(-)
>
> diff --git a/Makefile.util.def b/Makefile.util.def
> index d9e2bd84d..f8b356cc1 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
> @@ -203,7 +203,6 @@ program = {
>    ldadd = grub-core/lib/gnulib/libgnu.a;
>    ldadd = '$(LIBLZMA)';
>    ldadd = '$(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)';
> -  cppflags = '-DGRUB_PKGLIBDIR=\"$(pkglibdir)\"';
>  };
>
>  program = {

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

