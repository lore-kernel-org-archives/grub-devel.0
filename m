Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S1lXq-00071T-5P
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2012 16:22:14 -0500
Received: from eggs.gnu.org ([208.118.235.92]:47687)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1S1lXn-0006xE-6x
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:22:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1S1lXl-0003UZ-V4
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:22:11 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:46260)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1S1lXl-0003UU-Q3
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:22:09 -0500
Received: by obbta7 with SMTP id ta7so5615199obb.0
	for <grub-devel@gnu.org>; Sun, 26 Feb 2012 13:22:08 -0800 (PST)
Received-SPF: pass (google.com: domain of the.ridikulus.rat@gmail.com
	designates 10.60.29.166 as permitted sender)
	client-ip=10.60.29.166; 
Authentication-Results: mr.google.com; spf=pass (google.com: domain of
	the.ridikulus.rat@gmail.com designates 10.60.29.166 as
	permitted sender) smtp.mail=the.ridikulus.rat@gmail.com;
	dkim=pass header.i=the.ridikulus.rat@gmail.com
Received: from mr.google.com ([10.60.29.166])
	by 10.60.29.166 with SMTP id l6mr3908524oeh.12.1330291328924 (num_hops
	= 1); Sun, 26 Feb 2012 13:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=TbOGtfEDi0F3db/3WpLwTKjTyQu7x1VHq47MQD2qbco=;
	b=asKapsrKgjpy/puKOgE+FXa5gBxZCKKJG6oBLVlZa7pKKDUSHGjOZp10OkX/kQ6Qw6
	oLf9WCYujvM+tvafyydUYbcZYEKJB6iH+o4UR+Y3TMns5yqIuBewGNY/Qf+lVV8pc2V7
	QymKjQphHM0HwjB0JdyrwWx8FuKn+ExgUav+Y=
MIME-Version: 1.0
Received: by 10.60.29.166 with SMTP id l6mr3498854oeh.12.1330291328849; Sun,
	26 Feb 2012 13:22:08 -0800 (PST)
Received: by 10.182.33.138 with HTTP; Sun, 26 Feb 2012 13:22:08 -0800 (PST)
In-Reply-To: <CAMPnHXz59ooZqGOciCPsc99VaVE_jvx5-fqtA2XxBg1S1+as9Q@mail.gmail.com>
References: <1328720102-4914-1-git-send-email-mjg@redhat.com>
	<4F32CE6D.5090703@gmail.com>
	<CAMPnHXy1ySARkN4pPWAkvD5zx3Gcj2V5CnrsiruPo0_rtVnjpg@mail.gmail.com>
	<4F4AA03F.4090504@gmail.com>
	<CAMPnHXz59ooZqGOciCPsc99VaVE_jvx5-fqtA2XxBg1S1+as9Q@mail.gmail.com>
Date: Mon, 27 Feb 2012 02:52:08 +0530
Message-ID: <CAMPnHXw6B+-mfMu0szBuk=Ukp_bJDx4hrpLLNkEmgwFkiLdK3w@mail.gmail.com>
Subject: Re: [PATCH V3 1/3] Update the Linux boot protocol
From: Keshav P R <the.ridikulus.rat@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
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
X-List-Received-Date: Sun, 26 Feb 2012 21:22:12 -0000

Coming to the issue of distro package, has the uefi relocator hang
(seen in many asus laptops) been fixed in bzr mainline?

On 27/02/2012, Keshav P R <the.ridikulus.rat@gmail.com> wrote:
> I am asking about 'this' patch (patch 1/3) alone. Not the other two
> ones. And the distro package was never updated, it was just a test
> build with a bzr snapshot and these patches, given to users willing to
> test the code.
>
> - Keshav
>
> On 27/02/2012, Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.=
com>
> wrote:
>> On 26.02.2012 22:01, Keshav P R wrote:
>>> Status of this patch in grub2 v2.00 code freeze?
>> I have written what have to be fixed first.
>> And one thing: your idea to put into distro a patch which has known
>> serious issues that have to be resolved was a very bad one.
>>
>> --
>> Regards
>> Vladimir '=CF=86-coder/phcoder' Serbinenko
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>

