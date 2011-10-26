Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RJAUc-0007Me-0N
	for mharc-grub-devel@gnu.org; Wed, 26 Oct 2011 16:54:34 -0400
Received: from eggs.gnu.org ([140.186.70.92]:53245)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RJAUZ-0007MY-9g
	for grub-devel@gnu.org; Wed, 26 Oct 2011 16:54:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RJAUX-00087W-Nc
	for grub-devel@gnu.org; Wed, 26 Oct 2011 16:54:31 -0400
Received: from mail-dy0-f41.google.com ([209.85.220.41]:37353)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RJAUX-00087M-HT
	for grub-devel@gnu.org; Wed, 26 Oct 2011 16:54:29 -0400
Received: by dyj4 with SMTP id 4so129258dyj.0
	for <grub-devel@gnu.org>; Wed, 26 Oct 2011 13:54:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=yizIdWlyTEvS5Zrmqyvi1kZH4rplvrHEHm1azJSwIOo=;
	b=xWWaZTvJo1OSVfKr1ThfXBt2vJN5wCSbs3cLuESQyKCd2aKkwrQkwozanm7CnToR3p
	HdLHL7P7nRoE+AuY6YWTQJZqWH0r1JqFDnSjIcQs6U1lBSlqyG1UaOczqWUqyeV9WdUe
	3ik/zK3nZtLPZ6VHQhr9PMU7clq71z8BmKSaA=
Received: by 10.182.36.100 with SMTP id p4mr4904649obj.65.1319662467295; Wed,
	26 Oct 2011 13:54:27 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.182.43.8 with HTTP; Wed, 26 Oct 2011 13:54:05 -0700 (PDT)
In-Reply-To: <alpine.GSO.2.00.1110261347260.445683@oretfbsg>
References: <CAH0pPxS_TrN0PFjJtAOHitkhFGD6PtPZVu0zz77PqYdJHCjbxw@mail.gmail.com>
	<loom.20111013T232741-512@post.gmane.org>
	<CAMPnHXxjWP1kes0W9_1CO8LcBxyABnH1pLwSyV51oossP6WV+A@mail.gmail.com>
	<alpine.GSO.2.00.1110261347260.445683@oretfbsg>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Thu, 27 Oct 2011 02:24:05 +0530
Message-ID: <CAMPnHXyks35BPNSbBMjE8Y=bknGOO04mE1i=iLJPRtM2JsUs4A@mail.gmail.com>
Subject: Re: Add prefix option to grub-mkconfig
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d04451797962aa604b039dce6
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.220.41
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
X-List-Received-Date: Wed, 26 Oct 2011 20:54:32 -0000

--f46d04451797962aa604b039dce6
Content-Type: text/plain; charset=UTF-8

On Thu, Oct 27, 2011 at 02:18, Seth Goldberg <seth.goldberg@oracle.com>wrote:

> Hi,
>
>  Personally, I'd love to see boot-directory go away also -- I think you
> should be able to specify the exact directory you want without worrying
> about /grub being appended.  Same goes for mkconfig.
>
>  --S
>
>
Yes, that would be best and gives direct control to the user. For now
GRUB_PREFIX denotes that final dir (atleast in the scripts).

- Keshav


>
> Quoting Keshav P R, who wrote the following on Thu, 27 Oct 2011:
>
>  Hi all,
>>       As discussed in #grub irc, I think going the --boot-directory way as
>> phcoder suggested will lead to unnecessary complexity. I would prefer
>> directly mentioning the path to grub_prefix dir, as in case of uefi
>> installs
>> the prefix dir could be anything (/efi/grub, /efi/grub2, /efi/grub_custom,
>> /efi/redhat, /efi/ubuntu etc.). Using --boot-directory in such a case also
>> requires --bootloader-id etc. to be provided.
>>      Proper GRUB_PREFIX is required for video.lst and locale_dir setting
>> in grub.cfg. The patch with --prefix option is at
>> http://pastie.org/2763921. Please give your views.
>>
>> Regards.
>>
>> Keshav
>>
>>
> ______________________________**_________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/**listinfo/grub-devel<https://lists.gnu.org/mailman/listinfo/grub-devel>
>

--f46d04451797962aa604b039dce6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote">On Thu, Oct 27, 2011 at 02:18, Seth Goldberg <sp=
an dir=3D"ltr">&lt;<a href=3D"mailto:seth.goldberg@oracle.com">seth.goldber=
g@oracle.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">

Hi,<br>
<br>
=C2=A0Personally, I&#39;d love to see boot-directory go away also -- I thin=
k you should be able to specify the exact directory you want without worryi=
ng about /grub being appended. =C2=A0Same goes for mkconfig.<br>
<br>
 =C2=A0--S<div><div></div><div class=3D"h5"><br></div></div></blockquote><d=
iv><br>Yes, that would be best and gives direct control to the user. For no=
w GRUB_PREFIX denotes that final dir (atleast in the scripts).<br><br>- Kes=
hav<br>

=C2=A0<br></div><blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt =
0pt 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;"><=
div><div class=3D"h5">
<br>
Quoting Keshav P R, who wrote the following on Thu, 27 Oct 2011:<br>
<br>
</div></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bo=
rder-left:1px #ccc solid;padding-left:1ex"><div><div></div><div class=3D"h5=
">
Hi all,<br>
 =C2=A0 =C2=A0 =C2=A0 As discussed in #grub irc, I think going the --boot-d=
irectory way as<br>
phcoder suggested will lead to unnecessary complexity. I would prefer<br>
directly mentioning the path to grub_prefix dir, as in case of uefi install=
s<br>
the prefix dir could be anything (/efi/grub, /efi/grub2, /efi/grub_custom,<=
br>
/efi/redhat, /efi/ubuntu etc.). Using --boot-directory in such a case also<=
br>
requires --bootloader-id etc. to be provided.<br>
 =C2=A0 =C2=A0 =C2=A0Proper GRUB_PREFIX is required for video.lst and local=
e_dir setting<br>
in grub.cfg. The patch with --prefix option is at<br>
</div></div><a href=3D"http://pastie.org/2763921" target=3D"_blank">http://=
pastie.org/2763921</a>. Please give your views.<br>
<br>
Regards.<br>
<br>
Keshav<br>
<br>
</blockquote><div><div></div><div class=3D"h5">
<br>
______________________________<u></u>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/<u></u>listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

--f46d04451797962aa604b039dce6--

