Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZsWEp-0003zb-SB
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2015 09:30:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55124)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <andrezda10@yandex.com>) id 1ZsV1A-0001cO-Bn
	for grub-devel@gnu.org; Sat, 31 Oct 2015 08:12:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <andrezda10@yandex.com>) id 1ZsV17-0006zf-7b
	for grub-devel@gnu.org; Sat, 31 Oct 2015 08:12:20 -0400
Received: from forward18m.cmail.yandex.net ([5.255.216.149]:35728)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <andrezda10@yandex.com>)
	id 1ZsV16-0006zR-TB; Sat, 31 Oct 2015 08:12:17 -0400
Received: from web5m.yandex.ru (web5m.yandex.ru [IPv6:2a02:6b8:0:2519::205])
	by forward18m.cmail.yandex.net (Yandex) with ESMTP id 6A94A21356;
	Sat, 31 Oct 2015 15:12:13 +0300 (MSK)
Received: from 127.0.0.1 (localhost [127.0.0.1])
	by web5m.yandex.ru (Yandex) with ESMTP id 1FC582C607CC;
	Sat, 31 Oct 2015 15:12:12 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.com; s=mail;
	t=1446293532; bh=WfM7YaQaydk33PTPwlzobd6UNavHY/RDxRVxgmkXwMg=;
	h=From:To:Subject:Date;
	b=PowcGVgjOCqs4u6N+6+xfHcjkCZx+RC+haCqs/zpQMYm0kHT7qV84kFYFiuQCR3AZ
	pOF47cQC3eT7Pmz4O9I9EqgJNvvaA7CEfofjtNhX75TaG5/3fN3d4oPR3A+ucWz5ga
	ie6C8PbddtJ4z+P4NG+kZAeX0Vk5beThJLMzAgHM=
Received: by web5m.yandex.ru with HTTP;
	Sat, 31 Oct 2015 15:12:10 +0300
From: =?utf-8?B?QW5kcsOpIFouIEQuIEEu?= <andrezda10@yandex.com>
To: savannah-users@gnu.org, git@vger.kernel.org,
	The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [Savannah-users] Anonymous commit (empty Author and Committer)
MIME-Version: 1.0
Message-Id: <863961446293530@web5m.yandex.ru>
X-Mailer: Yamail [ http://yandex.ru ] 5.0
Date: Sat, 31 Oct 2015 10:12:10 -0200
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 5.255.216.149
X-Mailman-Approved-At: Sat, 31 Oct 2015 09:30:29 -0400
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
X-List-Received-Date: Sat, 31 Oct 2015 12:12:21 -0000

> 30.10.2015 23:59, Lennart Sorensen =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>> On Fri, Oct 30, 2015 at 09:19:19PM +0100, Vladimir '=CF=86-coder/phcod=
er' Serbinenko wrote:
>>
>>> On 30.10.2015 21:09, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote=
:
>>>
>>>> On 30.10.2015 21:06, Vladimir '=CF=86-coder/phcoder' Serbinenko wrot=
e:
>>>>
>>>>> On 30.10.2015 15:26, Andrei Borzenkov wrote:
>>>>>
>>>>>> See
>>>>>> http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D206676601eb=
853fc319df14cd3398fbdfde665ac
>>>>>>
>>>>>> I was not even aware that this is possible. Is there anything on s=
erver
>>>>>> side that can prevent it?
>>>>>>
>>>>>> Would be good if commit were amended and force pushed to fix it.
>>>>>
>>>>> It is a bug in SGit. I'll investigate how it happened
>>>
>>> I don't have non-fast-forward rights. Does someone from savannah-user=
s
>>> have them? Could he just delete this commit?
>>
>> If you do that, then anyone that already did a pull after it went in
>> will have a broken tree. Rather annoying.
>=20
> If we decide to fix this commit it is better done now, while it is the
> last one. It is annoying but do you have suggestion how it can be done
> differently?

+1 to undo it now

Indeed. The faster it is fixed smaller the number of potential unintentio=
nal repeats for it, if any.


