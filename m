Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ltdlh-0000Rv-QC
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2009 04:13:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ltdlg-0000Rb-3K
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:13:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ltdlb-0000Ng-Jz
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:13:19 -0400
Received: from [199.232.76.173] (port=56577 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ltdlb-0000NY-Ga
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:13:15 -0400
Received: from wf-out-1314.google.com ([209.85.200.169]:1943)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1Ltdlb-0002Ma-8R
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:13:15 -0400
Received: by wf-out-1314.google.com with SMTP id 23so2412856wfg.24
	for <grub-devel@gnu.org>; Tue, 14 Apr 2009 01:13:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=UFuR6eReWyEM/uG1UsbLIAehBxZR2HkCM3zeOjxvdiE=;
	b=t4joPp2hP6ZZUVyaZDiII9MfZztwixfRDYPlDW8Ubn3VkM6Gx7+eRgewDAb6+BqCwt
	5OC63Q095dfIR6g+BAgIVf9azuAVVEz3f8Bb8nIrTQ0gVvZSgXuvj7eqrxvFGC5NSQTQ
	KvNYWmM2+Pfh2PwpKG/+8MgZaAXs7VZq61mok=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=uEBfUuoOp7cAZGSI2Hfdr/5fhaTnE8MoZKnOm70EZPjpRfV9GExYX1vOPpwmBfYWtM
	xMWiauak/v9rCyhefq0cYLuk8P687LNWHFxarnDQ5XpAKmHzSAxomq7S6VT0HT0aBmSf
	gonRivkFdfovTsCN+iokX4nGTbXNYmv5v/rdk=
MIME-Version: 1.0
Received: by 10.142.89.13 with SMTP id m13mr3012391wfb.50.1239696793201; Tue, 
	14 Apr 2009 01:13:13 -0700 (PDT)
In-Reply-To: <cone.1239658596.570159.3361.1000@toolshiner.phx1.kidfixit.com>
References: <ca0f59980904121219j4a883257l1394ee0762f076a5@mail.gmail.com>
	<49E29515.1090804@gmail.com>
	<cone.1239600839.900402.3361.1000@toolshiner.phx1.kidfixit.com>
	<cone.1239612694.790649.3361.1000@toolshiner.phx1.kidfixit.com>
	<cone.1239613847.117036.3361.1000@toolshiner.phx1.kidfixit.com>
	<49E303EB.9060005@gmail.com>
	<cone.1239615444.845141.3361.1000@toolshiner.phx1.kidfixit.com>
	<49E30E56.5060909@gmail.com>
	<cone.1239658596.570159.3361.1000@toolshiner.phx1.kidfixit.com>
Date: Tue, 14 Apr 2009 18:13:13 +1000
Message-ID: <7abf96460904140113p4a99c8e9pa69f840803e31968@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] FreeBSD 64-bit kernel support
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
X-List-Received-Date: Tue, 14 Apr 2009 08:13:20 -0000

What's the advantage of booting with an mfsroot?

Also, will it be advantageous to me?

(FreeBSD installations contained within a UFS, UFS2 &/or ZFS logical partition)

On Tue, Apr 14, 2009 at 7:36 AM, Joey Korkames <joey+lists@kidfixit.com> wrote:
> That did the trick - amd64 boots with a mfsroot now. thanks!
>
> -joey
>
> phcoder writes:
>
>> Try this
>> Joey Korkames wrote:
>>>
>>> phcoder writes:
>>>
>>>> Joey Korkames wrote:
>>>>>
>>>>> Hmm, FreeBSD seems to choke when trying to load the grub-bootstrapped
>>>>> mfsroot.gz (as the root device - haven't tried loading without rooting from
>>>>> it)...
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


