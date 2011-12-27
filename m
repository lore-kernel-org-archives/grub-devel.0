Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RfdjA-0006qe-DU
	for mharc-grub-devel@gnu.org; Tue, 27 Dec 2011 15:34:28 -0500
Received: from eggs.gnu.org ([140.186.70.92]:57781)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Rfdj7-0006qD-Hs
	for grub-devel@gnu.org; Tue, 27 Dec 2011 15:34:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Rfdj6-0003uu-HH
	for grub-devel@gnu.org; Tue, 27 Dec 2011 15:34:25 -0500
Received: from rcsinet15.oracle.com ([148.87.113.117]:29304)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Rfdj6-0003uk-Bo
	for grub-devel@gnu.org; Tue, 27 Dec 2011 15:34:24 -0500
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by rcsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	pBRKYKCB016928
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 27 Dec 2011 20:34:21 GMT
Received: from acsmt357.oracle.com (acsmt357.oracle.com [141.146.40.157])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	pBRKYJDl027798
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 27 Dec 2011 20:34:20 GMT
Received: from abhmt106.oracle.com (abhmt106.oracle.com [141.146.116.58])
	by acsmt357.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	pBRKYJ51011251
	for <grub-devel@gnu.org>; Tue, 27 Dec 2011 14:34:19 -0600
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 27 Dec 2011 12:34:19 -0800
Date: Tue, 27 Dec 2011 12:33:27 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: conf/Makefile.common fails with automake 1.11.2 in autogen.sh step
In-Reply-To: <CAMPnHXzqsB9CNXwzE89iW+5h=Khz+Fk7ML+=suRTdQHi9TrEbQ@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1112271233150.717@oretfbsg>
References: <CAMPnHXzqsB9CNXwzE89iW+5h=Khz+Fk7ML+=suRTdQHi9TrEbQ@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090207.4EFA2BCD.005F,ss=1,re=0.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 148.87.113.117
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
X-List-Received-Date: Tue, 27 Dec 2011 20:34:26 -0000

Hi,

  Will this continue to work with older automake as well?

  --S

Quoting Keshav P R, who wrote the following on Wed, 28 Dec 2011:

> Hi,
>    grub2-bzr r3732 fails to compile in Archlinux x86_64 with automake
> 1.11.2 due to upstream change
> http://git.savannah.gnu.org/cgit/automake.git/commit/?h=maint&id=9ca632642b006ac6b0fc4ce0ae5b34023faa8cbf.
>
> Due to this change pkglib_{DATA,SCRIPTS} is invalid. It needs to be
> pkgdata_{DATA_SCRIPTS} due to which grub2 modules are not longer installed
> at /usr/lib/grub but at /usr/share/grub. I added --datadir=/usr/lib and
> --datarootdir=/usr/share to ./configure to workaround this problem, but
> this is a dirty hack.
>
> Since this seems to be a well discussed change among automake devs, I don't
> think they might revert back. Therefore grub2 need to use a valid prerix
> for DATA and SCRIPTS. I have attached the patch I have used (in combination
> with --datadir configure option). Please fix this. Thanks in advance.
>
> Regards.
>
> Keshav
>

