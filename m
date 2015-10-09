Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZkZUZ-0004jb-7e
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2015 11:21:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49662)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <d.hatayama@jp.fujitsu.com>) id 1ZkUwk-0000fB-Qk
	for grub-devel@gnu.org; Fri, 09 Oct 2015 06:30:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <d.hatayama@jp.fujitsu.com>) id 1ZkUwg-0004Wt-Pi
	for grub-devel@gnu.org; Fri, 09 Oct 2015 06:30:42 -0400
Received: from mgwkm04.jp.fujitsu.com ([202.219.69.171]:62784)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <d.hatayama@jp.fujitsu.com>) id 1ZkUwg-0004WY-Bk
	for grub-devel@gnu.org; Fri, 09 Oct 2015 06:30:38 -0400
Received: from kw-mxauth.gw.nic.fujitsu.com (unknown [192.168.231.132]) by
	mgwkm04.jp.fujitsu.com with smtp
	id 0d4d_7f34_e4a976d8_1e63_4109_a91e_90be72f8e5c0;
	Fri, 09 Oct 2015 19:30:36 +0900
Received: from m3051.s.css.fujitsu.com (m3051.s.css.fujitsu.com
	[10.134.21.209])
	by kw-mxauth.gw.nic.fujitsu.com (Postfix) with ESMTP id DBCA3AC00F5
	for <grub-devel@gnu.org>; Fri,  9 Oct 2015 19:30:34 +0900 (JST)
Received: from localhost (WIN-36H9M1TN0Q4.g01.fujitsu.local [10.124.102.145])
	by m3051.s.css.fujitsu.com (Postfix) with ESMTP id A905310E;
	Fri,  9 Oct 2015 19:30:34 +0900 (JST)
X-SecurityPolicyCheck: OK by SHieldMailChecker v2.2.3
X-SHieldMailCheckerPolicyVersion: FJ-ISEC-20140219-2
Date: Fri, 09 Oct 2015 19:30:26 +0900 (JST)
Message-Id: <20151009.193026.69121662.d.hatayama@jp.fujitsu.com>
To: arvidjaar@gmail.com
Subject: Re: [PATCH] efinet: disable MNP background polling
From: HATAYAMA Daisuke <d.hatayama@jp.fujitsu.com>
In-Reply-To: <560D7008.1050004@gmail.com>
References: <20151001.182655.371384337.d.hatayama@jp.fujitsu.com>
	<560D7008.1050004@gmail.com>
X-Mailer: Mew version 6.5 on Emacs 24.5 / Mule 6.0 (HANACHIRUSATO)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=koi8-r
Content-Transfer-Encoding: quoted-printable
X-TM-AS-MML: disable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 202.219.69.171
Cc: grub-devel@gnu.org, glin@suse.com, lersek@redhat.com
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
X-List-Received-Date: Fri, 09 Oct 2015 10:30:43 -0000

From: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH] efinet: disable MNP background polling
Date: Thu, 1 Oct 2015 20:40:24 +0300

> 01.10.2015 12:26, HATAYAMA Daisuke =D0=C9=DB=C5=D4:
>>
>> Actually, PXE boot fails on Fujitsu PRIMEQUEST 2000 series now.
>>
>=20
> Could you give more details what fails here? GRUB is not loaded or
> GRUB fails to load its files or image chainloaded by GRUB fails?
>

Behaviour changes according to firmware versions. For some version,
grub succeeds, but for another version, grub fails. In failure cases,
grub always hangs in UEFI side during OpenProtocol with
BY_EXCLUSIVE. I don't know how it hangs in UEFI side; I'm now waiting
for responce from firmware people.

On the other hand, in distribution version of grub2, I see network
failrue dropping into grub command prompt. I confirmed that the
network failure is fixed by receive filter patch.

--
Thanks.
HATAYAMA, Daisuke


