Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Me5MJ-0004yu-Rm
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 06:59:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Me5MG-0004yW-En
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:59:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Me5ME-0004xj-Aa
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:59:03 -0400
Received: from [199.232.76.173] (port=43710 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Me5MD-0004xc-Tr
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:59:02 -0400
Received: from fg-out-1718.google.com ([72.14.220.152]:57978)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Me5MD-0005Tn-1D
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:59:01 -0400
Received: by fg-out-1718.google.com with SMTP id 22so1144500fge.7
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 03:58:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=hLwX1FU+9IXx6LiqdgjNY1JWSWXcEBVoHnPwL0n5foA=;
	b=OITKynikAbmT7YxNMbZSoig4zD2yuZPHS4TSETaZm+fftwB9mISJv7ENFQLE/rrjzK
	E/BI96J32jMhRPLzjWqijMbcXkOCz7zdt6B49nR5AiE+sBgWBji+PNlFvk68m67KfhPW
	NfpmMClAfo74q8V77MVhLTp+AYFI4GsAA8fIE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=Q8WL4WH4vRgBF9ipRs/MK+XsHkxUzvf2unnVRbrCI2Z00KTl8yBK2jcVnE1ZPHvg9p
	1jGfgi6vNFFSpljzw7z3eb/H4me03iEiy7BXp+zGQm9WGkQeCpe8w41SVZazxXjlB8/2
	6xF0W8WDHRuNNis+CC9N937MnwJBlyQQlTPbY=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.254.11 with SMTP id b11mr4960106fgi.62.1250765932264; Thu, 
	20 Aug 2009 03:58:52 -0700 (PDT)
In-Reply-To: <200908201033.21202.michael@gorven.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<200908201008.01687.michael@gorven.za.net>
	<a5d587fb0908200120u631f3ae7o8819e12fad3aa042@mail.gmail.com>
	<200908201033.21202.michael@gorven.za.net>
Date: Thu, 20 Aug 2009 12:58:50 +0200
X-Google-Sender-Auth: 89dc514e4f5d3e90
Message-ID: <a5d587fb0908200358j1a5a279as4175b322361b261b@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 20 Aug 2009 10:59:04 -0000

2009/8/20 Michael Gorven <michael@gorven.za.net>:
> On Thursday 20 August 2009 10:20:02 Michal Suchanek wrote:
>> 2009/8/20 Michael Gorven <michael@gorven.za.net>:
>> > On Thursday 20 August 2009 09:59:42 Michal Suchanek wrote:
>> >> 2009/8/20 Michael Gorven <michael@gorven.za.net>:
>> >> > On Thursday 20 August 2009 09:49:06 Michal Suchanek wrote:
>> >> >> 2009/8/20 Michael Gorven <michael@gorven.za.net>:
>> >> >> > On Wednesday 19 August 2009 21:21:28 Michal Suchanek wrote:
>> >> >> >> Tell me one technical benefit of TPM over coreboot.
>> >> >> >
>> >> >> > Coreboot doesn't provide protected storage of secrets (e.g.
>> >> >> > harddrive decryption keys).
>> >> >>
>> >> >> TPM does not either at the time the BIOS is loaded. Remember, it's
>> >> >> the CPU what's running the BIOS, not the TPM chip.
>> >> >>
>> >> >> Only after BIOS enables TPM or coreboot enables any crypto device you
>> >> >> choose you get any secrets or keys.
>> >> >
>> >> > So? It's still protected storage. You can read a BIOS chip, but you
>> >> > can't just read the contents of a TPM chip.
>> >>
>> >> You can use decent crypto storage rather than half-broken TPM. There
>> >> is no advantage to using it.
>> >
>> > Like what?
>>
>> There is hardware for secure key storage which you can put into some
>> card slot or USB and unlike TPM you can also remove it and store
>> separately from the computer which greatly decreases the chance that
>> your data would be compromised if your computer is stolen.
>
> But that doesn't protect the machine (and crypto card) from being physically
> compromised, so it's not the same as TPM.

How does TPM protest your machine from physical access? I thought it's
a small chip somewhere on the board, not a steel case around the
machine.

Thanks

Michal


