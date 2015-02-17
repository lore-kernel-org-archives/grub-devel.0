Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YNhIp-0004Qc-PO
	for mharc-grub-devel@gnu.org; Tue, 17 Feb 2015 07:30:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57686)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YNhIl-0004Oy-CD
	for grub-devel@gnu.org; Tue, 17 Feb 2015 07:30:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YNhIj-0003d7-TY
	for grub-devel@gnu.org; Tue, 17 Feb 2015 07:30:55 -0500
Received: from mail-wi0-x229.google.com ([2a00:1450:400c:c05::229]:49826)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YNhIj-0003cv-LL
	for grub-devel@gnu.org; Tue, 17 Feb 2015 07:30:53 -0500
Received: by mail-wi0-f169.google.com with SMTP id em10so31223983wid.0
	for <grub-devel@gnu.org>; Tue, 17 Feb 2015 04:30:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=y4dqpCiiXZ/2SJbkQedXedkVsXnUyKkV6alMpkXNM+Q=;
	b=IhO+PraAwYJh8g1b1Jftn4NCI3E9GoKoqCA0vnX9a8/6WNR2ikamwUP02dwbuOcwmh
	5GAf6CvFjKra4eJEjrLj/6QvW8A5wXK3qLZ0WPzto48bwM6ZAm2d9Xa/ljvFNWlG5/5Q
	ZrNSkEsosVNSGynZKWdOJKjLJW0nOBC+ytST2g4kpYbpCCckAEPXF5Z5f2jtiJJ8QCYv
	8EH6KebDP4qy1W35gWUBLhVbnZjefyUR1xnOZZSDOppQgY2+udR4CpIZMqaeCg2xeg5q
	KsqYYn8Z4hUGXCNk/uVG/EwtvWKbiXgb8ffxxZyfiexXAnFNADVcvvxpZSgqajgkdExh
	OQ1w==
MIME-Version: 1.0
X-Received: by 10.194.71.175 with SMTP id w15mr54865925wju.16.1424176252373;
	Tue, 17 Feb 2015 04:30:52 -0800 (PST)
Received: by 10.27.175.86 with HTTP; Tue, 17 Feb 2015 04:30:51 -0800 (PST)
Received: by 10.27.175.86 with HTTP; Tue, 17 Feb 2015 04:30:51 -0800 (PST)
In-Reply-To: <CAECFOThuLTL1w+3HU+DELin1ZY=YiBhKrKybc6QmTGmzqHxv8w@mail.gmail.com>
References: <CAECFOThbwH4W2jx+RJ6KNt7ZBStKYD3WZ9+-5SqPLyw4iFibRQ@mail.gmail.com>
	<CAA91j0UH74DtpCzaK5ruKHo9knKM_8Dr7ZEavYC5mhNH8kCfhw@mail.gmail.com>
	<CAECFOTh2joVVh9MOM7Bp1xjNW5RuM8XoZhz7W=FiKYNF2Xoycg@mail.gmail.com>
	<CAECFOThuLTL1w+3HU+DELin1ZY=YiBhKrKybc6QmTGmzqHxv8w@mail.gmail.com>
Date: Tue, 17 Feb 2015 13:30:51 +0100
Message-ID: <CAEaD8JNPS_S-QT7opH1Bw-KqqdmBKYT10TG45AvEoEbucHz_OQ@mail.gmail.com>
Subject: Re: How to hook bios function?!
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bfcf0009ecf16050f47df4a
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::229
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
X-List-Received-Date: Tue, 17 Feb 2015 12:30:57 -0000

--047d7bfcf0009ecf16050f47df4a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

No
Le 2015-02-17 12:15, "Navid Movahedi" <n.movahedi67@gmail.com> a =C3=A9crit=
 :
>
> I found function grub_disk_read in include/grub/disk.h that is
implemented in grub-core/kern/disk.c . If i add my decryption algorithm to
this function, Does this modified function do the job after chainload to
windows boot manager?
>
No
> On Tue, Feb 17, 2015 at 2:17 PM, Navid Movahedi <n.movahedi67@gmail.com>
wrote:
>>
>> Thanks Andrei
>>
>> I have systems with windows partition encrypted and i want to patch
grub2 to boot windows from this partition. as you know in order to boot
windows, bootmgr and winload use int 0x13 to load windows kernel from disk,
so i need to hook interrupt 0x13 to decrypt disk on the fly.
>>
Drivemap is a good example on achieving sth like this.
>> Another question: After the bios hooking is done i need to do this
process for UEFI, Does grub2 support UEFI disk routines hooking? and How?
>
Read EFI spec
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bfcf0009ecf16050f47df4a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">No<br>
Le 2015-02-17 12:15, &quot;Navid Movahedi&quot; &lt;<a href=3D"mailto:n.mov=
ahedi67@gmail.com">n.movahedi67@gmail.com</a>&gt; a =C3=A9crit :<br>
&gt;<br>
&gt; I found function grub_disk_read in=C2=A0include/grub/disk.h that is im=
plemented in grub-core/kern/disk.c . If i add my decryption algorithm to th=
is function, Does this modified function do the job after chainload to wind=
ows boot manager?<br>
&gt;<br>
No<br>
&gt; On Tue, Feb 17, 2015 at 2:17 PM, Navid Movahedi &lt;<a href=3D"mailto:=
n.movahedi67@gmail.com">n.movahedi67@gmail.com</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt; Thanks Andrei<br>
&gt;&gt;<br>
&gt;&gt; I have systems with windows partition encrypted and i want to patc=
h grub2 to boot windows from this partition. as you know in order to boot w=
indows, bootmgr and winload use int 0x13 to load windows kernel from disk, =
so i need to hook interrupt 0x13 to decrypt disk on the fly.=C2=A0<br>
&gt;&gt;<br>
Drivemap is a good example on achieving sth like this.<br>
&gt;&gt; Another question: After the bios hooking is done i need to do this=
 process for UEFI, Does grub2 support UEFI disk routines hooking? and How?=
=C2=A0<br>
&gt;<br>
Read EFI spec<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
</p>

--047d7bfcf0009ecf16050f47df4a--

