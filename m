Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LyJky-0000Da-06
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2009 01:51:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LyJkv-0000Ao-A0
	for grub-devel@gnu.org; Mon, 27 Apr 2009 01:51:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LyJkq-00007T-OS
	for grub-devel@gnu.org; Mon, 27 Apr 2009 01:51:52 -0400
Received: from [199.232.76.173] (port=33924 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LyJkq-00007Q-Fw
	for grub-devel@gnu.org; Mon, 27 Apr 2009 01:51:48 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:28043)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LyJkq-0003NB-0w
	for grub-devel@gnu.org; Mon, 27 Apr 2009 01:51:48 -0400
Received: by ti-out-0910.google.com with SMTP id b6so259323tic.10
	for <grub-devel@gnu.org>; Sun, 26 Apr 2009 22:51:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=CB9/Q3AV/OZQFkJhf79WJr8h+tS7CaqQkwg1z5h6MVs=;
	b=m2ZANJdCRiwri5PKEwlcGylaoQchDfxPpqtcgMg1a+1iOwj115c0VXcB6NBNlA8iTM
	A295VNTk2QuC1so9RrS0IXq8/M8B3HP+M++uk4JR3QikorqEx8LRTjkRAOuuIlurPayq
	nhJNIg+fKaQ8R7YVRbOnCW3mqVfwJ3TnBzcAI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=rn4vXP8sVKhYVjgKq8Cj8sO35kI24/wxxCuGGkBph5z3MNFE1b5BaT69hbEkeeYi1y
	NUdPMfNT04yFTaIHku7aTrBigDnwZ0zpjjkBTVTz2HWf4jpoQVG2iNUD243BuLhb4i7M
	875/3d4ThPLkMzG9SxRR1KqP2g8B7jRkHU2FU=
MIME-Version: 1.0
Received: by 10.110.92.8 with SMTP id p8mr395218tib.56.1240811504688; Sun, 26 
	Apr 2009 22:51:44 -0700 (PDT)
In-Reply-To: <d7ead6de0904260850k35090c26j611537be65c6bbf0@mail.gmail.com>
References: <ca0f59980904110936p13b63ceeh4594201cfdc73878@mail.gmail.com>
	<d7ead6de0904260850k35090c26j611537be65c6bbf0@mail.gmail.com>
Date: Mon, 27 Apr 2009 13:51:44 +0800
Message-ID: <ca0f59980904262251h2927f314ydc9f323668146a13@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split #2: parser/reader separation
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
X-List-Received-Date: Mon, 27 Apr 2009 05:51:53 -0000

On Sun, Apr 26, 2009 at 11:50 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Hello this patch breaks=A0 grub-emu. Also some files include grub/rescue.=
h and
> this has to be fixed.

Hi,

For large patch, I normally add only the necessary changes to make it
compile in i386-pc. As commits are quite frequent, this would minimize
the effort to sync with svn head. I'd fix those small issue before
final commitment.

> Also there is a bug is that in case of syntax error reader continues to a=
sk
> for more lines. E.g
> grub> if
>>;
> syntax error
>>
> Then it's impossible to exit from this "bug mode". It's not your fault bu=
t
> since you touch this code could you fix this?

I believe a proper way to solve this is to add an eol character, for
example ctrl-D. Then we have a way to break from console input. But
this fix is not trivial, perhaps it should be in a separate patch.

> This patch increases the size of kernel by 504 bytes and the size of
> core.img by 224 bytes. Is there a way to do the same thing in a more comp=
act
> way?

Oh, I think it is quite compact already, have you got any suggestion
to reduce its size ?

> Also it would be good to write the current parser in "grub>" prompt (not
> necessary for rescue prompt)

Good point.

--=20
Bean


