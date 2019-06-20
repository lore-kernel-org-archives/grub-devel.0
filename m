Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hdsjI-0007dO-3h
	for mharc-grub-devel@gnu.org; Thu, 20 Jun 2019 04:47:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35918)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <scdbackup@gmx.net>) id 1hdsjF-0006s8-7u
 for grub-devel@gnu.org; Thu, 20 Jun 2019 04:47:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <scdbackup@gmx.net>) id 1hdsYh-0008EN-DC
 for grub-devel@gnu.org; Thu, 20 Jun 2019 04:36:40 -0400
Received: from mout.gmx.net ([212.227.15.18]:36985)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <scdbackup@gmx.net>) id 1hdsYh-0008CT-0R
 for grub-devel@gnu.org; Thu, 20 Jun 2019 04:36:39 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1561019794;
 bh=9RZ1pKEZ/YfYgRyD4TmH5DMyBo0CXECpqhHnCu0Y/Gg=;
 h=X-UI-Sender-Class:Date:From:To:Subject;
 b=ELvVfXPmH//v1s3TNSEmPwEGk96Uo83VB1WhMfJxOO3D4PzFMqZz8GFiRo7erbKrA
 hbZKd47Zu59xSa74Hsexj2catzWyggfj2MpbHTXfX5+9fBuUwzhI+fCF047iQTWSvj
 55dLPoy/e8VC4JcAB365nNqmbCAc3NT6Z1xOagII=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from scdbackup.webframe.org ([84.179.239.28]) by mail.gmx.com
 (mrgmx003 [212.227.17.190]) with ESMTPSA (Nemesis) id
 0Lymoh-1iiGak3jgl-016Bjf for <grub-devel@gnu.org>; Thu, 20 Jun 2019 10:36:33
 +0200
Date: Thu, 20 Jun 2019 10:36:42 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: [PATCH] docs: workaround for grub-mkrescue with older MacBooks
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-Id: <12458699297446906318@scdbackup.webframe.org>
X-Provags-ID: V03:K1:ULRi6nacaFn2ZhRy3wWX4UvDrdqAJ+MzNjK2DgeMeLWFF8c+vnB
 h0hjEicc1SPn2c7VG5QP1AoW8yWM9t9Miswv1TWifcFa2yYyC08X49zDOavtqc6eNI8P0Lt
 6xup3GAErVgTllswqOWfjnn+YcrKlxQuk/Bisc0MwHEEsswWaSYMuohBmYcW4HD7y8AlDqx
 1Vlk/2Wf/kL33KxY3yL/w==
X-UI-Out-Filterresults: notjunk:1;V03:K0:dMq1KY1TxoA=:ObeMP5LI2gt2DnJx2IngyY
 kZu20QXMyTkpuixGpjtSanVgHAsUIVb34hgiIRJGsz+t1W27P6uvg34k4Y+0A+nALakUtwVNW
 yPI9d6xdigSJGHAU8KVuFr6BaUtReoiCrV2lIVF+vGnDolKslATCbvsdn/Rn0mdsqrglvaqn/
 h4LWMCJQ/YJj/sOOy8abznlQSB54okMegIJ0XIrRlHRPUyYUgzYcrRaefcUZ/I2o3tc6APtk+
 OqGGAlmLs0AhWhT8xC+iK+w/nNB0qUDDcLMGgJ8tElkDA6+P6czBrZki5H6dI59etOi0e6lcq
 LvMTBisvX5hi/Vir7EPxneD/QtLDCRAxtzrsOdOrZI9WPpmMVyZmPOlp9Vt9KtD0kwMNox8Vx
 F4pzDxXf3WUsuwms24dba7cTQxKv6yAZ9G0i8eQPAiXjaA3e0Aqq6XwA9LNFVDi+ZmhYLCHts
 HvmV09ao2Oj9Zk+ECmX8dAHTVAxWFNdOtTPqYFSaSpguDHT2B6GVgF4xAN3hqp0Lnu2YmvaGS
 M9yBQV04IGHN4m5+xyUMHnIKKkFqo82vCnlQ9bqn46oVkuWIzPaIG/1aWa50ARrpuW9HfwBhp
 RQq3wc5BwFt6hEAQmuzdMXEpMGLNYwXrEDwec/r8tzIjSX9MYi/k4yA5wlgStu9bpkTsLlp9K
 S+Tjj+MRMENmdfvvF2ZIXkU+LwGKYuechBkb9Ju19zOx6SQzOlajUdjZabLnWfx4plYxb7v9U
 +b9q5usZMGZ7BdyUgVMYmWb1MIuDgvSV8X30qBbhei66m1tVNpRNfLF+L0ft7zwR7IeHuIaQi
 FKWWT6WJjHKfGx4v6faQ68y8L+JmeBVG05vjXF2owsc/tHHRMlt8y3pPIBbx+c6Jkz95iCBRm
 SDKZ02/1/io4Xkx2dmOvfESYl8fu+lG/D0Xm4Wr0AnMsF1ZrMKfhPE8qz79HeuIHXSplzwM+1
 pRNALJ296ytI6qzd6LhkkOpUq2eR8tDXdWThjkpt7Af5q6CM0hOK4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.15.18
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
X-List-Received-Date: Thu, 20 Jun 2019 08:47:34 -0000


Description of the workaround for firmware of older MacBooks which
stalls with a grub-mkrescue ISO image for platform "x86_64-efi" on
a USB stick.

Signed-off-by: Thomas Schmitt <scdbackup@gmx.net>
=2D--

diff --git a/docs/grub.texi b/docs/grub.texi
index 308b250..a9b38e9 100644
=2D-- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -6131,6 +6131,7 @@ Required files are:

 @menu
 * GRUB only offers a rescue shell::
+* Firmware stalls instead of booting GRUB::
 @end menu


@@ -6201,6 +6202,17 @@ support has not yet been added to GRUB.
 @end itemize


+@node Firmware stalls instead of booting GRUB
+@section Firmware stalls instead of booting GRUB
+
+The EFI implementation of some older MacBook laptops stalls when it gets
+presented a grub-mkrescue ISO image for platform "x86_64-efi" on a
+USB stick. Affected are models of year 2010 or earlier.
+Workaround is to zeroize the bytes 446 to 461 of the EFI partition, where
+mformat has put a partition table entry which claims partition start at
+block 0. This change will not hamper bootability on other machines.
+
+
 @node Invoking grub-install
 @chapter Invoking grub-install


