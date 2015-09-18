Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zcrdh-0003U7-8y
	for mharc-grub-devel@gnu.org; Fri, 18 Sep 2015 05:07:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50284)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <archstacker@gmail.com>) id 1Zcrde-0003Qd-FC
	for grub-devel@gnu.org; Fri, 18 Sep 2015 05:07:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <archstacker@gmail.com>) id 1Zcrdd-0002jC-Cl
	for grub-devel@gnu.org; Fri, 18 Sep 2015 05:07:26 -0400
Received: from mail-wi0-x232.google.com ([2a00:1450:400c:c05::232]:33181)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <archstacker@gmail.com>) id 1Zcrdd-0002iz-5a
	for grub-devel@gnu.org; Fri, 18 Sep 2015 05:07:25 -0400
Received: by wiclk2 with SMTP id lk2so55673666wic.0
	for <grub-devel@gnu.org>; Fri, 18 Sep 2015 02:07:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=E1BJN4U1jZ3LggA0OODW/yyX0Oc9yEHUTPK3xTj0Cf4=;
	b=Jmq7k+eluI0mkgospzhhMqFJYYNfs9sJytocGCY6tneQf+ZFBbbpxiZCF5aSEl/Lu9
	47nEAmO6aJFuZti6NW0BkscDVAYFBU05hMI9US0x036Z5CUknMdz0bdsDfCcpbXDUbjK
	xMghIBdxinhUwJLinaBx+/7o/hqwSdkLoz4l+AGSag09+sqt2A8fczBi0yJT+wU8Mux2
	RQ/MJQ2fKDe7zQvwf6veEqn4NpvW+woDKzB4zensIafUgpSBKtBlB2qGNFFFSbZy1TYK
	HThqFjHT+5b0UA5hvdlJ1QJEyZ6UqShKM3f/x+uhOYgS66zrgsiq1jU8yg/M6r1Mw7LE
	EYmg==
MIME-Version: 1.0
X-Received: by 10.180.19.68 with SMTP id c4mr37510011wie.50.1442567244294;
	Fri, 18 Sep 2015 02:07:24 -0700 (PDT)
Received: by 10.27.45.72 with HTTP; Fri, 18 Sep 2015 02:07:24 -0700 (PDT)
In-Reply-To: <55FB8D15.40604@gmail.com>
References: <CANeKxEAZ1gKK63jkZjL7+qrdKuZbywRF5j1rwTcZDnOQGtiksg@mail.gmail.com>
	<55FB8D15.40604@gmail.com>
Date: Fri, 18 Sep 2015 17:07:24 +0800
Message-ID: <CANeKxEAfJ4pOD8m7dfq9bNyrjNjGL1nZOJxWZksYZyF+yq2A3g@mail.gmail.com>
Subject: Re: Add check when store disk cache
From: Arch Stack <archstacker@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=bcaec53d5e2d292ca6052001dcd9
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::232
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
X-List-Received-Date: Fri, 18 Sep 2015 09:07:27 -0000

--bcaec53d5e2d292ca6052001dcd9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I want to use the part of the filesystem codes in GRUB to read different
filesystems on Windows. I have almost completed it and I will release it in
a few days.
But it crash sometimes because of the write of zero pointer.I debug it and
find why it crashed.When I apply this patch, it won't crash because of this
reason.

On Fri, Sep 18, 2015 at 12:03 PM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> 18.09.2015 03:15, Arch Stack =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
>> I found that the function *grub_disk_cache_store* didn't check for
>> *cache->lock* before free *cache->data*, and didn't set *cache->lock*
>> before memcpy something to *cache->data*. If multi thread handle with th=
e
>> same cache at the same time, it will cause a fault.
>>
>
> Do you actually observe a problem or it is pure hypothesis? GRUB does not
> run multi-threaded and probably never will.
>
> I have created a patch
>> for it.
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--bcaec53d5e2d292ca6052001dcd9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>I want to use the part of the filesystem codes in GRU=
B to read different filesystems on Windows. I have almost completed it and =
I will release it in a few days.<br></div>But it crash sometimes because of=
 the write of zero pointer.I debug it and find why it crashed.When I apply =
this patch, it won&#39;t crash because of this reason.<br></div><div class=
=3D"gmail_extra"><br><div class=3D"gmail_quote">On Fri, Sep 18, 2015 at 12:=
03 PM, Andrei Borzenkov <span dir=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@g=
mail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt;</span> wrote:<br><b=
lockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px =
#ccc solid;padding-left:1ex">18.09.2015 03:15, Arch Stack =D0=BF=D0=B8=D1=
=88=D0=B5=D1=82:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
I found that the function *grub_disk_cache_store* didn&#39;t check for<br>
*cache-&gt;lock* before free *cache-&gt;data*, and didn&#39;t set *cache-&g=
t;lock*<br>
before memcpy something to *cache-&gt;data*. If multi thread handle with th=
e<span class=3D""><br>
same cache at the same time, it will cause a fault.<br>
</span></blockquote>
<br>
Do you actually observe a problem or it is pure hypothesis? GRUB does not r=
un multi-threaded and probably never will.<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><span class=3D"">
I have created a patch<br>
for it.<br>
<br>
<br>
<br></span>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
<br>
</blockquote>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div><br></div>

--bcaec53d5e2d292ca6052001dcd9--

