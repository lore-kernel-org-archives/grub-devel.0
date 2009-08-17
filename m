Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Md2IB-0000h0-Qr
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2009 09:30:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Md2I9-0000fj-Is
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:30:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Md2I4-0000bS-Ke
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:30:28 -0400
Received: from [199.232.76.173] (port=49744 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Md2I4-0000bL-8H
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:30:24 -0400
Received: from mail-bw0-f218.google.com ([209.85.218.218]:64817)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Md2I3-0008Lh-G6
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:30:23 -0400
Received: by bwz18 with SMTP id 18so2194411bwz.31
	for <grub-devel@gnu.org>; Mon, 17 Aug 2009 06:30:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=z8DTjxuRpi+xccEePgVlSoW2LXsOvGreCNrXXX1eYiU=;
	b=tvaGG8A9xG3JRC2fg+3bGVBN7lq7PbAwIF3jHXBk4c0Xnme6M08z5hON2uMWkdM+DU
	NaVoQ5P/xdRvYPh4bJACyYkzTKesBWxfCjlG4dETx8SURsBvY497CbghVlj+1zx3awRa
	80ah2YRyl3f3mOKDcPNRzVFQGzlkRRGnErae0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=dxMh7CS1tb/7ugaS4zHwZWpHtTPMbY27q0r9rlf2iQ9gyH8PJuHTnI3k4zFLg9mPzC
	mzcCdeL36IdEIPPoXSrEE+xOA+Wzefpw5CCQwiC/fIjlLA0TTJ+uiUZN+XIqwMgvduZf
	Q3br1z8mC/waVpypNwO8BUsXwCRvwOO0oycN8=
MIME-Version: 1.0
Received: by 10.204.10.6 with SMTP id n6mr2732184bkn.27.1250515821593; Mon, 17 
	Aug 2009 06:30:21 -0700 (PDT)
In-Reply-To: <d7ead6de0908161148y42b24e56nfff333f028019a7b@mail.gmail.com>
References: <ca0f59980908160020r481bc660k21f10df2279aca7c@mail.gmail.com>
	<d7ead6de0908161148y42b24e56nfff333f028019a7b@mail.gmail.com>
Date: Mon, 17 Aug 2009 15:30:21 +0200
Message-ID: <d7ead6de0908170630h200795dble0323c77eafc4c36@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] FB driver for EFI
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
X-List-Received-Date: Mon, 17 Aug 2009 13:30:29 -0000

On Sun, Aug 16, 2009 at 8:48 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> On Sun, Aug 16, 2009 at 9:20 AM, Bean<bean123ch@gmail.com> wrote:
>> Hi,
>>
>> This patch adds efi fb driver, with it, you can use graphic mode in EFI.
>>

>      framebuffer.mode_info.bpp = 32;
In the case of GOP you check that depth is 32 bit. While this can be
ok if it's a limitation of GOP then it's ok. If it's limitation of
common implementations then it can still be ok but in the case of
UGADraw you don't check that depth is really 32-bit which can easily
result in overwriting post framebuffer if unexpected mode is selected

>> --
>> Bean
>>
>> gitgrub home: http://github.com/grub/grub/
>> my fork page: http://github.com/bean123/grub/
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


