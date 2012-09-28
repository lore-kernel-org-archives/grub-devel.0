Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1THZ1F-0003y8-Ht
	for mharc-grub-devel@gnu.org; Fri, 28 Sep 2012 07:46:09 -0400
Received: from eggs.gnu.org ([208.118.235.92]:51459)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1THZ18-0003bT-J6
	for grub-devel@gnu.org; Fri, 28 Sep 2012 07:46:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1THZ16-0005s6-Pi
	for grub-devel@gnu.org; Fri, 28 Sep 2012 07:46:02 -0400
Received: from mail-ie0-f169.google.com ([209.85.223.169]:57077)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1THZ16-0005s2-LN
	for grub-devel@gnu.org; Fri, 28 Sep 2012 07:46:00 -0400
Received: by ied10 with SMTP id 10so7894646ied.0
	for <grub-devel@gnu.org>; Fri, 28 Sep 2012 04:46:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=Bynqf0+H+7tgiI2O24EACDDrbHGck7whKP2GqGyUaLk=;
	b=EGb/jLxpcGTyIqxIIn60XniSLgU9tcg1tycqLmDLz60Fc885UDY9QDXfkvNhziSb61
	XE9udfRJfljkDJgYmHCMQBI1TkANykARgjxBqtcmxp4KgzZDWN9zVXMa86Sy+XtCiwMo
	ejyhj/WY956rgDYkGrQjrgbgE915GcT0wgVO9k+wQn87e7w75FSh2M+y5DAzAGF23hfj
	bquF8pAf58ySdIUReSXdC2E2BAEeaeSMm0yfifXj7Xwk6PrRql2H3Wd2oRIv4RSYUtpf
	nJumRkO+Op4h0KbmapUGwRMf1oSSivdyFzXsD1nS6KECWuvr2lXjyuDS2ixAmTQyVbk2
	5/cA==
MIME-Version: 1.0
Received: by 10.50.91.168 with SMTP id cf8mr1343559igb.20.1348832760044; Fri,
	28 Sep 2012 04:46:00 -0700 (PDT)
Received: by 10.50.186.131 with HTTP; Fri, 28 Sep 2012 04:45:59 -0700 (PDT)
In-Reply-To: <5064AC8D.1080706@gmail.com>
References: <CAHCtW1j=H5WRXSvoCgst5mtYnAcXH_Pa-HWz==T5TCjoUXeTvQ@mail.gmail.com>
	<CAO3UsUSR_5jgFQ5wd_72rcQSZkaeQDVBHpv7gYMcu4Kpax5R5Q@mail.gmail.com>
	<CAHCtW1gR7bWUes-P-UoOtGuatff9Q5fh53PCnYEysKZWWq-7rg@mail.gmail.com>
	<2454CB9A-1CA0-4A60-95E8-10CF0A1975EB@colorremedies.com>
	<CAHCtW1goPzO4ZNhazGAi9WfO-gKsXTuXdz6X5U4DnsZHDeWzqw@mail.gmail.com>
	<50629EE1.1080000@gmail.com>
	<CAHCtW1i8RsBuEa3KVmxbxrSYY_BaxW-fQDoh_tQuWH4m1bvFFQ@mail.gmail.com>
	<5062C6E7.5050603@gmail.com>
	<98A9D87A-00D2-4F55-8A1D-ED0B5023F87A@colorremedies.com>
	<506338A0.7090701@gmail.com>
	<10BDB000-AA1A-4445-9FD7-A5E1BECA4A48@colorremedies.com>
	<1348683759.1735.4.camel@opensuse.site>
	<02C28A6B-C84C-46A3-BE5E-CA894A43363C@colorremedies.com>
	<50635C40.5000803@gmail.com>
	<1348758333.1735.7.camel@opensuse.site>
	<5064AC8D.1080706@gmail.com>
Date: Fri, 28 Sep 2012 15:45:59 +0400
Message-ID: <CAA91j0U7SGDXfcW_GbKjr3Q4OvjGBnfLMRZBFZ6MFnZKew6eiQ@mail.gmail.com>
Subject: Re: [2.00] grub-install use on UEFI system?
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.223.169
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
X-List-Received-Date: Fri, 28 Sep 2012 11:46:08 -0000

On Thu, Sep 27, 2012 at 11:44 PM, Vladimir '=CF=86-coder/phcoder'
Serbinenko <phcoder@gmail.com> wrote:
> On 27.09.2012 17:05, Andrey Borzenkov wrote:
>
>> =D0=92 =D0=A1=D1=80., 26/09/2012 =D0=B2 21:49 +0200, Vladimir '=CF=86-co=
der/phcoder' Serbinenko
>> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>> I have no time to write this doc and
>>> nobody else proposed himself to do it.
>>
>> What does it involve beyond submitting a patch for documentation? I ask
>> because a while back I sent small doc patch and as still there is no
>> response I am not sure - was content wrong, was submission wrong or
>> documentation changes must go via different route.
>>
>
> Can you give me a link? I must have missed it.
>

Sure. http://lists.gnu.org/archive/html/grub-devel/2012-09/msg00039.html

