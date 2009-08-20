Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Me2sU-00034m-RE
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 04:20:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Me2sT-00034L-Au
	for grub-devel@gnu.org; Thu, 20 Aug 2009 04:20:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Me2sO-00032u-9c
	for grub-devel@gnu.org; Thu, 20 Aug 2009 04:20:08 -0400
Received: from [199.232.76.173] (port=46802 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Me2sO-00032j-0B
	for grub-devel@gnu.org; Thu, 20 Aug 2009 04:20:04 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:48723)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Me2sN-0007IF-FO
	for grub-devel@gnu.org; Thu, 20 Aug 2009 04:20:03 -0400
Received: by fxm26 with SMTP id 26so4042833fxm.42
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 01:20:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=szajn56kMp4gcgWKvckqWJlxKVSP83sdUbzJG282bdg=;
	b=NDwuqzbnNupwJJXWjH2DUtBL6fyilSxCpTkalO+piiZ5gFg7yN7BPituu35l/0QTpI
	KNnnkxHIJQ3qqyTAv5xKxCRRQt2XzYeHky0Sx9rqH6tuc1557EeZSSGlZdwYr/b08SIC
	dh9Mr7/FkMjH3oJDkFzIEgQyiBoHfjmuH5Jy4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=aihYd1/xTxK09MeciJ7uwT1ZWcziT1pie/2AENKHBszbgFNDdQ5lQYUbvLeJLfQaKO
	ca/h+K3DttAtYqkDZ/MzzrErQDWlvhOeEyoWUweBjb5+N4JObUc53eDpTzRJGJLwLxln
	ZK5A9LQOmoRBuVIXTwx/5pIZKfab2Tnc/u0jk=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.163.5 with SMTP id l5mr4878417fge.3.1250756402148; Thu, 20 
	Aug 2009 01:20:02 -0700 (PDT)
In-Reply-To: <200908201008.01687.michael@gorven.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<200908200952.29010.michael@gorven.za.net>
	<a5d587fb0908200059s3c0eb737jceef1eb1f66094b1@mail.gmail.com>
	<200908201008.01687.michael@gorven.za.net>
Date: Thu, 20 Aug 2009 10:20:02 +0200
X-Google-Sender-Auth: ff72a8bb2d6dd4dc
Message-ID: <a5d587fb0908200120u631f3ae7o8819e12fad3aa042@mail.gmail.com>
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
X-List-Received-Date: Thu, 20 Aug 2009 08:20:09 -0000

2009/8/20 Michael Gorven <michael@gorven.za.net>:
> On Thursday 20 August 2009 09:59:42 Michal Suchanek wrote:
>> 2009/8/20 Michael Gorven <michael@gorven.za.net>:
>> > On Thursday 20 August 2009 09:49:06 Michal Suchanek wrote:
>> >> 2009/8/20 Michael Gorven <michael@gorven.za.net>:
>> >> > On Wednesday 19 August 2009 21:21:28 Michal Suchanek wrote:
>> >> >> Tell me one technical benefit of TPM over coreboot.
>> >> >
>> >> > Coreboot doesn't provide protected storage of secrets (e.g. harddrive
>> >> > decryption keys).
>> >>
>> >> TPM does not either at the time the BIOS is loaded. Remember, it's the
>> >> CPU what's running the BIOS, not the TPM chip.
>> >>
>> >> Only after BIOS enables TPM or coreboot enables any crypto device you
>> >> choose you get any secrets or keys.
>> >
>> > So? It's still protected storage. You can read a BIOS chip, but you can't
>> > just read the contents of a TPM chip.
>>
>> You can use decent crypto storage rather than half-broken TPM. There
>> is no advantage to using it.
>
> Like what?
>

There is hardware for secure key storage which you can put into some
card slot or USB and unlike TPM you can also remove it and store
separately from the computer which greatly decreases the chance that
your data would be compromised if your computer is stolen.

I am not using such hardware so I do not know all the details of
available options. STFW should bring up something.

Thanks

Michal


