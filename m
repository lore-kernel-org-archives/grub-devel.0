Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xm2Mq-00039s-4Y
	for mharc-grub-devel@gnu.org; Wed, 05 Nov 2014 10:19:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46118)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xm2Mn-00037b-5a
	for grub-devel@gnu.org; Wed, 05 Nov 2014 10:19:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xm2Mm-0007Ow-7L
	for grub-devel@gnu.org; Wed, 05 Nov 2014 10:19:25 -0500
Received: from mail-qc0-x230.google.com ([2607:f8b0:400d:c01::230]:33862)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xm2Mm-0007Or-1Y
	for grub-devel@gnu.org; Wed, 05 Nov 2014 10:19:24 -0500
Received: by mail-qc0-f176.google.com with SMTP id x3so687500qcv.7
	for <grub-devel@gnu.org>; Wed, 05 Nov 2014 07:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=Ipw5l+VM5MRkdk6oZa38iNNNt44LjqQDd0FHfPmSh4s=;
	b=KR7u4kC3c1OL04uJbSP2tyDnCkSTGeoLN7pZoyitClW9DoJJ3Md2ajL0Cn4EUOQbkY
	64HHJ03i+OtFUM9tZEbCCDKZaYsncxTBO+V3fZ8D9RMqLqJdkoapKtbLoXiZ7jkl+Twg
	3SzevqnBXorlMby/OP4OWV4wpt8PkYVFc3dBaT9b5Jq87935EOw4IlFbvWfQHybOTcbr
	uH8jU5A/zBtIyQViWIOnSVgzwVa5gqUv0dhSRd8hhG+AEdaT4K9koBm8/4uAnHUl4oXd
	0akYsC1eaTYnSmvTQvOxibH+ieazZh6igiVwBggYI5Yqh8IxEEmt3PObeORt3rhB+C1y
	c0kg==
MIME-Version: 1.0
X-Received: by 10.224.4.197 with SMTP id 5mr6215696qas.74.1415200756558; Wed,
	05 Nov 2014 07:19:16 -0800 (PST)
Received: by 10.140.225.136 with HTTP; Wed, 5 Nov 2014 07:19:16 -0800 (PST)
In-Reply-To: <20141105145232.GE22224@bivouac.eciton.net>
References: <20141105125331.GB22224@bivouac.eciton.net>
	<CAA91j0VZTC00r4M58JPMse=Jqjw_vRbyoA352NdoEHA1rdQ=Ww@mail.gmail.com>
	<20141105145232.GE22224@bivouac.eciton.net>
Date: Wed, 5 Nov 2014 18:19:16 +0300
Message-ID: <CAA91j0U7peFyt2rqq-RTya5Zzwk8fa==LA7=Zd2MbqoY_fUZOA@mail.gmail.com>
Subject: Re: [PATCH] efi: check *path non-null before grub_strrchr
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::230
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
X-List-Received-Date: Wed, 05 Nov 2014 15:19:26 -0000

On Wed, Nov 5, 2014 at 5:52 PM, Leif Lindholm <leif.lindholm@linaro.org> wrote:
> On Wed, Nov 05, 2014 at 05:33:40PM +0300, Andrei Borzenkov wrote:
>> On Wed, Nov 5, 2014 at 3:53 PM, Leif Lindholm <leif.lindholm@linaro.org> wrote:
>> > The EFI version of grub_machine_get_bootlocation crops the boot image
>> > name back to the last / in order to get a directory path. However, it
>> > does not check that *name is actually set before calling grub_strrchr
>> > to do this, and neither does grub_strrchr before dereferencing a NULL
>> > pointer.
>> >
>>
>> I wonder - do you actually have firmware that returns empty path?
>
> I did (internal development version), and that's being fixed that end
> too, but more graceful error handling in GRUB would still be nice.
>

Sure. I wish we could display some meaningful warning here, but it is
too early at this stage. If get_loaded_image fails to return proper
image path, booting is probably screwed anyway.

You have commit access, right?

