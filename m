Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZueUt-000798-Py
	for mharc-grub-devel@gnu.org; Fri, 06 Nov 2015 05:43:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33999)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZueUq-00078h-9k
	for grub-devel@gnu.org; Fri, 06 Nov 2015 05:43:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZueUk-0001Us-5z
	for grub-devel@gnu.org; Fri, 06 Nov 2015 05:43:52 -0500
Received: from mail-wm0-x22c.google.com ([2a00:1450:400c:c09::22c]:37626)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZueUj-0001UZ-Tw
	for grub-devel@gnu.org; Fri, 06 Nov 2015 05:43:46 -0500
Received: by wmll128 with SMTP id l128so37184392wml.0
	for <grub-devel@gnu.org>; Fri, 06 Nov 2015 02:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=WeVY+yzmsitXmbgFElcNh4tHf4a79R7RY6U/I5IBSNo=;
	b=r+RS0rLWf6sjAmcF1zKeoacEFLZ81vMq0emQY/cq13ik49k+TvO1ursWGuSvDWRYAU
	etu+7jVCS4DuR3IXJseSZcJrFNkwtnuWAybdAGUIKrT/CAiuHzFoO1DoH/SN5dnXWGZb
	OGVu/lFzkLlhuQdccA+WhL5y1gR1XM8L1iqgs4D+12tz77eYo3YOLly/KZD/jZ/QTk7R
	cqquUjEl8MGdhm5HwgL2G+sM8AJHAmHe6cs//LcX32FIbQlf9plu7TY0sGv29C2DRqqO
	wu/vNZdbdHMidhJNe8MqpMBRAvgCjHtoV+iwdjk59iuMYhhr8elEruB+J/4yvdJm46nm
	/YMQ==
MIME-Version: 1.0
X-Received: by 10.28.211.143 with SMTP id k137mr9570420wmg.49.1446806625037;
	Fri, 06 Nov 2015 02:43:45 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Fri, 6 Nov 2015 02:43:44 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Fri, 6 Nov 2015 02:43:44 -0800 (PST)
In-Reply-To: <56383126.4040902@gmail.com>
References: <56337DF8.5050802@gmail.com> <5633CDCD.10004@gmail.com>
	<5633CE60.8060907@gmail.com> <5633D0C7.2020709@gmail.com>
	<20151030205955.GC21923@csclub.uwaterloo.ca>
	<0eb2d04aed9a93b38867292bfa6c55f6@mail.kylheku.com>
	<871tcbwmf0.fsf@igel.home> <5634C63F.8050702@gmail.com>
	<56383126.4040902@gmail.com>
Date: Fri, 6 Nov 2015 11:43:44 +0100
Message-ID: <CAEaD8JPX5QXXb-6CvjELV-KeQXtwaBL=FcULT=o=kSKKF2y1iQ@mail.gmail.com>
Subject: Re: [Savannah-users] Anonymous commit (empty Author and Committer)
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114683d4f1b3c80523dcea48
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::22c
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
X-List-Received-Date: Fri, 06 Nov 2015 10:43:53 -0000

--001a114683d4f1b3c80523dcea48
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Commit is removed upstream. Please do git reset --hard origin/master in
your tree. When on master branch if you have no work on master branch and
git rebase -I origin/master and remove commit manually otherwise
Le 3 nov. 2015 4:59 AM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9cr=
it :

> 31.10.2015 16:46, Andrei Borzenkov =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
>> 31.10.2015 10:02, Andreas Schwab =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>
>>> Kaz Kylheku <kaz@kylheku.com> writes:
>>>
>>> Nope. They will have a git in which that commit looks like their own
>>>> local work. *Someone* will inadvertently do a "git push" to blast out
>>>> their changes based on that deleted commit, thereby causing it to
>>>> reappear.
>>>>
>>>
>>> Not if another one pushes something different in the mean time.
>>>
>>>
>> Which is why I said "amended".
>>
>
> Actually I was probably wrong. "git pull" will see non-ff case and will
> attempt merge of remote and local, unless merge.ff=3Donly is set.
>
> So we can only hope that everyone who has commit rights reads this list
> and will check local clone and do rebase to wipe out this commit if
> necessary. Otherwise it will be resurrected indeed.
>
> May be it's not worse the trouble then to remove it.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114683d4f1b3c80523dcea48
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Commit is removed upstream. Please do git reset --hard origi=
n/master in your tree. When on master branch if you have no work on master =
branch and git rebase -I origin/master and remove commit manually otherwise=
</p>
<div class=3D"gmail_quote">Le=C2=A03 nov. 2015 4:59 AM, &quot;Andrei Borzen=
kov&quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a=
>&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex">31.10.2015 16:46, Andrei Borzenkov =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br=
>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
31.10.2015 10:02, Andreas Schwab =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
Kaz Kylheku &lt;<a href=3D"mailto:kaz@kylheku.com" target=3D"_blank">kaz@ky=
lheku.com</a>&gt; writes:<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
Nope. They will have a git in which that commit looks like their own<br>
local work. *Someone* will inadvertently do a &quot;git push&quot; to blast=
 out<br>
their changes based on that deleted commit, thereby causing it to<br>
reappear.<br>
</blockquote>
<br>
Not if another one pushes something different in the mean time.<br>
<br>
</blockquote>
<br>
Which is why I said &quot;amended&quot;.<br>
</blockquote>
<br>
Actually I was probably wrong. &quot;git pull&quot; will see non-ff case an=
d will attempt merge of remote and local, unless merge.ff=3Donly is set.<br=
>
<br>
So we can only hope that everyone who has commit rights reads this list and=
 will check local clone and do rebase to wipe out this commit if necessary.=
 Otherwise it will be resurrected indeed.<br>
<br>
May be it&#39;s not worse the trouble then to remove it.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a114683d4f1b3c80523dcea48--

