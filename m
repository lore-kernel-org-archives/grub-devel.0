Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QQjl7-0005ac-NA
	for mharc-grub-devel@gnu.org; Sun, 29 May 2011 13:26:37 -0400
Received: from eggs.gnu.org ([140.186.70.92]:51046)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1QQjl5-0005Zx-2O
	for grub-devel@gnu.org; Sun, 29 May 2011 13:26:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1QQjl4-0006ZU-0g
	for grub-devel@gnu.org; Sun, 29 May 2011 13:26:34 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:58201)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1QQjl3-0006ZP-Og
	for grub-devel@gnu.org; Sun, 29 May 2011 13:26:33 -0400
Received: by bwz17 with SMTP id 17so2960056bwz.0
	for <grub-devel@gnu.org>; Sun, 29 May 2011 10:26:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-type:content-transfer-encoding;
	bh=vLVHGcem0pxgMonpbevCfDMgtMhl3UgGw41r6S+o+BA=;
	b=qWy1g8CFihHT9FeRqL8LU5O2hS4YD4/rdW3KDZu/x2U9vfnPKCo3uoKXz1pIVnq4PV
	1BuF+fDu8Qip+FH9mmGmbbQPumwqI2rbL2ZNJZovSgV6owB2GvSb0bAN18FlkAZy3QfC
	dkfhXgsKnCTezz80Bb5nd8RygqqClpzMTtr8w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=sgx+KmdKVeGY9ctOe/5CCk8I8fkofRlPaZxjkkDXeM3TdwZCqpePd1khCN83dm52KW
	m5uGn9WKuJcXFCioetMpWBxdNG/nb56NBX/a0Ny3bTcOn804B40cwmqdZuF7z3HmOXq3
	833Ae/5kme4sUT1d7ZOWCX4rWH8bb6QpBcMaw=
Received: by 10.204.19.18 with SMTP id y18mr3544862bka.179.1306689992208; Sun,
	29 May 2011 10:26:32 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.205.82.199 with HTTP; Sun, 29 May 2011 10:26:12 -0700 (PDT)
In-Reply-To: <4DE25F32.80205@gmail.com>
References: <BANLkTinGQ2oTAGjyNFH5_m8zAf5DxOY+QQ@mail.gmail.com>
	<4DE25F32.80205@gmail.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Sun, 29 May 2011 22:56:12 +0530
Message-ID: <BANLkTima-AgzPAcO6UwFCt9PVZfVh6DCXg@mail.gmail.com>
Subject: Re: Change download URL on grub web site
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Sun, 29 May 2011 17:26:36 -0000

On Sun, May 29, 2011 at 20:28, Bruce Dubbs <bruce.dubbs@gmail.com> wrote:
> Metatech wrote:
>>
>> Hello,
>>
>> Please change the download URL for grub.
>> On page
>> http://www.gnu.org/software/grub/grub-download.en.html
>> it still links to
>> ftp://alpha.gnu.org/gnu/grub/
>> and it should now point to the new URL :
>> ftp://ftp.gnu.org/gnu/grub/
>
> OK, done. =C2=A0Thanks for the reminder.
> =C2=A0-- Bruce
>

Seems like even the GRUB Manual need to be changed -
http://www.gnu.org/software/grub/manual/grub.html#Obtaining-and-Building-GR=
UB
. It shows ftp://alpha.gnu.org/gnu/grub/grub-1.99.tar.gz instead of
ftp://ftp.gnu.org/gnu/grub/grub-1.99.tar.gz .

Regards.

Keshav

