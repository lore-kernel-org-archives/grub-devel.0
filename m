Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtlLE-0001n5-UG
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2009 12:18:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtlLC-0001mU-RU
	for grub-devel@gnu.org; Tue, 14 Apr 2009 12:18:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtlL8-0001mG-7t
	for grub-devel@gnu.org; Tue, 14 Apr 2009 12:18:30 -0400
Received: from [199.232.76.173] (port=33151 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtlL8-0001mD-5g
	for grub-devel@gnu.org; Tue, 14 Apr 2009 12:18:26 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:17036)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LtlL6-0004Zv-JR
	for grub-devel@gnu.org; Tue, 14 Apr 2009 12:18:25 -0400
Received: by ti-out-0910.google.com with SMTP id y8so2076209tia.10
	for <grub-devel@gnu.org>; Tue, 14 Apr 2009 09:18:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=H+YOravoYJ25/XnznzVL0x1bGItqFKi5v1Au2ckZ+/E=;
	b=ujGBAP3ODmHNWlKIQ7xXdDgXD/bdG1QGZOM4gYIqyEf5PPCnrpPwROGAjc5XhPhDsm
	8Mc4eRlAt42udsuEWoPEpL+LRwd8sCXvn3AUU30gH1gYhSmpgLwKqHYiUjCiGaOOHGj6
	A1CURvh/HbL2bjeJs9PsOm/vYCER4myxOHI70=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=VFn9VOL3yEUKLNj02gvh78EAwY0hM9h+d08RCq/QdsxQt/vrBCEjOVI3/Rr+/fOx/R
	FUHkRNvTtDumYNjBQcMprdant6rLkGEmBKPHtE3GTwlYxlUmzFW6jU0YMufQZKnG0mxf
	s4zu40k7OoJn9FS5HNB2TyH+0wDyq8fZymuSY=
MIME-Version: 1.0
Received: by 10.110.46.3 with SMTP id t3mr10584103tit.45.1239725900856; Tue, 
	14 Apr 2009 09:18:20 -0700 (PDT)
In-Reply-To: <200904150033.12689.okuji@enbug.org>
References: <ca0f59980904070731q619d324fg5a3b50880fc3734e@mail.gmail.com>
	<20090413142732.GF12170@thorin> <200904150033.12689.okuji@enbug.org>
Date: Wed, 15 Apr 2009 00:18:20 +0800
Message-ID: <ca0f59980904140918s77b9baa1u7fc580460c795aa9@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] LUA script engine for grub2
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
X-List-Received-Date: Tue, 14 Apr 2009 16:18:31 -0000

Hi,

Oh nice, can you confirm that there is no license conflict in porting
code from lua ?

On Tue, Apr 14, 2009 at 11:33 PM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Monday 13 April 2009 23:27:32 Robert Millan wrote:
>> On Tue, Apr 07, 2009 at 10:31:44PM +0800, Bean wrote:
>> > Hi,
>> >
>> > This patch integrate the LUA script engine to grub2.
>>
>> Hi,
>>
>> I don't have any opinion for or against using LUA, but note that we need
>> approval from Marco or Okuji before we can integrate external code.
>
> As long as LUA does not become the first citizen in GRUB (i.e. not essential
> in using GRUB), no problem.
>
> Regards,
> Okuji
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Bean


