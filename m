Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dYZ04-0007VQ-PM
	for mharc-grub-devel@gnu.org; Fri, 21 Jul 2017 10:33:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35182)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <javierm@redhat.com>) id 1dYZ02-0007SZ-82
	for grub-devel@gnu.org; Fri, 21 Jul 2017 10:33:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <javierm@redhat.com>) id 1dYYzz-0002mj-5W
	for grub-devel@gnu.org; Fri, 21 Jul 2017 10:33:50 -0400
Received: from mx1.redhat.com ([209.132.183.28]:50800)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <javierm@redhat.com>) id 1dYYzy-0002m4-Vf
	for grub-devel@gnu.org; Fri, 21 Jul 2017 10:33:47 -0400
Received: from smtp.corp.redhat.com (int-mx03.intmail.prod.int.phx2.redhat.com
	[10.5.11.13])
	(using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mx1.redhat.com (Postfix) with ESMTPS id 66AE0C00EB15;
	Fri, 21 Jul 2017 14:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.3.2 mx1.redhat.com 66AE0C00EB15
Authentication-Results: ext-mx08.extmail.prod.ext.phx2.redhat.com;
	dmarc=none (p=none dis=none) header.from=redhat.com
Authentication-Results: ext-mx08.extmail.prod.ext.phx2.redhat.com;
	spf=pass smtp.mailfrom=javierm@redhat.com
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.redhat.com 66AE0C00EB15
Received: from [10.36.116.134] (ovpn-116-134.ams2.redhat.com [10.36.116.134])
	by smtp.corp.redhat.com (Postfix) with ESMTP id 7564280B2A;
	Fri, 21 Jul 2017 14:23:49 +0000 (UTC)
Subject: Re: [PATCH 1/2] Verify commands executed by grub
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Matthew Garrett <mjg59@google.com>
References: <20170705211957.116885-1-mjg59@google.com>
	<20170705211957.116885-2-mjg59@google.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <e7aa45c0-4997-5d86-b384-b50beb6e393c@redhat.com>
Date: Fri, 21 Jul 2017 16:23:48 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.2.1
MIME-Version: 1.0
In-Reply-To: <20170705211957.116885-2-mjg59@google.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 2.79 on 10.5.11.13
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.5.16
	(mx1.redhat.com [10.5.110.32]);
	Fri, 21 Jul 2017 14:23:50 +0000 (UTC)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.132.183.28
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
X-List-Received-Date: Fri, 21 Jul 2017 14:33:51 -0000

On 07/05/2017 11:19 PM, Matthew Garrett wrote:
> Pass commands to the verification code. We want to be able to log these
> in the TPM verification case.
> ---
>  grub-core/script/execute.c | 27 ++++++++++++++++++++++++---
>  include/grub/verify.h      |  1 +
>  2 files changed, 25 insertions(+), 3 deletions(-)
> 
Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
Tested-by: Javier Martinez Canillas <javierm@redhat.com>

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat

