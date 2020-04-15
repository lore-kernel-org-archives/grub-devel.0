Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jOizl-00066l-0r
	for mharc-grub-devel@gnu.org; Wed, 15 Apr 2020 10:26:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45881)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <f.suligoi@asem.it>) id 1jOizg-0005zH-SV
 for grub-devel@gnu.org; Wed, 15 Apr 2020 10:26:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <f.suligoi@asem.it>) id 1jOiza-0004mb-DB
 for grub-devel@gnu.org; Wed, 15 Apr 2020 10:26:22 -0400
Received: from smtp.asem.it ([151.1.184.197]:62540)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <f.suligoi@asem.it>) id 1jOizY-0004ia-6C
 for grub-devel@gnu.org; Wed, 15 Apr 2020 10:26:18 -0400
Received: from webmail.asem.it by asem.it (smtp.asem.it)
 (SecurityGateway 6.5.2) with ESMTP id SG000201832.MSG 
 for <grub-devel@gnu.org>; Wed, 15 Apr 2020 16:26:11 +0200S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=s1024; d=asem.it;
 h=from:to:cc:subject:date:message-id:in-reply-to:content-type:
 mime-version; bh=Ct+DpOhOCwcm9FRqp3sYH86nmSRPveBDhqvBRJsin+M=;
 b=riHyHfOXf7vIO5H3mbv6gI1X0czEvNNYhM2rDip9Hw0MKPOXADUFoHuBBe/jlt
 SxwcyT0awQsozlGo02Xj+RXzaXNs+UUL4Yiu56X+GopSprkPrxLIDybRTbXyQ/
 S5KGwCvaM657SpwOdgKwJmp2euLM+CzRvYZAyMnSWesxm/E=
Received: from ASAS044.asem.intra (172.16.16.44) by ASAS044.asem.intra
 (172.16.16.44) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id 15.1.1261.35; Wed, 15
 Apr 2020 16:26:08 +0200
Received: from ASAS044.asem.intra ([::1]) by ASAS044.asem.intra ([::1]) with
 mapi id 15.01.1261.035; Wed, 15 Apr 2020 16:26:08 +0200
From: Flavio Suligoi <f.suligoi@asem.it>
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>, "The development of GNU
 GRUB" <grub-devel@gnu.org>
CC: Paul Menzel <pmenzel@molgen.mpg.de>
Subject: RE: [PATCH v2] version: add a module to get GRUB version
Thread-Topic: [PATCH v2] version: add a module to get GRUB version
Thread-Index: AQHWEx4NCbYXAntlmUSjyN5cGF6l3qh6DbAAgAAnvrA=
Date: Wed, 15 Apr 2020 14:26:08 +0000
Message-ID: <83d1153d30284d5181a998c70f48295d@asem.it>
References: <1586952276-27366-1-git-send-email-f.suligoi@asem.it>
 <20200415133528.wfgshauqxhprmqtc@csclub.uwaterloo.ca>
In-Reply-To: <20200415133528.wfgshauqxhprmqtc@csclub.uwaterloo.ca>
Accept-Language: it-IT, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [172.16.17.208]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-SGHeloLookup-Result: pass smtp.helo=webmail.asem.it (ip=172.16.16.44)
X-SGSPF-Result: none (smtp.asem.it)
X-SGOP-RefID: str=0001.0A090212.5E971981.0059, ss=1, re=0.000, recu=0.000,
 reip=0.000, cl=1, cld=1, fgs=0 (_st=1 _vt=0 _iwf=0)
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
 [fuzzy]
X-Received-From: 151.1.184.197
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
X-List-Received-Date: Wed, 15 Apr 2020 14:26:26 -0000

Hi Len,
=20
> On Wed, Apr 15, 2020 at 02:04:36PM +0200, Flavio Suligoi wrote:
> > Sometimes, writing a custom grub.cfg configuration file,
> > especially with embedded systems, it is indispensable
> > to know the version of the running GRUB.
> > This is essential for every automatic sw update procedure.
>=20
> You can't actually assume that the grub binary on the running system is
> the same version as the one currently booting the system.  It probably
> tends to be if the distribution takes care to auto upgrade it when a
> new grub is installed, but it doesn't always happen.
>=20
> Of course in the case of a distribution, it's package management would
> already have that information.

Our embedded distro doesn't have any package manager,
we update the whole rootfs.
We use swupdate and the storage has a redundant rootfs,
with rootfs-A and rootfs-B.

> I am not saying adding this is a bad idea, I just don't believe it does
> anything useful.  I just believe it is trying to solve a problem that
> doesn't actually exist.

We use swupdate to update both the rootfs and grub.

So, at every boot, the grub.cfg script, before running the kernel,
saves the grub version in an environment variable.

Then, after the boot, the update application, using the swupdate
command "fw_printenv", reads the version and then decides
about the grub updating.

For this reason, the "version" command is so essential
in our application.

Flavio


