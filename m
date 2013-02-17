Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U7BKo-0007XR-Bu
	for mharc-grub-devel@gnu.org; Sun, 17 Feb 2013 15:59:42 -0500
Received: from eggs.gnu.org ([208.118.235.92]:56938)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gnutoo@no-log.org>) id 1U7BDv-0006UK-0v
	for grub-devel@gnu.org; Sun, 17 Feb 2013 15:52:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gnutoo@no-log.org>) id 1U7BDt-0004Vv-Qz
	for grub-devel@gnu.org; Sun, 17 Feb 2013 15:52:34 -0500
Received: from 6.mo5.mail-out.ovh.net ([178.32.119.138]:49321
	helo=mo5.mail-out.ovh.net) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gnutoo@no-log.org>) id 1U7BDt-0004Vi-Gw
	for grub-devel@gnu.org; Sun, 17 Feb 2013 15:52:33 -0500
Received: from mail98.ha.ovh.net (b9.ovh.net [213.186.33.59])
	by mo5.mail-out.ovh.net (Postfix) with SMTP id 0310CFFACFD
	for <grub-devel@gnu.org>; Sun, 17 Feb 2013 22:03:12 +0100 (CET)
Received: from b0.ovh.net (HELO queueout) (213.186.33.50)
	by b0.ovh.net with SMTP; 17 Feb 2013 22:52:31 +0200
Received: from host99-45-dynamic.117-80-r.retail.telecomitalia.it (HELO
	m4a785t-m.gnutoo.workgroup) (denis%eukrea.com@80.117.45.99)
	by ns0.ovh.net with SMTP; 17 Feb 2013 22:52:30 +0200
Date: Sun, 17 Feb 2013 21:52:09 +0100
From: Denis 'GNUtoo' Carikli <GNUtoo@no-log.org>
To: grub-devel@gnu.org
X-Ovh-Mailout: 178.32.228.5 (mo5.mail-out.ovh.net)
Subject: [MERGE] * grub-core/Makefile.core.def: permit to build linux16 for
	coreboot.
Message-ID: <20130217215209.24c80653@m4a785t-m.gnutoo.workgroup>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.15; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="MP_/DA+BU9AbemakpuQ=pUafKte"
X-Ovh-Tracer-Id: 4831799451027603086
X-Ovh-Remote: 80.117.45.99 (host99-45-dynamic.117-80-r.retail.telecomitalia.it)
X-Ovh-Local: 213.186.33.20 (ns0.ovh.net)
X-OVH-SPAMSTATE: OK
X-OVH-SPAMSCORE: 0
X-OVH-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrfeeitddrfeduucetufdoteggodetrfcurfhrohhfihhlvgemucfqggfjnecuuegrihhlohhuthemuceftddtnecu
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrfeeitddrfeduucetufdoteggodetrfcurfhrohhfihhlvgemucfqggfjnecuuegrihhlohhuthemuceftddtnecu
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
X-Received-From: 178.32.119.138
X-Mailman-Approved-At: Sun, 17 Feb 2013 15:59:40 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 17 Feb 2013 20:52:36 -0000

--MP_/DA+BU9AbemakpuQ=pUafKte
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

Here's a small change for enabling the linux16 command(needed for ipxe)
with the coreboot target.

As stated in the commit message linux16 doesn't work yet.

Denis.
--MP_/DA+BU9AbemakpuQ=pUafKte
Content-Type: text/x-patch
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=grub-4695.patch

