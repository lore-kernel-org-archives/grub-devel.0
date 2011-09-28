Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R91Up-0006oy-D2
	for mharc-grub-devel@gnu.org; Wed, 28 Sep 2011 17:16:51 -0400
Received: from eggs.gnu.org ([140.186.70.92]:47292)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1R91Un-0006ok-FB
	for grub-devel@gnu.org; Wed, 28 Sep 2011 17:16:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1R91Ul-0006Xt-Qt
	for grub-devel@gnu.org; Wed, 28 Sep 2011 17:16:49 -0400
Received: from acsinet15.oracle.com ([141.146.126.227]:53426)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1R91Ul-0006XF-Li
	for grub-devel@gnu.org; Wed, 28 Sep 2011 17:16:47 -0400
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by acsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	p8SLGg29029339
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 28 Sep 2011 21:16:44 GMT
Received: from acsmt357.oracle.com (acsmt357.oracle.com [141.146.40.157])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	p8SLGfjm018662
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 28 Sep 2011 21:16:42 GMT
Received: from abhmt107.oracle.com (abhmt107.oracle.com [141.146.116.59])
	by acsmt357.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p8SLGa4s029441
	for <grub-devel@gnu.org>; Wed, 28 Sep 2011 16:16:36 -0500
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 28 Sep 2011 14:16:36 -0700
Date: Wed, 28 Sep 2011 14:16:35 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: grub-devel@gnu.org
Subject: grub-mkstandalone help text fix
Message-ID: <alpine.GSO.2.00.1109281415400.101470@oretfbsg>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090208.4E838EBC.0069:SCFMA922111,ss=1,re=-4.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 141.146.126.227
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
X-List-Received-Date: Wed, 28 Sep 2011 21:16:50 -0000

Hi,

   I noticed the --help text was incorrect and incomplete, so here's a patch:

  --S

=== modified file 'util/grub-mkstandalone.in'
--- util/grub-mkstandalone.in   2011-07-25 06:19:30 +0000
+++ util/grub-mkstandalone.in   2011-09-28 21:13:36 +0000
@@ -47,9 +47,10 @@
    -h, --help              print this message and exit
    -v, --version           print the version information and exit
    -o, --output=FILE       save output in FILE [required]
-  -d, --directory=DIR     use images and modules under DIR [default=%s/@platform@]
+  -d, --directory=DIR     use images and modules under DIR [default=${libdir}/grub/@target_cpu@-@platform@]
    -O, --format=FORMAT     generate an image in format
-                          available formats: %s
+                          available formats: $(${bindir}/grub-mkimage --help | \
+                                               grep available\ formats | cut -f2 -d:)
    -C, --compression=(xz|none|auto)  choose the compression to use
    --modules=MODULES       pre-load specified modules MODULES
    --grub-mkimage=FILE     use FILE as grub-mkimage


