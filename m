Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MEqWx-00010N-Cn
	for mharc-grub-devel@gnu.org; Thu, 11 Jun 2009 16:05:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MEqWw-000101-1Y
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:05:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MEqWr-0000zS-8T
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:05:45 -0400
Received: from [199.232.76.173] (port=40656 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MEqWr-0000zP-4U
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:05:41 -0400
Received: from mail-bw0-f211.google.com ([209.85.218.211]:42131)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MEqWq-00031D-LZ
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:05:40 -0400
Received: by bwz7 with SMTP id 7so105466bwz.42
	for <grub-devel@gnu.org>; Thu, 11 Jun 2009 13:05:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=1USfcCR1cfxd8bXeeHu135r+5Y+8r0NpDFQf1mIbSY0=;
	b=LB6yHiEPwK+Nq4aQztxwcJwHdW7077Yj9L/fi/0fQYXZ7eVs7vututBsRilcRf8TG0
	+ZxX54BCqEqz883XKFqawUdtNbX3ewGjkWpiamQXOfzHwxmRNUcT1ohfPEG0w2wDFEEX
	1HCQRv9M0GvHKUdv/OhM1snloCs3VM/SjgvGo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=jD3WQOWOs8/carADLrQ54oYYyfJwevlQ/FTuS7GG8KAWxlwyTbWL7vTc8gtEwLqOLv
	FgvALmoMGIeWCYIHJHqImkZFJLRENFYuq9iQUN6rHLHcAQrEUCtuC+crWucF+CNMhfif
	75NUFEZThxL+kc8gFljq0XjH2OWRJX6MA9MAI=
MIME-Version: 1.0
Received: by 10.204.120.201 with SMTP id e9mr2828509bkr.187.1244750738230; 
	Thu, 11 Jun 2009 13:05:38 -0700 (PDT)
In-Reply-To: <4A3161C6.3040405@t-online.de>
References: <E1MESar-000663-Ax@cvs.savannah.gnu.org>
	<4A315D61.8060705@t-online.de>
	<d7ead6de0906111245l94e612gb7d5182f99db10a7@mail.gmail.com>
	<4A3161C6.3040405@t-online.de>
Date: Thu, 11 Jun 2009 22:05:38 +0200
Message-ID: <d7ead6de0906111305o60d443e5ha81496e9091e5847@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [2290] 2009-06-10 Pavel Roskin <proski@gnu.org>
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
X-List-Received-Date: Thu, 11 Jun 2009 20:05:46 -0000

On Thu, Jun 11, 2009 at 9:57 PM, Christian
Franke<Christian.Franke@t-online.de> wrote:
> Vladimir 'phcoder' Serbinenko wrote:
>>>
>>> The link test in grub_PROG_TARGET_CC fails due to missing '__main' symbol
>>> from libgcc. According to gcc 4.3.2 man page, '-nostdlib' usually
>>> requires
>>> '-lgcc'.
>>>
>>
>> Try compiling but not linking using -c option. If it works you can
>> commit it since we never do complete linking for target
>>
>
> Complete linking is not used during build but during configure. The
> following tests rely on it:
>
> grub_PROG_LD_BUILD_ID_NONE
> grub_CHECK_BSS_START_SYMBOL
> grub_CHECK_END_SYMBOL

>
> I would suggest to undo commit 2290 for now.
I think we should commit Pavel's patch on using same ld everywhere.
>
> --
> Regards,
> Christian Franke
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko


