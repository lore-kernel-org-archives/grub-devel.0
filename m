Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SNN9v-0006be-PY
	for mharc-grub-devel@gnu.org; Thu, 26 Apr 2012 07:46:51 -0400
Received: from eggs.gnu.org ([208.118.235.92]:37067)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SNN9k-0006a9-Sh
	for grub-devel@gnu.org; Thu, 26 Apr 2012 07:46:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SNN9j-0004NC-2A
	for grub-devel@gnu.org; Thu, 26 Apr 2012 07:46:40 -0400
Received: from mail-qc0-f169.google.com ([209.85.216.169]:36610)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SNN9i-0004N3-RU
	for grub-devel@gnu.org; Thu, 26 Apr 2012 07:46:38 -0400
Received: by qcsd16 with SMTP id d16so725858qcs.0
	for <grub-devel@gnu.org>; Thu, 26 Apr 2012 04:46:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=LBPa691tHMu6tpud6qhdy6/u+Xf3oeICSGHwAgrtbqk=;
	b=Ry2o8qqwjzp3SwVVqpu/VDf6+x3y6fKUt7APeDy+C5tXLg5Uu9A/4RiVajGbTxDpIa
	rcjXaIcliIqZw/q0kMi7Uf7S1KN0SxH5rFnIDuZ8BXH5buzVJp6J83e2mSVtTgYyq3TG
	MIstLH5OPKqAz+SJkq7Dbf7Y0vleaL9VlbvoIFdb37IUZRHam3HqODiUJV53Wfu8VxWu
	HSm9jusyT4BnliBLZ0WmtXtupmXuKtcfBgWNaCnmfntir8KK8P6RQLC9cJ4YEGSaQXmd
	qrJ92AOLEM4Xd4NaYHbidhwcbHbv2iG4DVAnkX7FAYL605LjxVDfVDuRpsiH/So91VgS
	74MQ==
MIME-Version: 1.0
Received: by 10.224.178.68 with SMTP id bl4mr2265904qab.91.1335440797051; Thu,
	26 Apr 2012 04:46:37 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Thu, 26 Apr 2012 04:46:36 -0700 (PDT)
In-Reply-To: <DFF7533A-132F-401D-B888-89EEDC8D55EA@oracle.com>
References: <CAHonLzhmt8U_H0vk3UPg-5pmsE3TdNQMi1OdaRg+0Qe53gUY7g@mail.gmail.com>
	<CAF-6-Q38QHQ-mZOdcxM1cYo1y9NmoN4hzy1yiODBv-DidmecSw@mail.gmail.com>
	<040FDB2A-4241-48C8-BCE3-D39A1786AE78@oracle.com>
	<CAF-6-Q24uJk2NzDgBuYg+1EuHMroiXxRoWXFTJT=TjMX6ejqtA@mail.gmail.com>
	<4F986102.8070106@gmail.com>
	<CAF-6-Q3zsWawEn_zs0NiGK6BzQYn6q+OPyVFYcRZam2V9MVeGw@mail.gmail.com>
	<BB30CFAB-F476-4C1A-A0B0-1CBDAEE1318A@oracle.com>
	<CAF-6-Q149gKdWBDw5dfMCuUVoQUFLcDQ37b_E667gVuef6Uw-Q@mail.gmail.com>
	<DFF7533A-132F-401D-B888-89EEDC8D55EA@oracle.com>
Date: Thu, 26 Apr 2012 19:46:36 +0800
Message-ID: <CAF-6-Q2TOoL+L-KCLBTFNFeLPYByegio-Ty5jqy95Uv214HZaQ@mail.gmail.com>
Subject: Re: RFC: UEFI/PXE and emulating grub-legacy-uefi-hacked behaviour
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.169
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
X-List-Received-Date: Thu, 26 Apr 2012 11:46:50 -0000

On Thu, Apr 26, 2012 at 12:59 PM, Seth Goldberg
<seth.goldberg@oracle.com> wrote:
>
>
> On Apr 25, 2012, at 11:22 PM, Bean <bean123ch@gmail.com> wrote:
>
>> On Thu, Apr 26, 2012 at 12:10 PM, Seth Goldberg
>> <seth.goldberg@oracle.com> wrote:
>>> =A0How does this work around the issue? =A0I'm not seeing it -- we call=
 SNP directly. =A0We don't go through UDP or any other upper layers in efin=
et. =A0When I did the investigation, I removed ALL other consumers of SNP m=
anually via the efi shell before loading GRUB 2 and still saw packet loss.
>>
>> Hi,
>>
>> Normal OS has interrupt handler that removes the packet from nic
>> buffer as soon as possible, but grub2 is basically single thread and
>> use pull mode. So we should make the pulling loop as short as
>> possible. In async mode, if a packet is not found, it has to returned
>> to upper layer and retry, while in sync mode, the loop is inside the
>> driver which make it more efficient. It's something like reading 100
>> bytes from disk is much faster than 100 x 1 byte.
>>
>
> =A0Marginally. =A0We still need to handle that packet inside grub once it=
 is received. =A0Besides, modern nic hardware has receive rings and overrun=
 is rare especially with non-pipelined tftp (unless there is a ton of broad=
cast or unicast packets sent to the client while in grub which is unlikely =
in practice, so I'm not seeing where the real benefit is here. =A0I can def=
initely understand your finding inefficiencies in the uefi udp-snp (or in s=
ystems I've seen it's more like UDP-MNP-SNP), so no argument there, but for=
 grub 2, it's already using the lowest level interface it can (without call=
ing undi directly).

Hi,

Well, it's possible that different uefi implementation has different
issues, but at least this method works quite well for the machines I
tested. I can send you a test program if you want to give it a try.

--=20
Best wishes
Bean

