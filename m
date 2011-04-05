Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q71IE-00007o-B2
	for mharc-grub-devel@gnu.org; Tue, 05 Apr 2011 04:07:18 -0400
Received: from [140.186.70.92] (port=43690 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q71I9-00005i-Ee
	for grub-devel@gnu.org; Tue, 05 Apr 2011 04:07:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1Q71I7-00007D-7Q
	for grub-devel@gnu.org; Tue, 05 Apr 2011 04:07:12 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:36312)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1Q71I7-000079-2E
	for grub-devel@gnu.org; Tue, 05 Apr 2011 04:07:11 -0400
Received: by fxm18 with SMTP id 18so122763fxm.0
	for <grub-devel@gnu.org>; Tue, 05 Apr 2011 01:07:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-type:content-transfer-encoding;
	bh=TbqD3XoIrDMlVLVT+qb7GXMmxCIEV6uf9ZKIXz038hs=;
	b=CebbiEzBLIzTht61fg52m3qLJF4vbi1VFet0jSxeRb1KvSCesg24Wd/D10S4adIKDk
	DQi1cTlA08Tkl/X8co+QJZIqxxlToH0PDzFzRPQQCnCdxUgujsn3W23sIAw+37Rn3edm
	FcZbZyNXG4TPy8nbKlQqJaHgXJC5pdUt274u0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=uSqJfWtBG9A2mTRX6YsO9qmmYpFfW7X5Y07bhFWNEmyPSTfovP4Y9JbmULKcRsp3M5
	QBtRcIREmZC302UQzta1zpn0V+AtoK6TJ9cP2OcotSqTttJaTrIpFFN/a9iY9ZuhF4b0
	bYbIU5ty4sNzVMGmJ5OjWx2BOwHo2l6UKHO2Q=
Received: by 10.223.13.197 with SMTP id d5mr2869693faa.6.1301990830186; Tue,
	05 Apr 2011 01:07:10 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.223.71.203 with HTTP; Tue, 5 Apr 2011 01:06:50 -0700 (PDT)
In-Reply-To: <4D9AC80F.8060306@gmail.com>
References: <202218.1487.qm@web120001.mail.ne1.yahoo.com>
	<620C372B-B2A3-40DE-BA70-2475DF052A89@oracle.com>
	<BANLkTim+kOePQw9+ZdXCjLCo1am03C7Zjg@mail.gmail.com>
	<4D9AC80F.8060306@gmail.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Tue, 5 Apr 2011 13:36:50 +0530
Message-ID: <BANLkTikf328EirEhbjbT3RXmbqJtfjS6Qg@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
Subject: Re: Grub2 EFI: Image loading from USB takes too long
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
X-List-Received-Date: Tue, 05 Apr 2011 08:07:14 -0000

2011/4/5 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 05.04.2011 09:17, KESHAV P.R. wrote:
>>
>> In a crude benchmarking using stop watch, the
>> time between selection of menuentry to seeing the kernel boot messages
>> is approx 4 minutes (236 seconds) measured using a stop watch. I have
>> not yet tested with an updated ovmf in qemu or in duet.
>
> You push for a potentially harming change, yet when asked to try with
> smaller numbers to see which value is optimal/required suddenly you stop
> answering.
>

I didn't request (or push) for any change in the first place because i
do not know what that change does in the first place. I simply tried
to benchmark it to see whether such a problem occurs. This testing was
done with 1.99~rc1 release (not bzr trunk and not with the 16 KiB
alignment patch) and I am not sure whether the same results might
occur bzr trunk. I do not know whether the proposed change will solve
the problem because i am not a programmer. Of course i will test any
patch you send to me if i have time and if i am able to obtain any
useful info.

The only info you (phcoder) mentioned is that you tried for dynamic
cache allocation
(http://www.mail-archive.com/grub-devel@gnu.org/msg15793.html). If you
can provide an updated patch i will test it (is the blockio patch same
as this?). Sorry but i don't mean to offend anyone in this mail.

- Keshav

