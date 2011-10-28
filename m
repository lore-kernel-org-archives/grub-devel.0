Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RJlsD-0002vn-Cn
	for mharc-grub-devel@gnu.org; Fri, 28 Oct 2011 08:49:25 -0400
Received: from eggs.gnu.org ([140.186.70.92]:34573)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bremby@seznam.cz>) id 1RJlsA-0002py-PY
	for grub-devel@gnu.org; Fri, 28 Oct 2011 08:49:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Bremby@seznam.cz>) id 1RJls9-0002YK-TY
	for grub-devel@gnu.org; Fri, 28 Oct 2011 08:49:22 -0400
Received: from mxl1.seznam.cz ([77.75.72.44]:34137)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bremby@seznam.cz>) id 1RJls9-0002Xc-Hz
	for grub-devel@gnu.org; Fri, 28 Oct 2011 08:49:21 -0400
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=seznam.cz;
	h=To:Date:From:Received:Subject:Mime-Version:Message-Id:Content-Transfer-Encoding:Content-Type:X-Country:X-Abuse:X-Seznam-User:X-Virus-Info:X-Seznam-SPF:X-Seznam-DomainKeys;
	b=gRTLCPmVCPFeG+fJTkz5hujrwNtttWSuflH8oeraaQTsxfuNVfqD09CwMMPJnifis
	xRnpMx/2TF9KwKrEyoO4YqVhlFaBErm85hiob1pF6qA/bIY7OGh1oBCzX2OmMNy69yM
	m7LaGK35zxpDNsM/FuEIbpxwY3lSfvX9e4dho3s=
To: grub-devel@gnu.org
Date: Fri, 28 Oct 2011 14:47:39 +0200 (CEST)
From: =?iso-8859-2?Q?Dominik=20T=E1borsk=FD?= <Bremby@seznam.cz>
Received: from u-pl18.ms.mff.cuni.cz (u-pl18.ms.mff.cuni.cz
	[195.113.21.148])	by email.seznam.cz (Email.Seznam.cz) with
	HTTP	for Bremby@seznam.cz; Wed, 26 Oct 2011 19:05:19 +0200 (CEST)
Subject: =?us-ascii?Q?porting=20info?=
Mime-Version: 1.0
Message-Id: <15425.439.683-28710-676871465-1319806058@seznam.cz>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;	charset="us-ascii"
X-Country: CZ
X-Abuse: abuse@seznam.cz
X-Seznam-User: Bremby@seznam.cz
X-Virus-Info: clean
X-Seznam-SPF: neutral
X-Seznam-DomainKeys: neutral
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 77.75.72.44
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
X-List-Received-Date: Fri, 28 Oct 2011 12:49:23 -0000

Hi,

I am considering porting Grub2 to HelenOS system, which does not prefer any standard API and instead has its own.

On the IRC channel a guy told me I need to port just grub-probe and grub-setup (please correct me if wrong). I am looking for some information, overview or something that would help me understand how things work inside GRUB2.

Primarily I'd like to know what should be ported (files and stuff) and a bit of guidance (like "don't try to fix that [...]").

Any help would be much appreciated.

Thanks in advance

Dominik

