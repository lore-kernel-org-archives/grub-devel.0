Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jdau8-0006Ku-J8
	for mharc-grub-devel@gnu.org; Tue, 26 May 2020 10:50:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42562)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jdau7-0006Ki-4u
 for grub-devel@gnu.org; Tue, 26 May 2020 10:50:07 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:47090)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jdau3-0004gT-2e
 for grub-devel@gnu.org; Tue, 26 May 2020 10:50:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40556 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1954001AbgEZOBD (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 26 May 2020 16:01:03 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 26 May 2020 16:01:01 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Fabian Greffrath <fabian@debian.org>
Cc: grub-devel@gnu.org, 912846@bugs.debian.org
Subject: Re: Bug#912846: grub2: stop depending on ttf-dejavu-core
Message-ID: <20200526140101.w4kakghua4roqrrg@tomti.i.net-space.pl>
References: <20181104145749.GA16468@alf.mars>
 <20181105002211.nlu2fnfgkxeipalf@riva.ucam.org>
 <20181105043757.GA25287@alf.mars>
 <662e5cf359555d811ca9177cf1a954da08e0cb1f.camel@debian.org>
 <20200522145955.GT17201@riva.ucam.org>
 <0ab2edcc5fefea86c2db2423b905b2efe234d5fb.camel@debian.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0ab2edcc5fefea86c2db2423b905b2efe234d5fb.camel@debian.org>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/26 10:49:50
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
X-List-Received-Date: Tue, 26 May 2020 14:50:07 -0000

Hi,

In general I am OK with the patch. However, I want to ask you to respot
it using "git send-email". Additionally, please add proper commit message
and your SOB.

Daniel

On Sat, May 23, 2020 at 06:02:35PM +0200, Fabian Greffrath wrote:
> Control: forwarded -1 grub-devel@gnu.org
> Control: tags -1 upstream
>
> Hi grub devs,
>
> the attached patch adds /usr/share/fonts/truetype/dejavu to the DejaVu
> font search path in configure.ac. This is the directory where the
> fonts-dejavu-core package in Debian installs its fonts.
>
> Thanks!
>
>  - Fabian
>

> From a696233f623e9c2b480aa3ad10aed537c2890af6 Mon Sep 17 00:00:00 2001
> From: Fabian Greffrath <fabian@greffrath.com>
> Date: Tue, 19 May 2020 12:19:26 +0200
> Subject: [PATCH] add /u/s/fonts/truetype/dejavu to the DejaVu fonts search
>  paths
>
> ---
>  configure.ac | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/configure.ac b/configure.ac
> index b2576b0..41b8758 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -1669,7 +1669,7 @@ fi
>
>  if test x"$starfield_excuse" = x; then
>     for ext in pcf pcf.gz bdf bdf.gz ttf ttf.gz; do
> -     for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/truetype/ttf-dejavu /usr/share/fonts/dejavu /usr/share/fonts/truetype; do
> +     for dir in . /usr/src /usr/share/fonts/X11/misc /usr/share/fonts/truetype/dejavu /usr/share/fonts/truetype/ttf-dejavu /usr/share/fonts/dejavu /usr/share/fonts/truetype; do
>          if test -f "$dir/DejaVuSans.$ext"; then
>            DJVU_FONT_SOURCE="$dir/DejaVuSans.$ext"
>            break 2
> --
> 2.26.2

