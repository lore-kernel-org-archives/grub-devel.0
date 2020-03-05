Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9qxi-0005co-SL
	for mharc-grub-devel@gnu.org; Thu, 05 Mar 2020 08:54:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:56159)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j9qxh-0005ce-9D
 for grub-devel@gnu.org; Thu, 05 Mar 2020 08:54:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j9qxg-00053r-0p
 for grub-devel@gnu.org; Thu, 05 Mar 2020 08:54:53 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:47977)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j9qxf-0004x1-LC
 for grub-devel@gnu.org; Thu, 05 Mar 2020 08:54:51 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57038 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S83135AbgCENyt (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 5 Mar 2020 14:54:49 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 5 Mar 2020 14:54:46 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Peter Jones <pjones@redhat.com>
Subject: Re: [PATCH v2 08/12] kern: Make grub_error() more verbose
Message-ID: <20200305135446.weetilwd6hzva2yg@tomti.i.net-space.pl>
References: <20200304115851.3474263-1-javierm@redhat.com>
 <20200304115851.3474263-9-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200304115851.3474263-9-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Thu, 05 Mar 2020 13:54:54 -0000

On Wed, Mar 04, 2020 at 12:58:47PM +0100, Javier Martinez Canillas wrote:
> From: Peter Jones <pjones@redhat.com>
>
> Add file and line to grub_error() output to make troubleshooting easier.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

