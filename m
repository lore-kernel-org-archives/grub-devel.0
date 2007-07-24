Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IDOke-0002L8-DK
	for mharc-grub-devel@gnu.org; Tue, 24 Jul 2007 14:04:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IDOkc-0002Kz-Ly
	for grub-devel@gnu.org; Tue, 24 Jul 2007 14:04:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IDOka-0002Ke-Fg
	for grub-devel@gnu.org; Tue, 24 Jul 2007 14:04:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IDOka-0002Kb-8W
	for grub-devel@gnu.org; Tue, 24 Jul 2007 14:04:48 -0400
Received: from an-out-0708.google.com ([209.85.132.243])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1IDOkZ-00028p-PZ
	for grub-devel@gnu.org; Tue, 24 Jul 2007 14:04:47 -0400
Received: by an-out-0708.google.com with SMTP id c25so348233ana
	for <grub-devel@gnu.org>; Tue, 24 Jul 2007 11:04:46 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=ofm1SMyfBufBPi4xNXieYeoxxeTooHnkvoIMIKHolKDKnbwjbSdgW5MrxQmGyk3tOK5urAxvoeDrPAy+mc8uoGVLsM1RfL8v7fZjOUckhzqjILjXoeJOwPc9bJ/r+rLzpxm+s2Y5rtd7mIqQEZZEOFRTxjqzUiGWZ663Xyyd/BQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=d6XczW6cnks10yRuutyn+aalwSfMoe7c3+mBonVfx8lCdik8tg0bH+ywGdd+JPhkb/YHEYwe6O7gn0Rko23520SANLefJP3F5uq1gvhpdzV1tUM+tBh8wbELSm1Y7HpkXcXe8telOj1d25qAH1J9WNkULeRMrHDYU5CrmrCgqeM=
Received: by 10.100.198.18 with SMTP id v18mr2457670anf.1185300285018;
	Tue, 24 Jul 2007 11:04:45 -0700 (PDT)
Received: by 10.100.47.3 with HTTP; Tue, 24 Jul 2007 11:04:44 -0700 (PDT)
Message-ID: <9f50a7a00707241104h5c518500yb6337a4e4ff53f5@mail.gmail.com>
Date: Tue, 24 Jul 2007 13:04:44 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87d4ykfu8c.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <9f50a7a00707070853i459cfe90h7f2c2c51d7123266@mail.gmail.com>
	<87lkdsccco.fsf@lab.ossystems.com.br>
	<9f50a7a00707080125x37f55b59t27300292bb085be7@mail.gmail.com>
	<87d4ykfu8c.fsf@xs4all.nl>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: [RFC] [PATCH] Add multiboot 2 capabilities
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
X-List-Received-Date: Tue, 24 Jul 2007 18:04:51 -0000

I'm going to submit a new patch shortly. I'll also check it in. So it
will not suffer from code rot :-) Need to make sure some stuff works
on ppc then it'll be in. Probably tonight or tomorrow.

On 7/22/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> "Jerone Young" <jerone@gmail.com> writes:
>
> > Will do the changes for the coding style (good point).
>
> Do you want me to wait with the review until you did this?  At first
> sight I noticed a few GCS related issues.
>
> Is this code completely up-to-date with the draft on the wiki?
>
> I do not mind getting this code into CVS, even while the draft is
> unfinished.  This way we can make sure it will not suffer from
> bitrot.  Okuji, do you agree?
>
> --
> Marco
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


