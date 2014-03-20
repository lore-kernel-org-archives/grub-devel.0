Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WQbbH-0002LO-4s
	for mharc-grub-devel@gnu.org; Thu, 20 Mar 2014 07:57:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36721)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1WQbb6-0002GX-BP
	for grub-devel@gnu.org; Thu, 20 Mar 2014 07:57:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1WQbax-0004U6-Ox
	for grub-devel@gnu.org; Thu, 20 Mar 2014 07:57:20 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:37675)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1WQbax-0004Tx-Io
	for grub-devel@gnu.org; Thu, 20 Mar 2014 07:57:11 -0400
Received: from ucsinet21.oracle.com (ucsinet21.oracle.com [156.151.31.93])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id s2KBuWcP019814
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Thu, 20 Mar 2014 11:56:33 GMT
Received: from aserz7022.oracle.com (aserz7022.oracle.com [141.146.126.231])
	by ucsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	s2KBuU10020003
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Thu, 20 Mar 2014 11:56:31 GMT
Received: from abhmp0003.oracle.com (abhmp0003.oracle.com [141.146.116.9])
	by aserz7022.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	s2KBuUQR023339; Thu, 20 Mar 2014 11:56:30 GMT
Received: from olila.local.net-space.pl (/89.174.63.77)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 20 Mar 2014 04:56:30 -0700
Date: Thu, 20 Mar 2014 12:56:24 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: "Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko"
	<phcoder@gmail.com>
Subject: Re: EFI + GRUB2 + Xen - Boot Services issues
Message-ID: <20140320115624.GK3454@olila.local.net-space.pl>
References: <20140306192925.GD31874@olila.local.net-space.pl>
	<20140319094259.GE3454@olila.local.net-space.pl>
	<53299483.2040505@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <53299483.2040505@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: ucsinet21.oracle.com [156.151.31.93]
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by aserp1040.oracle.com id
	s2KBuWcP019814
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
Cc: grub-devel@gnu.org, keir@xen.org, ian.campbell@citrix.com,
	stefano.stabellini@eu.citrix.com, xen-devel@lists.xen.org,
	jbeulich@suse.com, ross.philipson@citrix.com,
	richard.l.maliszewski@intel.com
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
X-List-Received-Date: Thu, 20 Mar 2014 11:57:29 -0000

Hi,

On Wed, Mar 19, 2014 at 08:58:43PM +0800, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 19.03.2014 17:42, Daniel Kiper wrote:

[...]

> > Is there anybody out there?
> >
> Sorry, I was travelling. I've seen your mail, just didn't respond to it

No problem.

> yet. In nutshell, I think that even in current form it's still useful t=
o
> allow payloads to follow 32-bit path as long as they wish to keep it an=
d
> still use BS if they need to. I'll fix clobbering problem. As for long
> mode entry, it's separate issue, I'm thinking about. There are couple o=
f
> problems including where to place the paging tables.

Great... I could wait a bit because I am working on EFI and Xen Linux
Kernel patches right now. Drop me a line if you need my help.

Daniel

