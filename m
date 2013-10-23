Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VYtoS-00057v-Aw
	for mharc-grub-devel@gnu.org; Wed, 23 Oct 2013 04:29:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40598)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1VYtoK-00057L-9t
	for grub-devel@gnu.org; Wed, 23 Oct 2013 04:29:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1VYtoE-0007Ep-Ah
	for grub-devel@gnu.org; Wed, 23 Oct 2013 04:29:00 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:17463)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1VYtoE-0007EZ-3Z
	for grub-devel@gnu.org; Wed, 23 Oct 2013 04:28:54 -0400
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by userp1040.oracle.com (Sentrion-MTA-4.3.1/Sentrion-MTA-4.3.1) with
	ESMTP id r9N8SjB8010590
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Wed, 23 Oct 2013 08:28:46 GMT
Received: from aserz7022.oracle.com (aserz7022.oracle.com [141.146.126.231])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	r9N8ShT7000012
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Wed, 23 Oct 2013 08:28:44 GMT
Received: from abhmt117.oracle.com (abhmt117.oracle.com [141.146.116.69])
	by aserz7022.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	r9N8ShV1024602; Wed, 23 Oct 2013 08:28:43 GMT
Received: from [192.168.2.7] (/24.5.177.108)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 23 Oct 2013 01:28:43 -0700
References: <20131021125756.GA3626@debian70-amd64.local.net-space.pl>
	<526599A8.9090501@gmail.com> <52663D54.2020800@gmail.com>
	<20131023070528.GQ3626@debian70-amd64.local.net-space.pl>
Mime-Version: 1.0 (1.0)
In-Reply-To: <20131023070528.GQ3626@debian70-amd64.local.net-space.pl>
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable
Message-Id: <830D780E-6D6A-4398-B736-7E1D87C40EF7@oracle.com>
X-Mailer: iPad Mail (11B511)
From: Seth Goldberg <seth.goldberg@oracle.com>
Subject: Re: EFI and multiboot2 devlopment work for Xen
Date: Wed, 23 Oct 2013 01:28:40 -0700
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	"keir@xen.org" <keir@xen.org>,
	"david.woodhouse@intel.com" <david.woodhouse@intel.com>,
	"stefano.stabellini@eu.citrix.com" <stefano.stabellini@eu.citrix.com>,
	=?utf-8?Q?Vladimir_'=CF=86-coder/phcoder'_Serbinenko?= <phcoder@gmail.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>,
	"jbeulich@suse.com" <jbeulich@suse.com>,
	"ross.philipson@citrix.com" <ross.philipson@citrix.com>,
	"boris.ostrovsky@oracle.com" <boris.ostrovsky@oracle.com>,
	"richard.l.maliszewski@intel.com" <richard.l.maliszewski@intel.com>,
	"ian.campbell@citrix.com" <ian.campbell@citrix.com>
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
X-List-Received-Date: Wed, 23 Oct 2013 08:29:06 -0000


> On Oct 23, 2013, at 12:05 AM, Daniel Kiper <daniel.kiper@oracle.com> wrote=
:
>=20
>> On Tue, Oct 22, 2013 at 10:54:44AM +0200, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
>>> On 21.10.2013 23:16, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>>> Mail is big, I think I got your essential points but I didn't read it wh=
ole.
>>>> On 21.10.2013 14:57, Daniel Kiper wrote:
>>>> Hi,
>>>>=20
>>>> During work on multiboot2 protocol support for Xen it was discovered
>>>> that memory map passed via relevant tag could not represent wide range
>>>> of memory types available on EFI platforms. Additionally, GRUB2
>>>> implementation calls ExitBootServices() on them just before jumping
>>>> into loaded image. In this situation loaded system could not clearly
>>>> identify reserved memory regions, EFI runtime services regions and othe=
rs.
>>> Will a multiboot2 tag with whole EFI memory map solve your problem?
>> I added such a tag in documentation and wrote a patch for it (attached).
>=20
> Thanks. Could you send me a pointer to current multiboot2 protocol docs?
>=20
>> Awaiting for someone to test it to commit
>=20
> On first sight it looks quite nice. However, as I know Solaris guys
> prepared similar solution. I am not sure it was discussed with GRUB2
> guys. However, I think that it is worth coordinating both works and
> do not break existing solution if it is possible.
>=20
> I will try to get more details about Solaris implementation.

  It's compatible.  Vladimir based this change on the changes we made; we ju=
st need to test to verify.

  --S


>=20
> Daniel
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

