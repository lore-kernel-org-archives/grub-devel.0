Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S1AaH-0000JT-SH
	for mharc-grub-devel@gnu.org; Sat, 25 Feb 2012 00:54:17 -0500
Received: from eggs.gnu.org ([208.118.235.92]:46414)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S1Aa9-0000JE-BB
	for grub-devel@gnu.org; Sat, 25 Feb 2012 00:54:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S1Aa2-0001Xt-93
	for grub-devel@gnu.org; Sat, 25 Feb 2012 00:54:09 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:55971)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1S1Aa2-0001Xi-3T
	for grub-devel@gnu.org; Sat, 25 Feb 2012 00:54:02 -0500
Received: from mail-pz0-f41.google.com (mail-pz0-f41.google.com
	[209.85.210.41])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id DFAC31B4004
	for <grub-devel@gnu.org>; Sat, 25 Feb 2012 05:53:59 +0000 (UTC)
Received: by dadv6 with SMTP id v6so3391724dad.0
	for <grub-devel@gnu.org>; Fri, 24 Feb 2012 21:53:58 -0800 (PST)
Received-SPF: pass (google.com: domain of floppym@gentoo.org designates
	10.68.203.71 as permitted sender) client-ip=10.68.203.71; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of floppym@gentoo.org
	designates 10.68.203.71 as permitted sender)
	smtp.mail=floppym@gentoo.org
Received: from mr.google.com ([10.68.203.71])
	by 10.68.203.71 with SMTP id ko7mr15943568pbc.76.1330149238484
	(num_hops = 1); Fri, 24 Feb 2012 21:53:58 -0800 (PST)
MIME-Version: 1.0
Received: by 10.68.203.71 with SMTP id ko7mr13156264pbc.76.1330149238473; Fri,
	24 Feb 2012 21:53:58 -0800 (PST)
Received: by 10.68.46.135 with HTTP; Fri, 24 Feb 2012 21:53:58 -0800 (PST)
In-Reply-To: <4F43D032.6020103@gmail.com>
References: <CAMPnHXxYkjvTmRnuT7AdzCOT-Urh5jEfz98F92OE_BnK05pAyA@mail.gmail.com>
	<4F42DDF4.5080204@gmail.com>
	<CAMPnHXzD2fuYDcOAo3ahFFkOXQcBaigLxcjm9fU3LK0sR=KSgQ@mail.gmail.com>
	<4F43D032.6020103@gmail.com>
Date: Sat, 25 Feb 2012 00:53:58 -0500
Message-ID: <CAJ0EP43iEWKxq3m45i3m+_2ZRz49kafvsi+QT+uvbds-g4YxSQ@mail.gmail.com>
Subject: Re: Fix for pkgdatadir grub-mkconfig_lib in all util scripts and
	grub.d scripts
From: Mike Gilbert <floppym@gentoo.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 140.211.166.183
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
X-List-Received-Date: Sat, 25 Feb 2012 05:54:16 -0000

2012/2/21 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 21.02.2012 17:36, Keshav P R wrote:
>>
>> 2012/2/21 Gr=C3=A9goire Sutre<gregoire.sutre@gmail.com>:
>>>
>>> On 02/20/2012 06:47 PM, Keshav P R wrote:
>>>>
>>>> Hi,
>>>> =C2=A0 =C2=A0 Attached patch fixes runtime error due to sed transform =
used in
>>>> pkgdatadir
>>>
>>>
>>> Maybe we should apply the sed transform to grub-mkconfig_lib's
>>> installation directory, i.e., install grub-mkconfig_lib alongside
>>> unicode.pf2 and friends?
>>
>> That might make it difficult for third party scripts in /etc/grub.d
>> (like os-prober or memtest) to source grub-mkconfig_lib since they do
>> not know about the sed transform.
>
> This is not an argument. Ad absurdum you could say the same about any bin=
ary
> or script name , yet their names are transformed

Can we get a fix applied for this please, either way? The scripts are
currently broken if the --program-transform-name flag is used.