# Bazaar merge directive format 2 (Bazaar 0.90)
# revision_id: gnutoo@no-log.org-20130217204650-bshkr0dhq5paqdwr
# target_branch: http://bzr.savannah.gnu.org/r/grub/trunk/grub/
# testament_sha1: 53580e95df91a29167d3b8747810d6e53a1c7029
# timestamp: 2013-02-17 21:50:09 +0100
# base_revision_id: phcoder@gmail.com-20130206163729-9hvyp8zymvilwmao
# 
# Begin patch
=== modified file 'grub-core/Makefile.core.def'
--- grub-core/Makefile.core.def	2013-02-01 20:49:29 +0000
+++ grub-core/Makefile.core.def	2013-02-17 20:46:50 +0000
@@ -1384,9 +1384,10 @@
 
 module = {
   name = linux16;
-  i386_pc = loader/i386/pc/linux.c;
-  i386_pc = lib/cmdline.c;
+  common = loader/i386/pc/linux.c;
+  common = lib/cmdline.c;
   enable = i386_pc;
+  enable = i386_coreboot;
 };
 
 module = {

# Begin bundle
IyBCYXphYXIgcmV2aXNpb24gYnVuZGxlIHY0CiMKQlpoOTFBWSZTWSkyhLgAAZRfgAAQUPP//16D
AgC/7//wUAP+5123Y3Gjm7bNwSiJMGjUNGRqeU9CaniZhU2gnqMgkoTTU2jQ1PUyYUanqAHqD1DQ
AEoIJoamqfkap7JNTxIPUAyHqMgGA0AAA0AAAAAASSQ0TCbQptMjU0NAaDTRoA2fC8bhDiaK2fHa
rq7paUDYZpWjvHOHsvj+fbuezMuNv2Tj5SsV1ORFoOz+Fg/Ds+uXccKt42x7beftletHa5oXZ1Zt
VJKV32ylB6rr6vvvzo+CMqFd2Cmk9k7DYp+Q7C2CAvK2ckvvPXYfLzxG/3YGrUZglk3DC51OrL/f
SwRV2a4REg+ipPruB1EPcFFEUvcSqy4gyYxvLvSJHJEaBGOWcf0VE9eEIbqz0e+X6gzRHCClog+X
EehWmz/MW8tS9cMR4u2ZnwNzBXwics7mbsVGCNxWOS0zZEpfYRJpXZQHN/8nAQW0phvjri2SmCbi
o8Rgwopxg696zlrtZMJmLsQjO9tJS/NYlMP5xtVZqpzhE8x+xZ3Wjx0Nhjk0e8LRRpJUkrY2u0x6
k4V3swrMAHIbT2YTwvTyFXTx8Ly7B0HFo1XsXjwurlSLiOp1UqGwaX1GJlS041yd1xrQx+K/mSbp
z6cJsem3X5YtJ1zYmyQBpLEmE4rl1Xj9RUfS1deanHxn1yDciRuVFPmHfBl3c76JPBXRplQwygOO
1oecf5Iy3pUTTbA9gl/pk12i6LyzJMJeqHhtAp7fmXZ83MiYcxZ8on0nG8SHchRZD1K5DsPO5K3e
SP7Y4XbJl6WhOFLz1aVN/0rcru+nqyxmZ2LnBNeucMQ9Fx6w2FudOUX1dxp9RUOe+bvpzDUWCLuv
DAw0WbSdksgcJjXytsbnXRcHubtcr8Vm8ML7KfP7kMUVIXpXtYGeXWu03VPHBIjM/laMGa8OPIzb
KlvjLTOe8RqjsVL4FoE1Ii80PsMTEWGNb9JYGJrCSIWQqiVQDLfmLKqrHtbv3ppqiTmDZih21PKD
tCmH05ar47wlsnB20jmxg2cuDLcJ6cGkJgc0He5iMiks9OLpWQbU2o0SZZaxbh2C/2qiupKPOJLO
5PRzctpYeCUsINVzEUnfIkhBcY96IqDqlDEUQtmwmMkupyV5oDRcVrCRLzHpSFIbqUGROX5NqDKw
XdLeCndBTPJmNWStmLZrF4PO2D7Kw3lxdn0E0E2lnc6uOzdBGR1BQ0VEhFCzpUiiT75OD74bOEKi
y5ChhpAp0bLA2rXISgNYnLGiTQwMbFZvnpgRO4EI3U0FjEsk9BGv+0TThQD2VWmIgFrG8hKY3NE5
KnWdiXJUFNaRmqlGPEp6juyi2uTGkKCOo6JcUpBWSYp/xdyRThQkCkyhLgA=

--MP_/DA+BU9AbemakpuQ=pUafKte--

