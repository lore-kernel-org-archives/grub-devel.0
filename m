Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Me2Yo-0001S5-Fe
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 03:59:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Me2Yn-0001Rl-Cz
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:59:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Me2Yk-0001RG-1K
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:59:49 -0400
Received: from [199.232.76.173] (port=37515 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Me2Yj-0001RB-OM
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:59:45 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:52791)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Me2Yi-0003wN-S8
	for grub-devel@gnu.org; Thu, 20 Aug 2009 03:59:45 -0400
Received: by fxm26 with SMTP id 26so4032931fxm.42
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 00:59:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=W5pQn7drwAEuDaWupViFIqffAJjS3vCgfN6VK6uMWFs=;
	b=TiMsW5rpD4PcvITeIKPy0OstU3FydzvMfrxvs88snbn+Vi86reWts+f7XSSZzcLOk4
	IkviDX5kDDUeBzF1hZa1+IcxfsO7f+01Mglfy3dlA77DW261qinfkniKWYwLvVzKqvqd
	DAMPD7JLMCYIIrm488A3JwxzhiQaqbWsjCZAk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=CzcKnU3wLI5ruxkfZThOU/bv3maB8Uvf2gNe68iNop4fkUnCsLJIylFN+DBZKZEwHB
	4ffwCH/OUxYsI536AVYkGuK7RHFqzoOoS2B/+/t2QoDTCfFp+jmobOgIhjheGMwrBHra
	ePDtjq5w5Rr6NgmjVs9KUyQ8slgC5apDFVm5o=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.173.4 with SMTP id v4mr4906516fge.78.1250755182962; Thu, 20 
	Aug 2009 00:59:42 -0700 (PDT)
In-Reply-To: <200908200952.29010.michael@gorven.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<200908200941.55245.michael@gorven.za.net>
	<a5d587fb0908200049x6b666368v2130948b510d7627@mail.gmail.com>
	<200908200952.29010.michael@gorven.za.net>
Date: Thu, 20 Aug 2009 09:59:42 +0200
X-Google-Sender-Auth: 85bbb7faaad38b44
Message-ID: <a5d587fb0908200059s3c0eb737jceef1eb1f66094b1@mail.gmail.com>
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
X-List-Received-Date: Thu, 20 Aug 2009 07:59:49 -0000

2009/8/20 Michael Gorven <michael@gorven.za.net>:
> On Thursday 20 August 2009 09:49:06 Michal Suchanek wrote:
>> 2009/8/20 Michael Gorven <michael@gorven.za.net>:
>> > On Wednesday 19 August 2009 21:21:28 Michal Suchanek wrote:
>> >> Tell me one technical benefit of TPM over coreboot.
>> >
>> > Coreboot doesn't provide protected storage of secrets (e.g. harddrive
>> > decryption keys).
>>
>> TPM does not either at the time the BIOS is loaded. Remember, it's the
>> CPU what's running the BIOS, not the TPM chip.
>>
>> Only after BIOS enables TPM or coreboot enables any crypto device you
>> choose you get any secrets or keys.
>
> So? It's still protected storage. You can read a BIOS chip, but you can't just
> read the contents of a TPM chip.
>

You can use decent crypto storage rather than half-broken TPM. There
is no advantage to using it.

Thanks

Michal


