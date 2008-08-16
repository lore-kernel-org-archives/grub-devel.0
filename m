Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUNZb-0005m1-66
	for mharc-grub-devel@gnu.org; Sat, 16 Aug 2008 11:20:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUNZa-0005kK-22
	for grub-devel@gnu.org; Sat, 16 Aug 2008 11:20:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUNZY-0005hb-2a
	for grub-devel@gnu.org; Sat, 16 Aug 2008 11:20:09 -0400
Received: from [199.232.76.173] (port=47547 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUNZX-0005hW-SF
	for grub-devel@gnu.org; Sat, 16 Aug 2008 11:20:07 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:47516)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KUNZX-00083u-6t
	for grub-devel@gnu.org; Sat, 16 Aug 2008 11:20:07 -0400
Received: by ti-out-0910.google.com with SMTP id u5so590909tia.10
	for <grub-devel@gnu.org>; Sat, 16 Aug 2008 08:20:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=h4pr3D7wZD2142OeCqB54fQZU0ycRU2dD98yIBnVagQ=;
	b=iR1z8F7dLTEbhevqUJRLYYlw4MNGiM4F3f+kfg+wonL3ChqJNsUD0dJGcPkCkhNbvK
	yB9h0t2h6JFsdpG+msubRLhA78Tazi7LWVmTcVEiniqvOuuNQS1A5ZjVvzdJvFsT9U7c
	uWReiAxVMZ8lzfTNqq97CJNUsfHZNySlpPCg8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=K963+zEVyJJzfS4E9U0q/CZvCwVPiOMVzWfCSR6ee1u6C2pSYcyofghuAaY94vAJC7
	y/G37x300Mr98eGNG2nSh+mEoTN1DzHtubOLmDpXNQJN8XQaByAoVgDBnR6ujO+yatpS
	HK4iebaKrK4OITjAvROvehq9Ud8SRqyM1IO6k=
Received: by 10.110.95.15 with SMTP id s15mr3571656tib.40.1218900004550;
	Sat, 16 Aug 2008 08:20:04 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 16 Aug 2008 08:20:04 -0700 (PDT)
Message-ID: <ca0f59980808160820s3ad19740pef46a7c43c172b61@mail.gmail.com>
Date: Sat, 16 Aug 2008 23:20:04 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080816121654.GA6334@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980808100849i5687027dnb108ec36e267dd0c@mail.gmail.com>
	<ca0f59980808111313r39eb54dx4c85071c751840ee@mail.gmail.com>
	<ca0f59980808111324u1932c3b5y533b77381d331463@mail.gmail.com>
	<20080811203024.GA6883@thorin>
	<ca0f59980808120449s61abd11iefb197cd3b1672d5@mail.gmail.com>
	<87skt99qn4.fsf@xs4all.nl>
	<ca0f59980808131143x1a0949c3s64bef6cea7ba566a@mail.gmail.com>
	<ca0f59980808131301x62309de6r4e9dde1566eba5b4@mail.gmail.com>
	<ca0f59980808160207t2752631foc20d853a722ed704@mail.gmail.com>
	<20080816121654.GA6334@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split of raid scan code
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
X-List-Received-Date: Sat, 16 Aug 2008 15:20:10 -0000

On Sat, Aug 16, 2008 at 8:16 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sat, Aug 16, 2008 at 05:07:00PM +0800, Bean wrote:
>> Hi,
>>
>> This new patch seperates raid5 and raid6 recover code from raid.c, and
>> place them in module raid5rec.mod and raid6rec.mod. The recover code
>> is only needed when some of the disk are missing or corrupted, which
>> is not common. But raid.c is installed to mbr, so size is important.
>> If there is enough room in mbr for the extra module, they can use
>> --modules option in grub-install to add these modules.
>
> I find this scary in the sense that users need to know about these modules
> to get the benefit of recovery, and even then, they also need to know they
> are affected by this problem when they install GRUB (since otherwise they
> won't be able to bootstrap).
>
> Is it possible to detect whether recover code will be needed when grub-install
> is run, and then either add the extra modules or abort with an error?

Hi,

grub-probe don't use the recover module, so if it have problem at
install time, user would know about it (error message would be
"raid5rec not loaded"). Although, if problem occur afterwards, then
it's unfortunate. It would be possible to detect them and add it to
grub-probe, but the question is, it's not possible to calculate the
size of core.img in grub-probe. if we add it statically, it could
cause grub-install to fail later.

-- 
Bean


