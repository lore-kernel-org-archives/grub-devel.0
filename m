Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KBNC3-00056W-Lj
	for mharc-grub-devel@gnu.org; Wed, 25 Jun 2008 01:05:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KBNC1-000556-F7
	for grub-devel@gnu.org; Wed, 25 Jun 2008 01:05:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KBNBz-00053P-AG
	for grub-devel@gnu.org; Wed, 25 Jun 2008 01:05:16 -0400
Received: from [199.232.76.173] (port=32972 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KBNBz-00053B-2a
	for grub-devel@gnu.org; Wed, 25 Jun 2008 01:05:15 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:31300)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KBNBy-0003gU-IR
	for grub-devel@gnu.org; Wed, 25 Jun 2008 01:05:14 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1532720tia.10
	for <grub-devel@gnu.org>; Tue, 24 Jun 2008 22:05:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=g+U5DhmqPnEAqTcr+7zUL/6RVfmdDE4ql4Rrfjr3dyc=;
	b=Fn6lr3TBIJh+rX3HFh/ZCPo/7G2JiNfhnkHIrbHkQNyhZOI1B2jBBHYg/3NuBb1UFk
	H8QGrwXJ1fQzT2l/lLCaDpfM3fVhFHk6SZ2fXfS22roUBaGu6JJI4jgLXQSwsCjlTEwn
	menaoX4mcPCAQ0p3kfPleBLXgiXW8VPG3NfyA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=k3CtoPALVsJpP2L+2WUdAsPeVMlalmtwoXjuG1X2mITvrzRhcmsjIq4ZcRyZTTeaNb
	xXbZr/1bEPAXCloel3rQhmc8wD6VYzhoH22TEGI99c0vE4eCfpujr5yWh1WTwWlilGeN
	FamGSwDJeNj6tHdVE2kFst60OIgCbO071bWmE=
Received: by 10.110.46.14 with SMTP id t14mr7875018tit.22.1214370312730;
	Tue, 24 Jun 2008 22:05:12 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 24 Jun 2008 22:05:12 -0700 (PDT)
Message-ID: <ca0f59980806242205u7c58c8b7oab2ebe1bebf5238c@mail.gmail.com>
Date: Wed, 25 Jun 2008 13:05:12 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1214339916.16792.1.camel@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
	<1214339916.16792.1.camel@localhost>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Loading windows in macbook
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
X-List-Received-Date: Wed, 25 Jun 2008 05:05:18 -0000

On Wed, Jun 25, 2008 at 4:38 AM, Javier Mart=EDn <lordhabbit@gmail.com> wro=
te:
> El mi=E9, 25-06-2008 a las 04:11 +0800, Bean escribi=F3:
>> 2. Macbook will halt if we disable a20, so I add a new option
>> --keep-a20 to keep the a20 gate open.
> Does any OS fail to boot if it has A20 enabled when it is jumped to?
> AFAIK some BIOS even had an option to enable it at POST time, so I think
> we should make this new option the default and have an option called
> "--reset-a20" or something like that.

I don't know of any os that would fail if a20 is enabled. Normally,
they try to enable it as soon as possible as they need to access upper
memory. So making it default is not a bad idea.

--=20
Bean


