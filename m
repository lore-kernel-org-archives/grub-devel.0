Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c8IxK-0008My-OB
	for mharc-grub-devel@gnu.org; Sat, 19 Nov 2016 22:38:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35717)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1c8IxI-0008Mh-My
	for grub-devel@gnu.org; Sat, 19 Nov 2016 22:38:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1c8IxH-00058s-Rm
	for grub-devel@gnu.org; Sat, 19 Nov 2016 22:38:12 -0500
Received: from mail-oi0-x234.google.com ([2607:f8b0:4003:c06::234]:34445)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <robert@leblancnet.us>)
	id 1c8IxH-00058g-M3
	for grub-devel@gnu.org; Sat, 19 Nov 2016 22:38:11 -0500
Received: by mail-oi0-x234.google.com with SMTP id z62so128748548oiz.1
	for <grub-devel@gnu.org>; Sat, 19 Nov 2016 19:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=leblancnet-us.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=2jKEWEZRwSiN59becbD8cJDeiY4ILXXwmroxfcqccjg=;
	b=d16z7idBIZasPanSHH7xO7u1NM1bBiQk4t0nrGhj5VF6oTPYWnn149HNG3ElvFGSGT
	nq840VgO3PO3x84pPib2+nBuhlcNNoghxgLoV02ZBkOhWuGz2XCmjoi9k+SQgAahtaGR
	ZUWr8Iqim3p2g4s/bNLFFy6L7bb2r3PfJ3qrptwkI0WUbZpiTbIRDIIMlRwZNpqJbssM
	aSruzK0D6N4sShqhuGPejeD+KLQIcEsG81VEWlBMECdTsBwqCWPYVxYIPBqWnFPV/qHG
	dWFThbPIunEI4B07rjDKumEnr+aI4pKHR7DOOhV/ZtbU0D5f9/VLoeO16JfGGLmxO9Jw
	7ruw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=2jKEWEZRwSiN59becbD8cJDeiY4ILXXwmroxfcqccjg=;
	b=jhDyDSSKF/UwUcj7PZRm/MLBKUfmFGWzcFh70acMMspJOBi+Z57yoAgddFDR0UtiFf
	oSFPywsJv6Gi69YlAdxBjEsani09SE/712d5D6GTTc0+U/2ncVqHojaZrCyNZFG7kpV4
	C/DzQFe20K3vnTtvMlKXHAXQ8Ut5i+8xcCtJDrkT5lYODad2Xr+M9RRLXGndpP45bG7z
	UXaOGQY+Gc76FHEqoIGHiCrDFJ4/+iGkguklkhar5SczWDiisSw9UybfkF02+KwPjZnV
	LlmOVNqIBFDI0qtM3jT+0zB+Cd4M3XjkxYkDhqoH1la0gM89ijhC4OuDNJKfJtL7YwX9
	Q7JQ==
X-Gm-Message-State: AKaTC01/bCVQSStnek/H2dadJ7q6SvHvpDIPTX7LB7UYEVy51Aepd8Mo8vQA89wZpHtaN1BjwkzWRs32r4SorQ==
X-Received: by 10.202.106.197 with SMTP id f188mr4045068oic.206.1479613090409; 
	Sat, 19 Nov 2016 19:38:10 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.135.163 with HTTP; Sat, 19 Nov 2016 19:38:09 -0800 (PST)
