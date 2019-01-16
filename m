Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gjsoC-0004Zy-Gv
	for mharc-grub-devel@gnu.org; Wed, 16 Jan 2019 16:33:12 -0500
Received: from eggs.gnu.org ([209.51.188.92]:38139)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gjsoA-0004I7-Dr
	for grub-devel@gnu.org; Wed, 16 Jan 2019 16:33:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gjsZO-0003j1-JP
	for grub-devel@gnu.org; Wed, 16 Jan 2019 16:17:56 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:39197)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gjsZO-0003Yo-7G
	for grub-devel@gnu.org; Wed, 16 Jan 2019 16:17:54 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38984 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1273005AbfAPVRv (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 16 Jan 2019 22:17:51 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 16 Jan 2019 22:17:49 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Prarit Bhargava <prarit@redhat.com>
Cc: grub-devel@gnu.org, javierm@redhat.com, mleitner@redhat.com,
	aruiz@redhat.com
Subject: Re: [PATCH v2 1/3] grub-editenv: Verify the variable size
Message-ID: <20190116211749.xv6suci4kpbuzvvb@tomti.i.net-space.pl>
References: <20190116183443.14978-1-prarit@redhat.com>
	<20190116183443.14978-2-prarit@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190116183443.14978-2-prarit@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 16 Jan 2019 21:33:11 -0000

On Wed, Jan 16, 2019 at 01:34:41PM -0500, Prarit Bhargava wrote:
> It is possible to execute 'grub-editenv - set ="some data"',
> which results in an unremoveable entry
>
> ="some data"

Please explain why it happens.

> Verify the variable has a size before setting a value.

s/variable/argument/
s/size/size greater than zero/

> Signed-off-by: Prarit Bhargava <prarit@redhat.com>
> Cc: mleitner@redhat.com
> Cc: pjones@redhat.com
> Cc: javierm@redhat.com
> Cc: aruiz@redhat.com
> Cc: Daniel Kiper <dkiper@net-space.pl>
> ---
>  util/grub-editenv.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/util/grub-editenv.c b/util/grub-editenv.c
> index 118e89fe57fe..0b6c69b9688c 100644
> --- a/util/grub-editenv.c
> +++ b/util/grub-editenv.c
> @@ -217,6 +217,9 @@ set_variables (const char *name, int argc, char *argv[])
>
>        *(p++) = 0;
>
> +      if (! grub_strlen(argv[0]))
> +        grub_util_error (_("No parameter specified"));

s/parameter/argument/

Daniel

