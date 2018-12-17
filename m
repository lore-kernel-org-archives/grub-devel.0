Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gZ07V-0000nw-9n
	for mharc-grub-devel@gnu.org; Mon, 17 Dec 2018 16:08:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59114)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <xypron.glpk@gmx.de>) id 1gZ07O-0000eW-Bc
	for grub-devel@gnu.org; Mon, 17 Dec 2018 16:08:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <xypron.glpk@gmx.de>) id 1gZ00J-0007BA-GJ
	for grub-devel@gnu.org; Mon, 17 Dec 2018 16:00:48 -0500
Received: from mout.gmx.net ([212.227.17.22]:39771)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <xypron.glpk@gmx.de>) id 1gZ00J-0006vI-50
	for grub-devel@gnu.org; Mon, 17 Dec 2018 16:00:43 -0500
Received: from tink.fritz.box ([84.118.159.3]) by mail.gmx.com (mrgmx103
	[212.227.17.174]) with ESMTPSA (Nemesis) id 0LuP19-1haktQ0V1j-011lzg;
	Mon, 17 Dec 2018 22:00:35 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
	Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: [PATCH 1/1] grub-core/loader/efi/fdt.c: do not copy random memory
Date: Mon, 17 Dec 2018 22:00:24 +0100
Message-Id: <20181217210024.1389-1-xypron.glpk@gmx.de>
X-Mailer: git-send-email 2.19.2
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Provags-ID: V03:K1:spJG1IKDbf9eWzNzPiQWiZ29UyfJ1WG965qp2CtLFXNiB2nzQZF
	2o/APeySBxhO4ywTs0ux6tzaOrSQ3iZNmLH5sSrynmn0kODg83JQXcr4wdsM44O/rQfsJg/
	EIQHuhHjqNSP7taKVauDhj4Ql2gJSH8EOn9EJbATkS4jK/CRs4aPUQ30TO5EG0BC9Kdp0Sz
	PJ02iR45/nobW/SRLJuRA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:TfmFXFm32y8=:2kO9Jjl0k00wHMJGtgVQq8
	nzPLLTUloK9WFrnFI8t+opI+M9DPhVvE2D4+3B8p9l6IhOskxB8zjT72NF0M27LHnsaBcFTFF
	5RTFV2SeklE2XwBy5TqaEMZjiDzF4fuAkrv3zIvgskjSLQ/2CaMhGkBE52pXS0xKeE8lRQ8Tx
	jURw9iZQOUTXLFlpwnEmejmNL8TGI1KlCRKLn3hdJGZVviitQlJgSq1lwGaZYuI8PEVXETEqk
	mSFmIglqsFbGLbdMysmOTeCn8mrhqBX5MehMGGVacDIDTrzfrvXBc9pahB+qR7crdHEva57R8
	m1Bh2u/lohhuKPeruhL6J0yLzHAdiFTxxAnh8/hWiaSLslqwjd8Xj00RuQWHA7J42ZW7Ojevr
	MLVGEG1yMzjMrM94o5IO+9tbgnaEpuHYFBhIhdU94A1Z0oSQf0VD15ftP7LHiiNvJe1lo3Jyc
	SP1J6S5+PAOOJrJ/NQJQeqjPOS8OVPUWlCQLkhGbmPUa+0eIDyPawXLi9Ogz/JeCOTEZk/OpQ
	/nbjYBmxDnYdANoMjEVSar0u06zUmseeUMaWD2+j0eYhd8r6AUaiaEs7uK1DX9cd6RH9AZBhN
	+ftY2r+3h9ITaEc8eQ3GRlWm1iCFhnRWc8OEJW0C+hFhsqLWhaBK9xMyXNSDzsK+6vwsryFra
	i0mdxOrCgEctzZwhoeH4GXXl7szULA5RiLASqM+t8qCymVIKPxk+s057+lOuHUYRjEfPW350O
	Dul+UJryzVwc2TjJH8YjEBQIwA8FNqneSnQ9awJToOXm/HdPlEYg8OjIgovUR4gG2ozOLz2Cx
	IxOGVLGZTpMxaDyZY8EDcC+YrEK+Lwm48Vl1tnoV3mWegDCGlhgvD1yXfsSYm6tWKhAOoDFqs
	kZPW42moSavO/CQdkhIobHPp2quK6TyuCa4pHhsKVYGagprEAlR56aSg0zsZaA
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.17.22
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
X-List-Received-Date: Mon, 17 Dec 2018 21:08:07 -0000

We should not try to copy any memory area which is outside of the original
fdt. If this extra memory is controlled by a hypervisor this might end
with a crash.

Signed-off-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
---
 grub-core/loader/efi/fdt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c
index a18ca8ccb..ee9c5592c 100644
--- a/grub-core/loader/efi/fdt.c
+++ b/grub-core/loader/efi/fdt.c
@@ -66,7 +66,7 @@ grub_fdt_load (grub_size_t additional_size)
 
   if (raw_fdt)
     {
-      grub_memmove (fdt, raw_fdt, size);
+      grub_memmove (fdt, raw_fdt, size - additional_size);
       grub_fdt_set_totalsize (fdt, size);
     }
   else
-- 
2.19.2