X-Originating-IP: [2605:ef80:5:4905::]
Received: by 10.182.135.163 with HTTP; Sat, 19 Nov 2016 19:38:09 -0800 (PST)
In-Reply-To: <CAANLjFoSp-7-eSVUSgZ-xd=MzyQNNDtw+F+zjNh4AOrjezd9rQ@mail.gmail.com>
References: <20161117200907.18342-1-robert@leblancnet.us>
	<d84c54f4-0199-37d9-15c2-4442aac9c89d@gmail.com>
	<CAANLjFp2L+8sHS5cDWT-wMb9wfqqit_qdEr82xvZHZaTiVoHRA@mail.gmail.com>
	<3d20e6ef-8c14-fea3-84a7-96b28c648fef@gmail.com>
	<CAANLjFpLuJVttcK+ZYr_6NS3KvH2=Vd1zbw06JBe_Z=TPc6DGQ@mail.gmail.com>
	<d76994da-21f3-c2cb-b824-1041a1153e73@gmail.com>
	<CAANLjFq9LTUDNU+cHofAgRmMovKg1bWusoXTogoatzXmW9JqDg@mail.gmail.com>
	<a12638d9-965b-76d8-9b48-9e5f985ddbb4@gmail.com>
	<CAANLjFqpNO2o4uKQyRq2R=XV5s=9r_iXyruXi3-9+3tHv99qWA@mail.gmail.com>
	<2473dccf-4466-3cab-3fef-76f6366fe28a@gmail.com>
	<CAANLjFovjy5-JEjM6SLKgLvn5hDJQHaxVWwoQTXi8FM12w=6GQ@mail.gmail.com>
	<6805a023-9bd3-3e09-fddb-dd7095e73295@gmail.com>
	<CAANLjFoSp-7-eSVUSgZ-xd=MzyQNNDtw+F+zjNh4AOrjezd9rQ@mail.gmail.com>
From: Robert LeBlanc <robert@leblancnet.us>
Date: Sat, 19 Nov 2016 20:38:09 -0700
Message-ID: <CAANLjFp58Qsb=eW3o7f_1-jpA638N+OGYYm_9aiXth6+4JhMPg@mail.gmail.com>
Subject: Re: [PATCH] disk/mdraid1x: Fix >2TB RAID detection with BIOS
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1141bdb2a8c33b0541b34498
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::234
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 20 Nov 2016 03:38:13 -0000

--001a1141bdb2a8c33b0541b34498
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

The super micro is iSCSI boot off Intel adapters. KVM is SCSI disks.

Sent from a mobile device, please excuse any typos.

On Nov 19, 2016 7:47 PM, "Robert LeBlanc" <robert@leblancnet.us> wrote:

> This is on super micro and KVM. You can replicate it on a VM.
>
> Sent from a mobile device, please excuse any typos.
>
> On Nov 19, 2016 11:40 AM, "Andrei Borzenkov" <arvidjaar@gmail.com> wrote:
>
>> 19.11.2016 20:57, Robert LeBlanc =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> > On Sat, Nov 19, 2016 at 1:59 AM, Andrei Borzenkov <arvidjaar@gmail.com=
>
>> wrote:
>> >> biosdisk mdraid1x
>> >
>> > Here is the screenshot of the output.
>> >
>>
>>
>> So it does not even mask LBA to 32 bit, it really returns 2TB. What
>> system (motherboard) is it? What is disk controller? How drives are
>> connected (directly to motherboard or some external adapter)?
>>
>

--001a1141bdb2a8c33b0541b34498
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">The super micro is iSCSI boot off Intel adapters. KVM is SCS=
I disks.</p>
<p dir=3D"ltr">Sent from a mobile device, please excuse any typos.</p>
<div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Nov 19, 2016 7=
:47 PM, &quot;Robert LeBlanc&quot; &lt;<a href=3D"mailto:robert@leblancnet.=
us">robert@leblancnet.us</a>&gt; wrote:<br type=3D"attribution"><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex"><p dir=3D"ltr">This is on super micro and KVM. You can =
replicate it on a VM.</p>
<p dir=3D"ltr">Sent from a mobile device, please excuse any typos.</p>
<div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Nov 19, 2016 1=
1:40 AM, &quot;Andrei Borzenkov&quot; &lt;<a href=3D"mailto:arvidjaar@gmail=
.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt; wrote:<br type=3D"attri=
bution"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">19.11.2016 20:57, Robert LeBlanc =D0=
=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; On Sat, Nov 19, 2016 at 1:59 AM, Andrei Borzenkov &lt;<a href=3D"mailt=
o:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt; wrote:=
<br>
&gt;&gt; biosdisk mdraid1x<br>
&gt;<br>
&gt; Here is the screenshot of the output.<br>
&gt;<br>
<br>
<br>
So it does not even mask LBA to 32 bit, it really returns 2TB. What<br>
system (motherboard) is it? What is disk controller? How drives are<br>
connected (directly to motherboard or some external adapter)?<br>
</blockquote></div></div>
</blockquote></div></div>

--001a1141bdb2a8c33b0541b34498--

