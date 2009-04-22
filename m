Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LwTZm-00041D-4Z
	for mharc-grub-devel@gnu.org; Tue, 21 Apr 2009 23:56:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LwTZk-000418-Od
	for grub-devel@gnu.org; Tue, 21 Apr 2009 23:56:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LwTZg-0003zp-65
	for grub-devel@gnu.org; Tue, 21 Apr 2009 23:56:44 -0400
Received: from [199.232.76.173] (port=43975 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LwTZg-0003zc-1j
	for grub-devel@gnu.org; Tue, 21 Apr 2009 23:56:40 -0400
Received: from wf-out-1314.google.com ([209.85.200.171]:1784)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LwTZf-0000nE-I1
	for grub-devel@gnu.org; Tue, 21 Apr 2009 23:56:39 -0400
Received: by wf-out-1314.google.com with SMTP id 23so2466833wfg.24
	for <grub-devel@gnu.org>; Tue, 21 Apr 2009 20:56:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=ghdKluWr9Cp6q4uEKOBNlUt2bqenMJfYUtSA08ORMgk=;
	b=UzmnJ87tuJGaJjmFm26OFpYO/RocV0K3LuQoM+PyAD9qMDuq1nvLziYkyRCliH/17d
	/5QpAyxTpm5YTJpThoZryAVBWvTqKiYc25KqLV9RJbBnDJwY8BxHDtI93CN3KM1f36UC
	azXiJkd1zV1xniZlqdJely/ebkMhyDH2rgJX8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=sQOi+4n8XgJCm0IOxUf7AJ+HaaZOfRv6dcXzBX9EQdqnEjVTNTVl6DdAewoY0TdfSm
	19cyFHhZH6VVIj2IUUFnyl5Q/DlntGOYA/sgghpTXv3mX+pNevJWQgOlAKQCYpYVseR8
	sMXFs1BE1moDLR+YdHttXEA6hJjSnL/wV+BF4=
MIME-Version: 1.0
Received: by 10.142.116.12 with SMTP id o12mr4977840wfc.332.1240372598493; 
	Tue, 21 Apr 2009 20:56:38 -0700 (PDT)
In-Reply-To: <d7ead6de0904211503w2d06ce8fp3864f1db49abc672@mail.gmail.com>
References: <d7ead6de0904191617w28002ccex6397fccec305f182@mail.gmail.com>
	<48f46e890904210429mdad5590we5cc81c1417ad96d@mail.gmail.com>
	<d7ead6de0904210810l768cd44bu5d40ed40e5cb5109@mail.gmail.com>
	<200904211549.50833.ml@isaac.cedarswampstudios.org>
	<d7ead6de0904211503w2d06ce8fp3864f1db49abc672@mail.gmail.com>
Date: Wed, 22 Apr 2009 13:56:38 +1000
Message-ID: <48f46e890904212056i7b4517c4u9c6d35956765e1bf@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636e90bf51f522b04681cc0aa
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] gptsync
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
X-List-Received-Date: Wed, 22 Apr 2009 03:56:45 -0000

--001636e90bf51f522b04681cc0aa
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Wed, Apr 22, 2009 at 8:03 AM, Vladimir Serbinenko <phcoder@gmail.com>wrote:

> About compatibiliy: hybrid MBR is against specifications - it's a trick to
> boot legacy OS. So the only compatibility you can speak about is the ability
> to boot a legacy OS of your choice.
>
>>
That is exactly what I was referring to.

The ability to control the ordering of partitions was attractive, not a
problem.

I will leave it there thanks.


-- 
Cros (pxw)

--001636e90bf51f522b04681cc0aa
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Wed, Apr 22, 2009 at 8:03 AM, Vladimi=
r Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com">phc=
oder@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">
<div class=3D"gmail_quote"><div>About compatibiliy: hybrid MBR is against s=
pecifications - it&#39;s a trick to boot legacy OS. So the only compatibili=
ty you can speak about is the ability to boot a legacy OS of your choice.<b=
r>
</div><div class=3D"im"><blockquote class=3D"gmail_quote" style=3D"border-l=
eft:1px solid rgb(204, 204, 204);margin:0pt 0pt 0pt 0.8ex;padding-left:1ex"=
></blockquote></div></div></blockquote><div><br></div><div>That is exactly =
what I was referring to.</div>
<div><br></div><div>The ability to control the ordering of partitions was a=
ttractive, not a problem.</div><div><br></div><div>I will leave it there th=
anks.</div><div><br></div><div><br></div></div>-- <br>Cros (pxw)<br><br>
<br>

--001636e90bf51f522b04681cc0aa--


