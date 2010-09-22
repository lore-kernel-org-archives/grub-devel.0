Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OyWNh-0002eS-A4
	for mharc-grub-devel@gnu.org; Wed, 22 Sep 2010 16:57:33 -0400
Received: from [140.186.70.92] (port=60120 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OyWNe-0002eM-B4
	for grub-devel@gnu.org; Wed, 22 Sep 2010 16:57:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1OyWNd-00047w-9W
	for grub-devel@gnu.org; Wed, 22 Sep 2010 16:57:30 -0400
Received: from mail-gx0-f169.google.com ([209.85.161.169]:38966)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1OyWNd-00047p-7D
	for grub-devel@gnu.org; Wed, 22 Sep 2010 16:57:29 -0400
Received: by gxk24 with SMTP id 24so509762gxk.0
	for <grub-devel@gnu.org>; Wed, 22 Sep 2010 13:57:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=JRkacaxUX7nOvaNeEi1cIOBS80VWTUFSu07OqLPGPng=;
	b=k0L+rXlxjW20egv4ew4lI2b4zWSPDCn46N6ujuxDrwvif4Zeg/D0cGcnviKRdQk9zL
	mCDOGqLWiF7nZIz/v+sAqDnddKf7oN4MCveL338ktf/Mj4QIjfZ50R6QXaPMswc9KFHD
	toCFqmtrNwbN+R+1LFNlukecH0si+wAkpllHg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ni61xWou6P1JuPmSaCE3PfTV0Pjwv8a99O3Kc/mSsr9WBrWHtx/xbK1I7CFQTfVkRu
	lOftNf/Ucrcq0Pf7DEELOGj/Eeuj53zZmysCHwGoH3IEl95VQb3rrigme//ySV5o5gls
	g5ae5/U31bGE/eyv7M60jwkOX2Bc/vyquYQy4=
MIME-Version: 1.0
Received: by 10.220.30.139 with SMTP id u11mr396919vcc.217.1285189047461; Wed,
	22 Sep 2010 13:57:27 -0700 (PDT)
Received: by 10.220.74.204 with HTTP; Wed, 22 Sep 2010 13:57:27 -0700 (PDT)
In-Reply-To: <4C9A4457.4040800@gmail.com>
References: <1285054276.10425.39.camel@hp.my.own.domain>
	<20100921145445.GQ8579@caffeine.csclub.uwaterloo.ca>
	<4C9A2C8A.5070904@cfl.rr.com>
	<20100922164428.GW8579@caffeine.csclub.uwaterloo.ca>
	<4C9A3821.1060306@gmail.com>
	<20100922174422.GX8579@caffeine.csclub.uwaterloo.ca>
	<4C9A4457.4040800@gmail.com>
Date: Thu, 23 Sep 2010 06:27:27 +0930
Message-ID: <AANLkTikskgCVafeDM970xbE8nWL=va7chOUo76L23vxp@mail.gmail.com>
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Improperly nested partitions, help needed!
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 22 Sep 2010 20:57:32 -0000

Hi,

2010/9/23 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 09/22/2010 07:44 PM, Lennart Sorensen wrote:
>> On Wed, Sep 22, 2010 at 07:08:49PM +0200, Gr=C3=A9goire Sutre wrote:
>>> On 09/22/2010 18:44, Lennart Sorensen wrote:
>>>
>>>> After all msdos partitions tables may only exist in MBR and extended
>>>> partitions
>>>>
>>> According to which standard?
>>>
>> Well, I think DOS and common practice.
>>
>> Can you think of any OS that supports any other cases?
>>
>>
> Minix.

Lennart Sorensen is entirely correct. If both Minix and GRUB are
broken, then both Minix and GRUB should be fixed...


Cheers,

Brendan

