Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c2t3f-0002gn-R1
	for mharc-grub-devel@gnu.org; Sat, 05 Nov 2016 00:58:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54768)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bugfood-ml@fatooh.org>) id 1c2t3e-0002gc-1h
	for grub-devel@gnu.org; Sat, 05 Nov 2016 00:58:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bugfood-ml@fatooh.org>) id 1c2t3b-0002NT-0d
	for grub-devel@gnu.org; Sat, 05 Nov 2016 00:58:22 -0400
Received: from juniper.fatooh.org ([173.255.221.30]:39288)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <bugfood-ml@fatooh.org>)
	id 1c2t3a-0002Lz-OV
	for grub-devel@gnu.org; Sat, 05 Nov 2016 00:58:18 -0400
Received: from juniper.fatooh.org (juniper.fatooh.org [127.0.0.1])
	(using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by juniper.fatooh.org (Postfix) with ESMTPS id 75AE1414CE
	for <grub-devel@gnu.org>; Fri,  4 Nov 2016 21:58:15 -0700 (PDT)
Received: from juniper.fatooh.org (juniper.fatooh.org [127.0.0.1])
	by juniper.fatooh.org (Postfix) with ESMTP id 5A7A3418E4
	for <grub-devel@gnu.org>; Fri,  4 Nov 2016 21:58:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha1; c=simple; d=fatooh.org; h=from:subject
	:to:message-id:date:mime-version:content-type
	:content-transfer-encoding; s=dkim; bh=gh+yREhJYZvfSoa79GTXYyrmS
	GU=; b=M1JKJ2qfc0nezNpBpWSDT2V80HmqCbR7XxtZT7P8DCCW3dMjmLtgCSNKE
	oOG0V1pRxZvH8LGJnzLIn06EJ/cn46174Bg+tXK1o1uxdBXPODXDX6bczUgsYKZN
	RLX5c5x5M989NkWNv4hlENb08IHzc0ufIvuNTFxIeWkb7gc4UM=
DomainKey-Signature: a=rsa-sha1; c=simple; d=fatooh.org; h=from:subject
	:to:message-id:date:mime-version:content-type
	:content-transfer-encoding; q=dns; s=dkim; b=N/Khl9qikVmVZ28Ndxo
	WXrqjoit3O2FR//rbmUCNikcqdYeAHhJ8J2n6h/h4ceT0UrKDjd2KMCbbSNUNbD+
	GGpLslsLZ2CkDI6mn2QuNmOgwtmxoy3IkBD3KOD1uRcN/S64i7Cc5TSbsbO538IM
	EQVvqZa+zQS7Mnl7MZSEcwfc=
Received: from [198.18.0.3] (173-164-227-83-SFBA.hfc.comcastbusiness.net
	[173.164.227.83])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by juniper.fatooh.org (Postfix) with ESMTPSA id 3F739414CE
	for <grub-devel@gnu.org>; Fri,  4 Nov 2016 21:58:15 -0700 (PDT)
From: Corey Hickey <bugfood-ml@fatooh.org>
Subject: [PATCH] fix detection of non-LUKS CRYPT
To: grub-devel@gnu.org
Message-ID: <43313b6e-80c2-fafb-286b-47db8b180f6a@fatooh.org>
Date: Fri, 4 Nov 2016 21:58:14 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Icedove/45.4.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 173.255.221.30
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
X-List-Received-Date: Sat, 05 Nov 2016 04:58:23 -0000

Recent grub no longer detects non-LUKS ("plain dm-crypt") devices
properly. I think I tracked it down; the following patch fixes the
problem for me.


commit 4eb670dc50fe84012ec3e1f226ef9e94d8fa4b2b
Author: Corey Hickey <bugfood-c@fatooh.org>
Date:   Sun Oct 30 22:35:32 2016 -0700

    devmapper: fix detection of non-LUKS CRYPT
    
    grub_util_get_dm_abstraction() does a string comparison of insufficient
    length. When using a UUID such as "CRYPT-PLAIN-sda6_crypt", the function
    returns GRUB_DEV_ABSTRACTION_LUKS.
    
    This results in the error:
        ./grub-probe: error: disk `cryptouuid/sda6_crypt' not found.
    
    This appears to be a copy/paste error introduced in:
    a10e7a5a8918bea6e2632055129fa9b516fe965a
    
    The bug was (apparently) latent until revealed by:
    3bca85b4184f74995a7cc2791e432173fde26d34
    
    Signed-off-by: Corey Hickey <bugfood-c@fatooh.org>

diff --git a/grub-core/osdep/devmapper/getroot.c b/grub-core/osdep/devmapper/getroot.c
index 72e5582..a13a39c 100644
--- a/grub-core/osdep/devmapper/getroot.c
+++ b/grub-core/osdep/devmapper/getroot.c
@@ -143,7 +143,7 @@ grub_util_get_dm_abstraction (const char *os_dev)
       grub_free (uuid);
       return GRUB_DEV_ABSTRACTION_LVM;
     }
-  if (strncmp (uuid, "CRYPT-LUKS1-", 4) == 0)
+  if (strncmp (uuid, "CRYPT-LUKS1-", 12) == 0)
     {
       grub_free (uuid);
       return GRUB_DEV_ABSTRACTION_LUKS;


Thanks,
Corey

