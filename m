Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z4lV2-0001i8-2a
	for mharc-grub-devel@gnu.org; Tue, 16 Jun 2015 03:41:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42256)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z4lUz-0001gW-4X
	for grub-devel@gnu.org; Tue, 16 Jun 2015 03:41:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z4lUx-0006Ge-H8
	for grub-devel@gnu.org; Tue, 16 Jun 2015 03:41:33 -0400
Received: from mail-la0-x229.google.com ([2a00:1450:4010:c03::229]:36546)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z4lUx-0006GW-95
	for grub-devel@gnu.org; Tue, 16 Jun 2015 03:41:31 -0400
Received: by lacny3 with SMTP id ny3so5311542lac.3
	for <grub-devel@gnu.org>; Tue, 16 Jun 2015 00:41:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=jXa+ecKgEtTq6I70g2gproqz7BBbMjK9TvdL6Vgt/D8=;
	b=ghuGEed864GGkVYN3ZoL12HwohteN59a/goLWtaTebVQt1yj3P5V38qiSRQ+H1keeK
	YzedbxSSLmb8oXPD3muMQDfp9O/XQW1ZCiR6NJ4+UaspabhileEgD+9a/dvPCXaRyz/s
	OFE7QtxxLY9xRNV5Tgd9aurGxHyMgN+hVVROdmsBZwWgApvxdgVfRtRMcuY3aYny97qI
	cgUXh08ggIcS0PFqg1123AA0fUyb3XCn3UC1QbMoHdX4yhtU24a4XeBOxW8xxVBYd7Kq
	VDPcVDi1+fjiwB+/VfG61+JAm4RDFptifBZtEXEN0EHk3DR2Okz67UOnXOS5ojwH5Hjq
	/NHg==
MIME-Version: 1.0
X-Received: by 10.112.168.165 with SMTP id zx5mr4703166lbb.111.1434440490395; 
	Tue, 16 Jun 2015 00:41:30 -0700 (PDT)
Received: by 10.112.168.202 with HTTP; Tue, 16 Jun 2015 00:41:30 -0700 (PDT)
In-Reply-To: <CAEaD8JNRiMJuC4bV_sND6ptwnbbAKnqfPr+uOHT7GjKS_BGCqA@mail.gmail.com>
References: <CAC5iaNHeZ+NZ8rfu0Y_doZi3Ot2WQpPJXsnU48FCksKa+i4ZZQ@mail.gmail.com>
	<CAEaD8JNRiMJuC4bV_sND6ptwnbbAKnqfPr+uOHT7GjKS_BGCqA@mail.gmail.com>
Date: Tue, 16 Jun 2015 10:41:30 +0300
Message-ID: <CAA91j0W6otVJ3Wo9K2urTgqWAwf8pagY2xPPVE9pZtrUwRew5w@mail.gmail.com>
Subject: Re: Was there a Wiki on what we can do with GRUB2? And what happened
	to it?
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::229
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
X-List-Received-Date: Tue, 16 Jun 2015 07:41:34 -0000

On Tue, May 26, 2015 at 1:05 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Wiki is gone because of lack of hosting. I still have last dump from it b=
ut
> at that point all relevant info is probably in the manual
>

Should we remove reference to grub.enbug.org from README then?
Currently this domain does not exist at all.

> Le 12 mai 2015 05:54, "Gregg Levine" <gregg.drwho8@gmail.com> a =C3=A9cri=
t :
>>
>> Hello!
>> I am revisiting an issue that surfaced on or about the beginning of
>> November of 2008. I found the relevant messages in my Google Mail
>> store and went over them, I also read the corresponding coreboot
>> messages from the same period.
>>
>> The responding individual then mentions that what I was interested in,
>> namely using Grub2 to bring up a payload of coreboot as an Elf file
>> was indeed described on a Wiki. It happens I recall studying the pages
>> then, but it seems the pages are gone now, although the Archive.org
>> site may remember them. But I'm asking here first.
>> -----
>> Gregg C Levine gregg.drwho8@gmail.com
>> "This signature fought the Time Wars, time and again."
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

