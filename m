Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RKLJz-0007jL-U0
	for mharc-grub-devel@gnu.org; Sat, 29 Oct 2011 22:40:27 -0400
Received: from eggs.gnu.org ([140.186.70.92]:45201)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <crockabiscuit@gmail.com>) id 1RKLJx-0007iG-5F
	for grub-devel@gnu.org; Sat, 29 Oct 2011 22:40:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <crockabiscuit@gmail.com>) id 1RKLJv-0000bv-RJ
	for grub-devel@gnu.org; Sat, 29 Oct 2011 22:40:25 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:63354)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <crockabiscuit@gmail.com>) id 1RKLJv-0000br-Jn
	for grub-devel@gnu.org; Sat, 29 Oct 2011 22:40:23 -0400
Received: by bkbzv15 with SMTP id zv15so383505bkb.0
	for <grub-devel@gnu.org>; Sat, 29 Oct 2011 19:40:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=rR8bqlFEWO6d9aRZLApaxqVB5AGap+SS4KQVgW99EW4=;
	b=X0DJfr4dQCKpkPUjP7+XBbiUMr/Q+ro8RGGhJOqtTxBATIVeimKEcdnCZNT1Gec3Fj
	eucs7w/SsYRYtKyp6VYW+XdDTDj0Hrn18auZttfGPKd6EhZB6iisujNtg72XAPlbVoF6
	efl0UgnOp9Xpba3RywbnoAqdZ0RIs6rmKTurY=
MIME-Version: 1.0
Received: by 10.204.141.65 with SMTP id l1mr6500195bku.82.1319942420831; Sat,
	29 Oct 2011 19:40:20 -0700 (PDT)
Received: by 10.204.39.16 with HTTP; Sat, 29 Oct 2011 19:40:20 -0700 (PDT)
In-Reply-To: <4EABC9F7.6080702@gmail.com>
References: <CAL0=0H3+hG05BGKnVZUMaqbC156exx5XqxN0DXp8ofS4nyDicw@mail.gmail.com>
	<4EABC9F7.6080702@gmail.com>
Date: Sun, 30 Oct 2011 11:40:20 +0900
Message-ID: <CAL0=0H24tua0rtdnePXbG5e3k3pS-2B91dG-ryWa=WcwunHWew@mail.gmail.com>
Subject: Re: #Patch : additional suffix for initrd files.
From: crocket <crockabiscuit@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 30 Oct 2011 02:40:26 -0000

Slackware's mkinitrd utility generates .gz files.

2011/10/29 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 29.10.2011 08:33, crocket wrote:
>> The patch is attached to this message and just modifies one line, so
>> it can be applied manually.
>> And it is against revision 3455.
> Where are such suffixes used?
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

