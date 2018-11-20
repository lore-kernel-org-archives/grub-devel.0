Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gP4dq-0002bL-Ae
	for mharc-grub-devel@gnu.org; Tue, 20 Nov 2018 06:56:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39462)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1gP4dn-0002Wk-MX
	for grub-devel@gnu.org; Tue, 20 Nov 2018 06:56:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1gP4dk-0001ER-HN
	for grub-devel@gnu.org; Tue, 20 Nov 2018 06:56:27 -0500
Received: from usa-sjc-mx-foss1.foss.arm.com ([217.140.101.70]:55126
	helo=foss.arm.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.grall@arm.com>) id 1gP4dj-0001DW-J9
	for grub-devel@gnu.org; Tue, 20 Nov 2018 06:56:23 -0500
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.72.51.249])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 009D180D;
	Tue, 20 Nov 2018 03:56:22 -0800 (PST)
Received: from [10.1.196.50] (e108454-lin.cambridge.arm.com [10.1.196.50])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 136FF3F575;
	Tue, 20 Nov 2018 03:56:20 -0800 (PST)
Subject: =?UTF-8?Q?Re=3a_arm64/xen=3a_Fix_implicit_declaration_of_function_?=
	=?UTF-8?B?4oCYZ3J1Yl9maWxlX2ZpbHRlcl9kaXNhYmxlX2NvbXByZXNzaW9u?=
To: Lee Jones <lee.jones@linaro.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, Fu Wei Fu <fu.wei@linaro.org>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	The development of GNU GRUB <grub-devel@gnu.org>
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
	<CADyBb7uFY5dmc8buKtR9P530FxcNkAREB6RsouPRD5TYxz8TCg@mail.gmail.com>
	<20181116140737.wuox7v63y6lt2ymt@tomti.i.net-space.pl>
	<20181120104656.GN3513@dell>
	<d5cfe1c1-c333-2a14-3201-fda0a41399da@arm.com>
	<20181120112241.GQ3513@dell>
From: Julien Grall <julien.grall@arm.com>
Message-ID: <1956f6fa-a0e1-0e6b-24b2-e3f040a2ee67@arm.com>
Date: Tue, 20 Nov 2018 11:56:19 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.2.1
MIME-Version: 1.0
In-Reply-To: <20181120112241.GQ3513@dell>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 217.140.101.70
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 20 Nov 2018 11:56:28 -0000

Hi,

On 20/11/2018 11:22, Lee Jones wrote:
> On Tue, 20 Nov 2018, Julien Grall wrote:
>> On 20/11/2018 10:46, Lee Jones wrote:
>>> From: Lee Jones <lee.jones@linaro.org>
>>>
>>> arm64/xen: Fix implicit declaration of function =E2=80=98grub_file_fi=
lter_disable_compression
>>
>> This patch seems to drop support for --nounzip. Can you explain why?
>=20
> It only seemed to serve the invocation of grub_file_filter_disable_comp=
ression()
> which was removed in this patch.

But --nounzip will not work as expected after this patch. Looking at GRUB=
, it=20
seems the call to that function was replaced by passing=20
GRUB_FILE_TYPE_NO_DECOMPRESSION to grub_file_open.

Is there any reason to not use it for Arm?

Cheers,

>  On closer inspection, I do see that
> argv/argc still needs to be shifted though.  I will fix that.
>=20
>> Note that the option added on Arm64 to keep the compatibility with x86
>> multiboot loading.
>=20

--=20
Julien Grall

