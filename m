Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fYI9B-00044G-7B
	for mharc-grub-devel@gnu.org; Wed, 27 Jun 2018 17:38:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59953)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1fYI99-000448-Ki
	for grub-devel@gnu.org; Wed, 27 Jun 2018 17:38:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1fYI98-00054W-Sk
	for grub-devel@gnu.org; Wed, 27 Jun 2018 17:38:39 -0400
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:56173)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <ignat@cloudflare.com>)
	id 1fYI98-000538-M3
	for grub-devel@gnu.org; Wed, 27 Jun 2018 17:38:38 -0400
Received: by mail-wm0-x22e.google.com with SMTP id v16-v6so7376272wmv.5
	for <grub-devel@gnu.org>; Wed, 27 Jun 2018 14:38:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:from:date:message-id:subject:to;
	bh=2At+dA9Xq4J5j1Lp5a299e5fCbgFXdVZQ3Aut5xUcTM=;
	b=teKgOfb5WDPQcdBy1nsIxbVH7qCs4T2QGuJUvxrWUbmNc5Ge4FPeDz4bFgXBnRDhhH
	0u6Axia2N25HiJCxZYmo3mWVVjZN1LrNzmUHLDiO27nSTtmtwgtvtWJ4MnbhsEMPctZy
	l77naQnHNLFsgTup9SBy2/ouc8URk6dRKiifQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=2At+dA9Xq4J5j1Lp5a299e5fCbgFXdVZQ3Aut5xUcTM=;
	b=k3jIwHDO3MfAQX+RtzSD2CLtJpgbLyULCJvV81rzSagy8beo9SAEs3l3RYjGLTS4mN
	evVl4M1IgU2J8lfOFnphggknVBiSiFVPVJi/0gMUYccIU6ySNjJ8GlXe0sfha9itfopr
	YzzW2PRPGRYtGDjBAFd9BaeuGPR5uzRrUVVRY+c+TyoeHMSriJx/6O6nLZ7OUUYQT4E2
	YyuI5oMPcowCSFjYFHrRm9QaDZVhZ9OVvA7KO1Y4Zh6KNhtNIZyHtk4IqabwgiOWdvHq
	pUp8urcrkqdk1+wREe2rerQ+Gz3BUZ2uDhq8MZCA28vRGJmFLo+f70DlnoLCOp3LYTx+
	v/LA==
X-Gm-Message-State: APt69E0PzrRR+TKdJUK8fU+xHlsOYfMJZfoWxDbSXx92zd65OS3hW3qx
	mHW9wv5F9OpfuL/IIvSouECDlTtyl6VexurdKL/nXqPFl/8=
X-Google-Smtp-Source: AAOMgpd1q4c26iwD9ZoKTKpX8Me0EvEkjtObqtMzrgi3+jigekRkp2PAZoLJmiuYvaRyrKF2WUyRVXg3QZ+qfsogUcg=
X-Received: by 2002:a1c:16cc:: with SMTP id
	195-v6mr5732404wmw.87.1530135517049; 
	Wed, 27 Jun 2018 14:38:37 -0700 (PDT)
MIME-Version: 1.0
Received: by 2002:adf:bc93:0:0:0:0:0 with HTTP; Wed, 27 Jun 2018 14:38:36
	-0700 (PDT)
From: Ignat Korchagin <ignat@cloudflare.com>
Date: Wed, 27 Jun 2018 22:38:36 +0100
Message-ID: <CALrw=nERSHMt2Oqz-DORT2mXX9=gMVmroxFvkyeAirXOE7MokA@mail.gmail.com>
Subject: [PATCH] mbi: fix compilation error in
	grub-core/loader/multiboot_elfxx.c
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::22e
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
X-List-Received-Date: Wed, 27 Jun 2018 21:38:40 -0000

Signed-off-by: Ignat Korchagin <ignat@cloudflare.com>
---
 grub-core/loader/multiboot_elfxx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/loader/multiboot_elfxx.c
b/grub-core/loader/multiboot_elfxx.c
index ae36d9d49..70cd1db51 100644
--- a/grub-core/loader/multiboot_elfxx.c
+++ b/grub-core/loader/multiboot_elfxx.c
@@ -127,7 +127,7 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
     mld->load_base_addr = mld->link_base_addr;

   grub_dprintf ("multiboot_loader", "relocatable=%d, link_base_addr=0x%x, "
- "load_base_addr=0x%x\n", relocatable,
+ "load_base_addr=0x%x\n", mld->relocatable,
  mld->link_base_addr, mld->load_base_addr);

   /* Load every loadable segment in memory.  */
--
2.11.0

