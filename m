Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lstrk-0006ps-37
	for mharc-grub-devel@gnu.org; Sun, 12 Apr 2009 03:12:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lstri-0006pg-5A
	for grub-devel@gnu.org; Sun, 12 Apr 2009 03:12:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lstrd-0006oR-Mp
	for grub-devel@gnu.org; Sun, 12 Apr 2009 03:12:29 -0400
Received: from [199.232.76.173] (port=52159 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lstrd-0006oM-Fa
	for grub-devel@gnu.org; Sun, 12 Apr 2009 03:12:25 -0400
Received: from mx20.gnu.org ([199.232.41.8]:5673)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <forumanarchy@gmail.com>)
	id 1Lstrd-0005hz-1U
	for grub-devel@gnu.org; Sun, 12 Apr 2009 03:12:25 -0400
Received: from rv-out-0708.google.com ([209.85.198.243])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1Lstrc-0000g1-7B
	for grub-devel@gnu.org; Sun, 12 Apr 2009 03:12:24 -0400
Received: by rv-out-0708.google.com with SMTP id k29so1382049rvb.2
	for <grub-devel@gnu.org>; Sun, 12 Apr 2009 00:12:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=WIvVstMtyz5Q3hC47QNa2/e+nMMTmtGjVd6NBK219dw=;
	b=Z6CWe1dlP1j3VPbv9NNF0nlvZghpiRhVq+miUVg+gTKsyEDazDd/mjxul+/MNPVrte
	Wh/kqx5/9TINH9lFIaGnAQfE7SmbfcyLec+WBJJU492h+WDUR/jMAqwXhlPzRgMSOuUw
	yvqQfe4yg/zmZsMJpPgvpGKnbJkCQnmEqeHzI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Uzn+THr505l5JXDar64iWPXKMPaxCYrc0bOZleQIaQLS9GSwzorIDtIt3rijUQ2ahk
	T/8qrRatZhkzAiiqgRsTCmnGf+5dmgPwuqHrWM266pYK8pb9OiVLRVRtS7DW2GHNiZ12
	EUXDUhmZdRgFtq1O8mDDsZ9jfopkSeRZvakPk=
MIME-Version: 1.0
Received: by 10.142.54.17 with SMTP id c17mr2095313wfa.148.1239520342210; Sun, 
	12 Apr 2009 00:12:22 -0700 (PDT)
In-Reply-To: <1239520116.3724.0.camel@fz.local>
References: <1239486733.3685.3.camel@fz.local>
	<7abf96460904111645l6580df86g6de72eb71f291258@mail.gmail.com>
	<1239520116.3724.0.camel@fz.local>
Date: Sun, 12 Apr 2009 17:12:22 +1000
Message-ID: <7abf96460904120012j6b28e053h506cca451fe7f50@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] remove BSD partition number from
	install_drive/grub_drive in grub-install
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
X-List-Received-Date: Sun, 12 Apr 2009 07:12:30 -0000

Hi

Ah, interesting.

I've been trying to get a feature added to GRUB2 to do with
FreeBSD-amd64. That is to give GRUB2 the feature which allows for
direct 'calling' of the 64-bit FreeBSD kernel. GRUB2 currently
supports only the 32-bit version.

If you have the skill, and the time, can you please give a go
implementing the above feature(s)?

Thanks in advance,

Panarchy

On Sun, Apr 12, 2009 at 5:08 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Am Sonntag, den 12.04.2009, 09:45 +1000 schrieb Chip Panarchy:
>> Which BSD?
>>
>
> Debian GNU/kFreeBSD-amd64
> --
> Felix Zielcke
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


