Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MiYRg-0000gn-Al
	for mharc-grub-devel@gnu.org; Tue, 01 Sep 2009 14:51:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MiYRe-0000gi-LJ
	for grub-devel@gnu.org; Tue, 01 Sep 2009 14:51:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MiYRZ-0000gW-AU
	for grub-devel@gnu.org; Tue, 01 Sep 2009 14:51:05 -0400
Received: from [199.232.76.173] (port=37590 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MiYRZ-0000gT-4V
	for grub-devel@gnu.org; Tue, 01 Sep 2009 14:51:01 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:32917)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MiYRY-00082v-P4
	for grub-devel@gnu.org; Tue, 01 Sep 2009 14:51:00 -0400
Received: by bwz22 with SMTP id 22so256401bwz.42
	for <grub-devel@gnu.org>; Tue, 01 Sep 2009 11:50:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=p20EVriNh8FbFlc5sgDAEOzYgtDDswCSHj8WYkmVOx4=;
	b=e98EEHMLKbi0cSg1XXf9SB/L2bisw/5Eat0fak12osj2/9O4pWQiDlFrbtDqQuQq9Y
	VIftuQODchQYQwl7ZiwAFOrGjm7vs9h9/M6upx8CbLfpDFYay3Fr9Ulapw9vjFd+wy6u
	T5o/LNu+0qiFT8EnW1bXi5hpCUi3djF1mpk7E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=MO4ftVLFvRtRhUWtUKtmECvMmSa57ePC+8/chDQXxmwB3WWmX9rz7kAofeYA8oCMWT
	oCJSOug3aNpCnbJ7CJMieavfWo31B3yCdPL6IIO63LeISat4VnoSJpu116L1aMhIMRmr
	YWaMX8Uxa8EeelJE81PPE6rpFcqj2lR4OzcB8=
MIME-Version: 1.0
Received: by 10.204.9.1 with SMTP id j1mr5802606bkj.185.1251831059621; Tue, 01 
	Sep 2009 11:50:59 -0700 (PDT)
In-Reply-To: <4A9D6C47.3020806@isaac.cedarswampstudios.org>
References: <d7ead6de0909010845s71e94333t97d486c8ab882ccd@mail.gmail.com>
	<d7ead6de0909011050g7a57ccedh1ad457b7d9da41ab@mail.gmail.com>
	<4A9D6C47.3020806@isaac.cedarswampstudios.org>
Date: Tue, 1 Sep 2009 20:50:59 +0200
Message-ID: <d7ead6de0909011150u727d5b44x58f7f56b8d2c4d9@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] multiboot ammendment firmware info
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
X-List-Received-Date: Tue, 01 Sep 2009 18:51:07 -0000

On Tue, Sep 1, 2009 at 8:47 PM, Isaac
Dupree<ml@isaac.cedarswampstudios.org> wrote:
> Vladimir 'phcoder' Serbinenko wrote:
>>>
>>> If flags[13] is set 2 fields are defined on addresses 104-107 resp
>>> 108-116
>>> First field is firmware type
>>
>> 2 - BIOS. 16-bit mode BIOS interrupts are available. Second field is
>> invalid
>> 5 - 32-bit EFI. Second field contains pointer to EFI system table.
>
> What about on Apple's EFI with its "compatibility" BIOS also activated?
> =A0Don't both firmware interfaces work then, and one could theoretically =
want
> to pass both EFI and BIOS as parameter here?
>
If grub is launched from CSM it doesn't have EST pointer. Unless
devising special workarounds launching CSM you lose EFI access
> -Isaac
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


