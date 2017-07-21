Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dYYuR-0004N7-HD
	for mharc-grub-devel@gnu.org; Fri, 21 Jul 2017 10:28:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32942)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <javierm@redhat.com>) id 1dYYuP-0004Lg-Ib
	for grub-devel@gnu.org; Fri, 21 Jul 2017 10:28:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <javierm@redhat.com>) id 1dYYuO-0007QQ-Lm
	for grub-devel@gnu.org; Fri, 21 Jul 2017 10:28:01 -0400
Received: from mx1.redhat.com ([209.132.183.28]:41846)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <javierm@redhat.com>) id 1dYYuO-0007Q1-Ei
	for grub-devel@gnu.org; Fri, 21 Jul 2017 10:28:00 -0400
Received: from smtp.corp.redhat.com (int-mx06.intmail.prod.int.phx2.redhat.com
	[10.5.11.16])
	(using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mx1.redhat.com (Postfix) with ESMTPS id 1EC9B63144;
	Fri, 21 Jul 2017 14:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.3.2 mx1.redhat.com 1EC9B63144
Authentication-Results: ext-mx09.extmail.prod.ext.phx2.redhat.com;
	dmarc=none (p=none dis=none) header.from=redhat.com
Authentication-Results: ext-mx09.extmail.prod.ext.phx2.redhat.com;
	spf=pass smtp.mailfrom=javierm@redhat.com
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.redhat.com 1EC9B63144
Received: from [10.36.116.134] (ovpn-116-134.ams2.redhat.com [10.36.116.134])
	by smtp.corp.redhat.com (Postfix) with ESMTP id 7288B74440;
	Fri, 21 Jul 2017 14:22:12 +0000 (UTC)
From: Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: Add TPM measured boot support
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Matthew Garrett <mjg59@srcf.ucam.org>
References: <20170705211957.116885-1-mjg59@google.com>
	<20170720224111.GA5619@srcf.ucam.org>
Message-ID: <87e58b42-a045-d770-f773-d24f11c41d6c@redhat.com>
Date: Fri, 21 Jul 2017 16:22:11 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.2.1
MIME-Version: 1.0
In-Reply-To: <20170720224111.GA5619@srcf.ucam.org>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 2.79 on 10.5.11.16
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.5.16
	(mx1.redhat.com [10.5.110.38]);
	Fri, 21 Jul 2017 14:22:13 +0000 (UTC)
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
X-List-Received-Date: Fri, 21 Jul 2017 14:28:02 -0000

Hello Matthew,

On 07/21/2017 12:41 AM, Matthew Garrett wrote:
> On Wed, Jul 05, 2017 at 02:19:55PM -0700, Matthew Garrett wrote:
>> This patchset extends the verifier framework to support verifying commands
>> executed by Grub, and makes use of this to add support for measuring files
>> and commands executed by grub into the TPM on UEFI-based systems.
> 
> Any feedback on this? Vladimir, are you planning on merging your 
> verifier branch?
> 

I've given a try to this new version of your patches and it worked correctly:

$ tpm2_listpcrs -L 0x4:8,9

Bank/Algorithm: TPM_ALG_SHA1(0x0004)
PCR_08: fb 91 4b bb 62 48 00 7f 5f 32 d0 58 24 23 92 a6 a8 39 7a c4
PCR_09: 78 cc c7 b8 4c 95 dc 21 8e bd a2 07 d9 94 0a 4c 95 e6 44 d2

Without your patches:

$ tpm2_listpcrs -L 0x4:8,9
PCR_08: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
PCR_09: aa 40 46 af 96 b1 62 d0 8e 9c 10 b2 1a 2f a8 5e ac 84 cd e4

I've also tested changing the linux image, modifying the kernel command line
parameters, inserting other grub modules and changing the grub commands. In
all cases I see that the PCR hashes changed.

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat

