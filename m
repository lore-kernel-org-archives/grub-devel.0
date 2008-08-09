Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KRmkz-0002Fl-Jo
	for mharc-grub-devel@gnu.org; Sat, 09 Aug 2008 07:37:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KRmku-0002CT-M6
	for grub-devel@gnu.org; Sat, 09 Aug 2008 07:37:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KRmkr-0002A3-SD
	for grub-devel@gnu.org; Sat, 09 Aug 2008 07:37:07 -0400
Received: from [199.232.76.173] (port=35482 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KRmkr-00029u-NT
	for grub-devel@gnu.org; Sat, 09 Aug 2008 07:37:05 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:46953)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KRmkr-0001Qu-9j
	for grub-devel@gnu.org; Sat, 09 Aug 2008 07:37:05 -0400
Received: by ti-out-0910.google.com with SMTP id u5so665538tia.10
	for <grub-devel@gnu.org>; Sat, 09 Aug 2008 04:37:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=dCdrj3ywozukdtwFVeBvwJZnOVSwMEHyivcSmCzZqb4=;
	b=aOd2zv5pgoInfyrfrcsHi7dEcB6zA6km80a4edsCf5cYZAqNd1gJBi1x8tkRL6+NBb
	eRJiLc/MuxyATa5l3Akv3FNbv+I0HQJbrvepSPCcWMB3ZCROSqzuTdtivFbA8yxCcf4f
	D8hUDpf6gLdrumB7HWdFp43zVLLqqdFdxmOYU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=uedRMf7sxiVPMpbDKu5bW4a1kMB2TB9/qI6txJIV2rprZ2js4+8Ki490YkoA7HTMba
	mVJT1WUB02YV6UVHLtTsRN7y/kXM3IhxkPqA+lfGCV3qrfzjo/8oMUFwWisoYSsFa6ws
	sA36xW9mdXtZVLDsX/X0Tqfc/osn9UXUybUQQ=
Received: by 10.110.69.5 with SMTP id r5mr2149088tia.17.1218281822306;
	Sat, 09 Aug 2008 04:37:02 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 9 Aug 2008 04:37:02 -0700 (PDT)
Message-ID: <ca0f59980808090437j2c00c2d1v2f41402d425f569a@mail.gmail.com>
Date: Sat, 9 Aug 2008 19:37:02 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <489D7D7D.7080801@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980808060402g475bc8feha5c13c1d5a8d73bb@mail.gmail.com>
	<20080806195736.GA30755@thorin>
	<ca0f59980808070105w56c4fd23uc0345c6bc2b6f8f5@mail.gmail.com>
	<20080807102150.GB23424@thorin>
	<ca0f59980808070419n4500babfh4fc5a2016b4199d2@mail.gmail.com>
	<ca0f59980808071052h2c94ba23qa30057c934dd1545@mail.gmail.com>
	<20080807111714.2b1f36e9@gibibit.com> <20080807191230.GB4413@thorin>
	<ca0f59980808082134r786fe72fqef7a508fa7f5860a@mail.gmail.com>
	<489D7D7D.7080801@isaac.cedarswampstudios.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New command checktime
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
X-List-Received-Date: Sat, 09 Aug 2008 11:37:09 -0000

On Sat, Aug 9, 2008 at 7:20 PM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> Bean wrote:
>>
>> I agree with Colin the datetime representation should be more
>> intuitive, but we should stick to one layout. I use the following
>> format now:
>>
>> date [[year-]month-day] [hour:minute[:second]]
>>
>> date is separated by `-' , and time `:', year and second part can be
>> omitted.
>
> I'm also a fan of ISO 8601, which has similarities to that above format
> http://en.wikipedia.org/wiki/ISO_8601
> (well, we may only want to use a subset of ISO 8601's formats.)
>
> It did remind me since it has optional time zone info, that time zones exist
> :-) ... does GRUB have any idea what the local timezone is, or will it have
> to require the time-zone part?  What about whether the hardware clock is UTC
> or local-time?

Hi,

The efi time service have time zone info, but pc cmos don't, although
we can assume it's 0. But since pc is the platform for most user, I
guess it's not very useful.

-- 
Bean


