Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDESk-0002RM-O6
	for mharc-grub-devel@gnu.org; Sun, 07 Jun 2009 05:14:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDESi-0002Px-HT
	for grub-devel@gnu.org; Sun, 07 Jun 2009 05:14:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDESd-0002NB-Ao
	for grub-devel@gnu.org; Sun, 07 Jun 2009 05:14:43 -0400
Received: from [199.232.76.173] (port=43266 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDESc-0002N5-NX
	for grub-devel@gnu.org; Sun, 07 Jun 2009 05:14:39 -0400
Received: from mail-bw0-f212.google.com ([209.85.218.212]:39272)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MDESc-0007TU-Ce
	for grub-devel@gnu.org; Sun, 07 Jun 2009 05:14:38 -0400
Received: by bwz8 with SMTP id 8so586878bwz.42
	for <grub-devel@gnu.org>; Sun, 07 Jun 2009 02:14:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=J1p7CR0LI9moFeHLHhSvrMStbaw6Hpzqfk82kv+C8Lo=;
	b=o6fCqmOdjnipW2yi98s8I53S+diaOMPehyJXJE7UrptT18nElX+n0ozdmDqgWvmvWS
	zx0E0AAej/qWjWErWDQd03J26p2L0wx1+ZGVlyVjRBaEJaPJK3m7f2yFu9v0TF6Cmokv
	EdIX7xiYNkyn26DVGdJyeJqOfBi/6gff1RDD4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=qckRsk40IHgOsyFS2C58EUFYumYcAm0c7LZjty/jlSdVT8KibBrqQYlQ6CO9cVlndw
	4U7cNFFzNShVNor5Vvzn5RQEsAVbTA2wOuQQ7kmTkDT/W7CBNX7GqxwARf2vyQAz/fab
	RRioIJZ+siWi7eVNYMHSKUq/kXBP7UuEGXhGs=
MIME-Version: 1.0
Received: by 10.204.31.196 with SMTP id z4mr5260965bkc.73.1244366077467; Sun, 
	07 Jun 2009 02:14:37 -0700 (PDT)
In-Reply-To: <1244361006.3520.0.camel@fz.local>
References: <d7ead6de0906010348n404e046o207766ba3554ac1f@mail.gmail.com>
	<1244361006.3520.0.camel@fz.local>
Date: Sun, 7 Jun 2009 11:14:37 +0200
Message-ID: <d7ead6de0906070214t1a627eceu478e0f9434d99793@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] savedefault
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
X-List-Received-Date: Sun, 07 Jun 2009 09:14:44 -0000

On Sun, Jun 7, 2009 at 9:50 AM, Felix Zielcke<fzielcke@z-51.de> wrote:
> Am Montag, den 01.06.2009, 12:48 +0200 schrieb Vladimir 'phcoder'
> Serbinenko:
>> Hello. Here is a long-awaited savedefault patch. Works correctly only
>> if my scripting fix is applied
>
> What happens if this is used on RAID?
Then writing is handled by raid module which always return
GRUB_ERR_NOT_IMPLEMENTED_YET which would make save_env fail. If users
circumvent raid module they do a faulty install and it's their fault
if their RAID gets desynchronised
> Especially when the grubenv file is wrapped by the chunksize?
> We should consider this if we use saven_env by default.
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



-- 
Regards
Vladimir 'phcoder' Serbinenko


