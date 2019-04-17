Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hGcsi-0004jD-1N
	for mharc-grub-devel@gnu.org; Wed, 17 Apr 2019 01:13:12 -0400
Received: from eggs.gnu.org ([209.51.188.92]:48325)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <xypron.glpk@gmx.de>) id 1hGcsf-0004iu-Cu
	for grub-devel@gnu.org; Wed, 17 Apr 2019 01:13:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <xypron.glpk@gmx.de>) id 1hGcse-0006wY-GE
	for grub-devel@gnu.org; Wed, 17 Apr 2019 01:13:09 -0400
Received: from mout.gmx.net ([212.227.15.15]:40407)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <xypron.glpk@gmx.de>)
	id 1hGcse-0006td-4G; Wed, 17 Apr 2019 01:13:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
	s=badeba3b8450; t=1555477981;
	bh=onwj88zbTJNAATW5SxtRP1S6+oYDtBeMKCyBm1Yrg0k=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T4sUS4Lr0AERalyYyOx26fxZESzJmEH/c9rVqh0/yGQw2xPiJAq+oPsHu/TB9d2Py
	0uyWhA7E383Or2Q1GlJH2dcFXASlRew0YusgrNkW6Pf8FLa6jF44LS3KAi2Cq8BC33
	Zk5g5pYT1VyPnqBOYn6f8XCtoKiHx0Yk0TJeqLJM=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from LT02.fritz.box ([84.118.159.3]) by mail.gmx.com (mrgmx002
	[212.227.17.184]) with ESMTPSA (Nemesis) id 0Lx83d-1goBnh3Xpp-016fWz;
	Wed, 17 Apr 2019 07:13:00 +0200
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
	Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org,
	bug-grub@gnu.org, Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: [PATCH 1/1] efi: avoid NULL dereference if FilePath is NULL
Date: Wed, 17 Apr 2019 07:12:56 +0200
Message-Id: <20190417051256.2937-1-xypron.glpk@gmx.de>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20190416230117.t6y4yf555m5f3lp5@bivouac.eciton.net>
References: <20190416230117.t6y4yf555m5f3lp5@bivouac.eciton.net>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:4IsSXK3Cnj03kIXCfl9ImRk1/VeVAKXxrSw2Qg0KXwkWOTcxetA
	Fs/F+7qChI+7CmcpgT01fV2pxeNRKIZYOke8W7K1FWzRtV3cWj1ar7jaSm8FTo7UtRqsd5U
	nlX0W02R/wxiT22PD5bJ0BZOc10LIZDP7BczF/huf67FHENp8PYkESJ0uNWaNkBEzihwNVF
	UlPfQSqRyPiGTRsVeiAOw==
X-UI-Out-Filterresults: notjunk:1;V03:K0:ru6uWsmNCyk=:tJ5AvcEOahf2cUKjA4J8kC
	hT2tAXeHVWZqF9Erl5/QXrpppFhUAy6jTy3FrPSVQZyOkMMiahRD2V/1ZNH/Bbmr0T5xWCqkC
	KmDJ1XoBmHpqxOj3K+YcZ44S76CFHWXwYOXJewFVzoZHMaQkrORBFhyZhnY+fnney5HIMNe5a
	JVxNyw+zrX1CW2cQ6jmEgT+lrjjZKaYVhG2H67hX8VS/rALQBxSKQeE2QVmLweLLyGHlXf03X
	IVXbJmfZqGqIgv5gooH5odItheW+abyX0WpzUKhJRwMbft6QFKb+CluNr0hwNAa2ygQzN7nvQ
	MigeBMXYgXpo4RSIUfmPwFoa/TWGotgqONLHmxN/QM/hVeoIOL4pOQ+VFag9yq0bMICfjQetK
	a46f2wsbiYiwoPVxL8Pl6URpRVXIVsNrLGan9I2ibqcOKqfd4qD7IiRX2s2lZAIW8GMxj9TNg
	GnkLAOxXvJOp+58LQQpqM3kDmRbjoVcZPJIv7EUy1I+P/C5sMTgPwHzbgoX29B+UCkAA+zCjX
	NEeHEI+ciO3IaR6P0UT31kRIcuHEHrMPHgt734g5BDdMRAbEvI5sXREIg1one/PAGCHJOvVve
	k96/auBZoynh0hgPN86mFT3eLw6nQpG0lC8hkbH0ukk5Smh6k9TpJE4AtkCZR+7KEvdIi3gj+
	MrPs8yaZuoTINaCZrmCmaYGB+JfG3WyIDplYXGbl2dNzE3px36AtPCc1thmBBuwyCjr9LI2DQ
	T5RYs/WX1I6o+roUMsqh74b6Rab/C+K6Snzf4583RtvXE9dED2luJOQnhOPePx268/eFDlxPI
	Om4Hg/PBgxXM5hAMGIe4EoFXBI+84IFinCzOEkABcPqkEGjU6WNiefRmHYpMcQvNpCeUDSmAc
	w24AexO/WJbImrbL/cGQdWYDsBcl0B/SaRgJcuRvy/cDDNetoh8Eb+AHNclxls
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.15.15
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
X-List-Received-Date: Wed, 17 Apr 2019 05:13:10 -0000

The UEFI specification allows LoadImage() to be called with a memory
location only and without a device path. In this case FilePath will not be
set in the EFI_LOADED_IMAGE_PROTOCOL.

So in function grub_efi_get_filename() the device path argument may be
NULL. As we cannot determine the device path in this case just return NULL
from the function.

Signed-off-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>
=2D--
Resend
Cc: grub-devel@gnu.org
=2D--
 grub-core/kern/efi/efi.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
index 708581fcb..84e68cf31 100644
=2D-- a/grub-core/kern/efi/efi.c
+++ b/grub-core/kern/efi/efi.c
@@ -327,6 +327,9 @@ grub_efi_get_filename (grub_efi_device_path_t *dp0)
   grub_size_t filesize =3D 0;
   grub_efi_device_path_t *dp;

+  if (!dp0)
+    return NULL;
+
   dp =3D dp0;

   while (1)
=2D-
2.20.1


