Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hGdSn-0005gz-UF
	for mharc-grub-devel@gnu.org; Wed, 17 Apr 2019 01:50:29 -0400
Received: from eggs.gnu.org ([209.51.188.92]:54460)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <xypron.glpk@gmx.de>) id 1hGdSl-0005fm-US
	for grub-devel@gnu.org; Wed, 17 Apr 2019 01:50:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <xypron.glpk@gmx.de>) id 1hGdSk-0007BR-UB
	for grub-devel@gnu.org; Wed, 17 Apr 2019 01:50:27 -0400
Received: from mout.gmx.net ([212.227.17.20]:41925)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <xypron.glpk@gmx.de>)
	id 1hGdSh-000767-EB; Wed, 17 Apr 2019 01:50:23 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
	s=badeba3b8450; t=1555480215;
	bh=eriSB65NDhuc0Qwu7u0FQA4dDNW4ddD8CP7jqSQHaPQ=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date;
	b=cY/mrhMzNRvz1mRC0voQibEcqETEE+Kp5RtUBWhOS4uGpFsM9v1HUMOMZxeuPbWAp
	6UBS3rO6+Ucj4ngkgJdO9V7eIG9Mu22Xz1Sg+DwfK8l5CFnuYYBu+bhQPwW5MAEytZ
	taGoNzjQS6XJ52iVxTicQVqGtgHdmSj5054q0jB8=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from LT02.fritz.box ([84.118.159.3]) by mail.gmx.com (mrgmx103
	[212.227.17.174]) with ESMTPSA (Nemesis) id 0LhwAY-1gTUs10Lgo-00nAF3;
	Wed, 17 Apr 2019 07:50:15 +0200
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org,
	bug-grub@gnu.org, Julien ROBIN <julien.robin28@free.fr>,
	Alexander Graf <agraf@csgraf.de>, Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: [RFC 1/1] mkimage: revert "Align efi sections on 4k boundary"
Date: Wed, 17 Apr 2019 07:50:09 +0200
Message-Id: <20190417055009.3449-1-xypron.glpk@gmx.de>
X-Mailer: git-send-email 2.20.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:idK3os6B0EYEtLMqyiqkhL0HvL7/noe+jLWq6SgFjLPPT9B6TkE
	mzQLa3G6P4QPmGE0WYbj3vZUiz/Pdt9m9X/UbPhJPkWQvT/0qJkpkdtNotbzhLNw7X6gB4W
	AFTZpysAN8bL752UcP3GEK7KmYVq3/b6RIis/TmdN8H5mZUwdKbo/ADXu3oWyDEsaaGWHWt
	YVwzsBKrscsZ1Ggn5Wjfg==
X-UI-Out-Filterresults: notjunk:1;V03:K0:nhF/aZtBAnk=:HRXw/2au7j3wjVQzHBF4Zb
	wN+wldmLtz3I2WExQtvPPDBHLQdc8UKoo3il/ucskcQlCt/y8NyqvlIvDRB3nEuwqvHDMDJJU
	lrBazH4KWnjq6e8i3ZgF/I8wTgL73bpU1DjqC+X/cuG3zTMWio6CL/vF+rNZrH8aKUtHQl43W
	WOgwfVt2lFWuaItKfQ9gD24p/hlu1NTczz7Tu7WfEilnfw34e+wmbMEF3xrNSXDSyfvdG6P5Q
	H12QlROU2xOrE7o2d9APMBdkHst9r0tqXgEOd1x7YxHxzrxIgQfPQwqA7+NtrZh4aloul7a9d
	E6P8LJoK5im+LN9ZK7JXEgYG3wqEjzCL1nkeyTM9H2vYrBFnHJtk76C6uY3Ym+NXAH5wR5B8s
	wD3VSP+r+2HoARVAArwy7nZ3zF+dPhv6BlFHy+Fj1pzpkJKDtPWHFxrKvCctwvbNsJ2ysWmAS
	3hrJHi8S1lF27AchGPcuZdlTY4WHg+vUWfRItUUNQYWSRRXn+02gBSf4wEoaaDE4mkeo9bwJA
	pyFQQ2/cZXvoP9M7WaTO4ESyCgRWKgxxaTNfJ8G1FND8sVEsgURUZ2cX6NtOEOjKVW9cBh04K
	fx6kUhjvQi19Jr5u8rnQYAVm9vRmnMuKL5Lu5mDExeyoYDkUOjuCsjPnD0c77sWfLEgwbm681
	g3qp7Wpus4PkMuUF+mwK96WpOsP9TQPKV7od7bYXiAJl9wuZu2VEg1yUyR8pzI4on3lYL68gM
	Q187mbXqmtc6BoGcIDQJFeVmfsdc2SJFbTxYIh/rt0kUAbKIiBDSxOAfxS4dyyMCJz+wmFhNA
	xUn0HsGRDAb9rVGri7KlqqEiTalOGEKts84Z17opH2+sqbi/Ro5RBFmr8ZyUnRcXOQnbfuKnB
	OZHmlHsC9PyYQIhecex9gr3pkyrIUFAB83pIrmGXl/7NIpJHRxyBUqf6+kYQG/
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.17.20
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
X-List-Received-Date: Wed, 17 Apr 2019 05:50:29 -0000

Since this commit a51f953f4ee8 ("mkimage: Align efi sections on 4k
boundary") grubarm.efi crashes. Let's revert it.

a51f953f4ee8 ("mkimage: Align efi sections on 4k boundary")
Signed-off-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
=2D--
As Alexander Graf pointed out in a private mail without his patch
Qcom ARM notebooks did not work. So I am sending this as an RFC.
=2D--
 include/grub/efi/pe32.h | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/include/grub/efi/pe32.h b/include/grub/efi/pe32.h
index 0ed8781f0..d1359eb66 100644
=2D-- a/include/grub/efi/pe32.h
+++ b/include/grub/efi/pe32.h
@@ -20,7 +20,6 @@
 #define GRUB_EFI_PE32_HEADER	1

 #include <grub/types.h>
-#include <grub/efi/memory.h>

 /* The MSDOS compatibility stub. This was copied from the output of
    objcopy, and it is not necessary to care about what this means.  */
@@ -51,14 +50,8 @@
 /* According to the spec, the minimal alignment is 512 bytes...
    But some examples (such as EFI drivers in the Intel
    Sample Implementation) use 32 bytes (0x20) instead, and it seems
-   to be working.
-
-   However, there is firmware showing up in the field now with
-   page alignment constraints to guarantee that page protection
-   bits take effect. Because currently existing GRUB code can not
-   properly distinguish between in-memory and in-file layout, let's
-   bump all alignment to GRUB_EFI_PAGE_SIZE. */
-#define GRUB_PE32_SECTION_ALIGNMENT	GRUB_EFI_PAGE_SIZE
+   to be working. For now, GRUB uses 512 bytes for safety.  */
+#define GRUB_PE32_SECTION_ALIGNMENT	0x200
 #define GRUB_PE32_FILE_ALIGNMENT	GRUB_PE32_SECTION_ALIGNMENT

 struct grub_pe32_coff_header
=2D-
2.20.1


