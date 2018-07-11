Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fdCu6-00069O-JY
	for mharc-grub-devel@gnu.org; Wed, 11 Jul 2018 07:03:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54665)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fdCu4-00067e-EG
	for grub-devel@gnu.org; Wed, 11 Jul 2018 07:03:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fdCu0-0008BC-Cz
	for grub-devel@gnu.org; Wed, 11 Jul 2018 07:03:23 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:40458)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fdCu0-0008B5-4X
	for grub-devel@gnu.org; Wed, 11 Jul 2018 07:03:20 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w6BAwtFS000828; Wed, 11 Jul 2018 11:03:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=1iZgumZqkzE/PVy+w7kwrvbQGF3X+JMYuFD2o9lI8zE=;
	b=KxamGNYMjLWN7lmMvGN2xuc0nJlH/9xqkZmWQ6pCKNjg80QUGHEGothJ83eBnU0J1q2p
	Bhp5AeYgdadeeQVTtHkL7LxgqNzeNWD9no9cF2I/HM8u2/74gmTpYRh54N1Dp+tOQlQM
	HuFV9uULd32bw2giaZGUTad/VgCMZwn6mOKOmhXJ2occNTs/7faL7C6r3Z5xFpv0PJ7X
	/0AflvUuXPh7/xMKVpSei28PRYtL6Dkz95it0DbMuvCi+wrT4rYrFvRmfoGtfgKYOMP2
	aGVOBVx8f9eRso+YXRv97zsSPEyxnyFbrcQna6kZytbqrjTJvYRb8+VOE3h3teI+X/dw
	pQ== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2120.oracle.com with ESMTP id 2k2p7dwqbv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 11 Jul 2018 11:03:18 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w6BB3Hso016204
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 11 Jul 2018 11:03:17 GMT
Received: from abhmp0008.oracle.com (abhmp0008.oracle.com [141.146.116.14])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w6BB3Gf7007499;
	Wed, 11 Jul 2018 11:03:16 GMT
Received: from olila.local.net-space.pl (/10.175.187.198)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 11 Jul 2018 04:03:16 -0700
Date: Wed, 11 Jul 2018 13:03:12 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org, Alexander Graf <agraf@suse.de>
Subject: Re: [RFC PATCH] i386: don't include lib/i386/reset.c in EFI builds
Message-ID: <20180711110312.GG26572@olila.local.net-space.pl>
References: <20180709184906.27831-1-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180709184906.27831-1-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8950
	signatures=668706
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1806210000 definitions=main-1807110118
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Wed, 11 Jul 2018 11:03:25 -0000

On Mon, Jul 09, 2018 at 07:49:06PM +0100, Leif Lindholm wrote:
> Commit 0ba90a7f0178 ("efi: Move grub_reboot() into kernel") broke
> the build on i386-efi - genmoddep.awk bails out with message
>   grub_reboot in reboot is duplicated in kernel
> This is because both lib/i386/reset.c and kern/efi/efi.c now provide
> this function.
>
> Rather than explicitly list each i386 platform variant in
> Makefile.core.def, include the contents of lib/i386/reset.c only when
> GRUB_MACHINE_EFI is not set.

Could you try the patch below? It seems better to me.

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index fc4767f..820ddc3 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -870,8 +870,8 @@ module = {

 module = {
   name = reboot;
-  i386 = lib/i386/reboot.c;
-  i386 = lib/i386/reboot_trampoline.S;
+  i386_pc = lib/i386/reboot.c;
+  i386_pc = lib/i386/reboot_trampoline.S;
   powerpc_ieee1275 = lib/ieee1275/reboot.c;
   sparc64_ieee1275 = lib/ieee1275/reboot.c;
   mips_arc = lib/mips/arc/reboot.c;

Daniel

