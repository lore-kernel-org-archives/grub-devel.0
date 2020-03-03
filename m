Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9APb-0000KY-C1
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2020 11:28:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:55659)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1j9APW-0000HO-8L
 for grub-devel@gnu.org; Tue, 03 Mar 2020 11:28:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1j9APV-0007fI-0C
 for grub-devel@gnu.org; Tue, 03 Mar 2020 11:28:46 -0500
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::10]:15921)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1j9APU-0007d3-Br
 for grub-devel@gnu.org; Tue, 03 Mar 2020 11:28:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1583252921;
 s=strato-dkim-0002; d=aepfle.de;
 h=In-Reply-To:References:Message-ID:Subject:Cc:To:From:Date:
 X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
 bh=VWeCmw4SELXXqCXBtx+dgsvZ7/GphqDWcY8vA6Jp2FM=;
 b=IOmLtzQPRZQ8dT0spR3UkPN/Ca4DoveQU07Y6nRle8+dq5w1ZejarBs5UY09BH9jni
 Pe55lOXRTv3YH9oKX1g2LY9BzNlgSHLQ9csr+ISV4dlgD42G+ruidDevu0C6PKQDm8Va
 eP2c7MS80pxYK2b8J76yAcmMFJPZJx0YQAXSbrG6FDUDaBgk0Txyp4dt8qXhH/Et6OhT
 NjgmCxznqrh2UZM0bEQVRH+k9dlRnrFx0maUH0kVUwO4lswnF8uiFNNU4URBo/MOyKNy
 LUP//dD3voxZjHkXqmYVAy2yNNPW+NykbSiNb17l9l5M2obI71BgicIHrCrSY798txBY
 UlIA==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QXkBR9MXjAuznLRsvz6zGrN/JP2665"
X-RZG-CLASS-ID: mo00
Received: from aepfle.de by smtp.strato.de (RZmta 46.2.0 AUTH)
 with ESMTPSA id u021a0w23GSeFlM
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Tue, 3 Mar 2020 17:28:40 +0100 (CET)
Date: Tue, 3 Mar 2020 17:28:37 +0100
From: Olaf Hering <olaf@aepfle.de>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: grub-devel@gnu.org
Subject: Re: master fails to create moddep.lst, related to luks2 changes
Message-ID: <20200303162837.GA10784@aepfle.de>
References: <20200303094824.297e6f84.olaf@aepfle.de>
 <85a85a78-0d54-0c4c-b93f-cc56c7658eb9@molgen.mpg.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <85a85a78-0d54-0c4c-b93f-cc56c7658eb9@molgen.mpg.de>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::10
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
X-List-Received-Date: Tue, 03 Mar 2020 16:28:49 -0000

On Tue, Mar 03, Paul Menzel wrote:

> Please bisect the problem to found out the commit introducing the build regression in your environment.


git bisect start
# bad: [d5a32255de0e073881980fca0262000c865b30dd] misc: Make grub_strtol() "end" pointers have safer const qualifiers
git bisect bad d5a32255de0e073881980fca0262000c865b30dd
# good: [4e75b2ae313b13b5bfb54cc5e5c53368d6eb2a08] sparc64: Fix BIOS Boot Partition support
git bisect good 4e75b2ae313b13b5bfb54cc5e5c53368d6eb2a08
# good: [528938d503088ce0e2fe7d83f8f711efefaed0fd] json: Import upstream jsmn-1.1.0
git bisect good 528938d503088ce0e2fe7d83f8f711efefaed0fd
# bad: [8c2c35dcc027a77aee48de89093d8770de0a8cf8] kern: Add %X option to printf functions
git bisect bad 8c2c35dcc027a77aee48de89093d8770de0a8cf8
# bad: [365e0cc3e7e44151c14dd29514c2f870b49f9755] disk: Implement support for LUKS2
git bisect bad 365e0cc3e7e44151c14dd29514c2f870b49f9755
# good: [9fbdec2f6b4fa8b549daa4d49134d1fe89d95ef9] bootstrap: Add gnulib's base64 module
git bisect good 9fbdec2f6b4fa8b549daa4d49134d1fe89d95ef9
# good: [dd3f49b106497416d4da557e8d583e1e9d6f2357] luks: Move configuration of ciphers into cryptodisk
git bisect good dd3f49b106497416d4da557e8d583e1e9d6f2357
# first bad commit: [365e0cc3e7e44151c14dd29514c2f870b49f9755] disk: Implement support for LUKS2

This is always a clean build.

Full logfile at https://build.opensuse.org/package/live_build_log/home:olh/grub2/SLE_15/x86_64
# curl https://build.opensuse.org/build/home:olh/SLE_15/x86_64/grub2/_log


Where is grub_debug_malloc/grub_debug_free supposed to come from?


Olaf

