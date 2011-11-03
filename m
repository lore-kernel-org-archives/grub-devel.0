Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RM2d0-0008Jp-Rs
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2011 15:07:06 -0400
Received: from eggs.gnu.org ([140.186.70.92]:36787)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <demetrioussharpe@netscape.net>) id 1RM2cy-0008Ji-11
	for grub-devel@gnu.org; Thu, 03 Nov 2011 15:07:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <demetrioussharpe@netscape.net>) id 1RM2cw-0003YD-Uu
	for grub-devel@gnu.org; Thu, 03 Nov 2011 15:07:03 -0400
Received: from imr-db03.mx.aol.com ([205.188.91.97]:40141)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <demetrioussharpe@netscape.net>) id 1RM2cw-0003Vk-SR
	for grub-devel@gnu.org; Thu, 03 Nov 2011 15:07:02 -0400
Received: from mtaout-mb06.r1000.mx.aol.com (mtaout-mb06.r1000.mx.aol.com
	[172.29.41.70])
	by imr-db03.mx.aol.com (8.14.1/8.14.1) with ESMTP id pA3J6k51018698;
	Thu, 3 Nov 2011 15:06:46 -0400
Received: from [127.0.0.1] (cpe-24-242-51-135.hot.res.rr.com [24.242.51.135])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mtaout-mb06.r1000.mx.aol.com (MUA/Third Party Client Interface) with
	ESMTPSA id 88371E0000A6; Thu,  3 Nov 2011 15:06:45 -0400 (EDT)
Message-ID: <4EB2E63A.4030106@netscape.net>
Date: Thu, 03 Nov 2011 14:06:34 -0500
From: Dee Sharpe <demetrioussharpe@netscape.net>
User-Agent: Mozilla/5.0 (Windows NT 6.1;
	rv:7.0.1) Gecko/20110929 Thunderbird/7.0.1
MIME-Version: 1.0
To: grub-devel@gnu.org, =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNl?=
	=?UTF-8?B?cmJpbmVua28=?= <phcoder@gmail.com>
Subject: Re: AFS and BFS removed. Unacceptable license.
References: <4EABC96A.70904@gmail.com>
	<E653F58A-12EE-411D-96D8-B6F033508D5C@netscape.net>
	<4EAC1DCA.4040809@gmail.com>
In-Reply-To: <4EAC1DCA.4040809@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
x-aol-global-disposition: G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mx.aol.com;
	s=20110426; t=1320347206;
	bh=A6n+bTVPmONCaGUnZN5AFvFu3ZZNLIFkWqG1PtPVrOQ=;
	h=From:To:Subject:Message-ID:Date:MIME-Version:Content-Type;
	b=IRCZOnyx8/k0+aU8y/sBPPjA6VbDnv8JdtQubpd7zWamqw3DYfmigMyA9Yi0JJu7x
	37Sbli9oEfW53R3KmDAewprd7bA/NDunnzfZJFaD/TcG/+vPmKE92tC05GDInvTOZK
	zL9maDxKwgD4IEr08xbibwici9svoWA6xtAEYXeY=
X-AOL-SCOLL-SCORE: 0:2:422229888:93952408  
X-AOL-SCOLL-URL_COUNT: 0  
x-aol-sid: 3039ac1d29464eb2e645117e
X-AOL-IP: 24.242.51.135
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by imr-db03.mx.aol.com id
	pA3J6k51018698
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 205.188.91.97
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
X-List-Received-Date: Thu, 03 Nov 2011 19:07:04 -0000

On 10/29/2011 10:37 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 29.10.2011 17:22, Dee Sharpe wrote:
>> Ok, so I'd assume that the AFS driver needs to be rewritten. Is it abs=
olutely mandatory that copyright be assigned to the FSF?
>>
> They need to be rewritten. Assignment can be discussed. I've already
> done a part of BFS (using "practical file system design" book as a
> reference) and since AFS is similar it can use same file with some
> defines. So it should
> Actually if you want to help what I need the most is the way of mkfs an=
d
> write to AFS (or as a variant something which already generates AFS wit=
h
> files on it like xorriso can do for iso9660) for automated testing purp=
oses.
> It has to run on my testing system (Debian GNU/Linux)
Ok, I will see what I can find. I'm sure that this stuff is in the repo,=20
it's just a matter of me finding where it's located.


--=20

Dee Sharpe

The difference between what IS done
&  what COULD be done is relational to
what you ARE doing&  what you COULD be doing!


